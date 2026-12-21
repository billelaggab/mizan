import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../data/history_controller.dart';
import '../data/history_scope.dart';
import '../domain/bill_calculator.dart';
import '../domain/bill_input.dart';
import '../domain/bill_result.dart';
import '../domain/tariffs.dart';
import '../domain/wilayas.dart';
import 'bill_formatter.dart';
import 'calculator_labels.dart';
import 'calculator_result_page.dart';
import 'number_input.dart';
import 'widgets/choice_group.dart';
import 'widgets/form_section.dart';
import 'widgets/labeled_dropdown.dart';

enum _CalculatorMode { electricity, gas, both }

enum _GasInputMode { volume, thermies, meter }

/// Input screen for the quarterly electricity and gas bill estimate.
class CalculatorPage extends StatefulWidget {
  const CalculatorPage({
    super.key,
    this.initialKind = EnergyKind.electricity,
  });

  /// Which energy section is selected when the screen opens.
  final EnergyKind initialKind;

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late _CalculatorMode _mode = switch (widget.initialKind) {
    EnergyKind.electricity => _CalculatorMode.electricity,
    EnergyKind.gas => _CalculatorMode.gas,
  };

  // Electricity state.
  ElectricityTariff _electricityTariff = ElectricityTariff.progressive54M;
  double _pmd = kPmdOptions.first;
  final TextEditingController _kwhController = TextEditingController();
  late final Map<ChargeSlot, TextEditingController> _slotControllers =
      <ChargeSlot, TextEditingController>{
        for (final ChargeSlot slot in ChargeSlot.values)
          slot: TextEditingController(),
      };

  // Gas state.
  GasTariff _gasTariff = GasTariff.progressive23M;
  _GasInputMode _gasMode = _GasInputMode.volume;
  final TextEditingController _gasVolumeController = TextEditingController();
  final TextEditingController _gasThermiesController = TextEditingController();
  final TextEditingController _gasPreviousController = TextEditingController();
  final TextEditingController _gasCurrentController = TextEditingController();
  late final TextEditingController _gasPcsController = TextEditingController(
    text: kDefaultPcs.toString(),
  );

  // Shared bill settings.
  UsageCategory _usage = UsageCategory.household;
  Wilaya _wilaya = AlgeriaWilayas.byCode('16')!;
  bool _communeIsChefLieu = false;
  PaymentChannel _payment = PaymentChannel.cash;

  bool get _hasElectricity =>
      _mode == _CalculatorMode.electricity || _mode == _CalculatorMode.both;

  bool get _hasGas =>
      _mode == _CalculatorMode.gas || _mode == _CalculatorMode.both;

  @override
  void dispose() {
    _kwhController.dispose();
    for (final TextEditingController controller in _slotControllers.values) {
      controller.dispose();
    }
    _gasVolumeController.dispose();
    _gasThermiesController.dispose();
    _gasPreviousController.dispose();
    _gasCurrentController.dispose();
    _gasPcsController.dispose();
    super.dispose();
  }

  String? _validateRequiredNumber(String? raw, AppLocalizations l10n) {
    if (raw == null || raw.trim().isEmpty) {
      return l10n.errorRequired;
    }
    final double? value = parseLocalizedNumber(raw);
    if (value == null) {
      return l10n.errorInvalidNumber;
    }
    if (value < 0) {
      return l10n.errorNegativeNumber;
    }
    return null;
  }

  String? _validateOptionalNumber(String? raw, AppLocalizations l10n) {
    if (raw == null || raw.trim().isEmpty) {
      return null;
    }
    return _validateRequiredNumber(raw, l10n);
  }

  String? _validatePcs(String? raw, AppLocalizations l10n) {
    final String? base = _validateRequiredNumber(raw, l10n);
    if (base != null) {
      return base;
    }
    final double value = parseLocalizedNumber(raw)!;
    if (value < kMinPcs || value > kMaxPcs) {
      return l10n.errorPcsRange;
    }
    return null;
  }

  String? _validateCurrentIndex(String? raw, AppLocalizations l10n) {
    final String? base = _validateRequiredNumber(raw, l10n);
    if (base != null) {
      return base;
    }
    final double? previous = parseLocalizedNumber(_gasPreviousController.text);
    if (previous == null || previous < 0) {
      // The previous-index field reports its own error.
      return null;
    }
    final double current = parseLocalizedNumber(raw)!;
    if (current < previous) {
      return l10n.errorIndexOrder;
    }
    return null;
  }

  BillInput _buildInput() {
    final ElectricityInput? electricity = !_hasElectricity
        ? null
        : (_electricityTariff.isTimeOfUse
              ? ElectricityInput.timeOfUse(
                  tariff: _electricityTariff,
                  pmd: _pmd,
                  kwhBySlot: <ChargeSlot, double>{
                    for (final ChargeSlot slot
                        in _electricityTariff.touPrices.keys)
                      slot:
                          parseLocalizedNumber(_slotControllers[slot]!.text) ??
                          0,
                  },
                )
              : ElectricityInput.progressive(
                  tariff: _electricityTariff,
                  pmd: _pmd,
                  kwh: parseLocalizedNumber(_kwhController.text) ?? 0,
                ));

    final double pcs =
        parseLocalizedNumber(_gasPcsController.text) ?? kDefaultPcs;
    final GasInput? gas = !_hasGas
        ? null
        : switch (_gasMode) {
            _GasInputMode.volume => GasInput.cubicMeters(
              tariff: _gasTariff,
              cubicMeters:
                  parseLocalizedNumber(_gasVolumeController.text) ?? 0,
              pcs: pcs,
            ),
            _GasInputMode.thermies => GasInput.thermies(
              tariff: _gasTariff,
              thermies:
                  parseLocalizedNumber(_gasThermiesController.text) ?? 0,
              pcs: pcs,
            ),
            _GasInputMode.meter => GasInput.fromMeterIndex(
              tariff: _gasTariff,
              previousIndex:
                  parseLocalizedNumber(_gasPreviousController.text) ?? 0,
              currentIndex:
                  parseLocalizedNumber(_gasCurrentController.text) ?? 0,
              pcs: pcs,
            ),
          };

    return BillInput(
      electricity: electricity,
      gas: gas,
      usage: _usage,
      location: BillingLocation.fromWilaya(
        wilayaCode: _wilaya.code,
        communeIsChefLieu: _wilaya.alwaysChefLieu || _communeIsChefLieu,
      ),
      payment: _payment,
    );
  }

  Future<void> _calculate() async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    FocusScope.of(context).unfocus();

    final bool valid = _formKey.currentState?.validate() ?? false;
    if (!valid) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.errorFixFields)),
      );
      return;
    }

    final BillInput input = _buildInput();
    final BillResult result = BillCalculator.calculate(input);
    final HistoryController history = HistoryScope.read(context);
    await history.add(input);
    if (!mounted) {
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) =>
            CalculatorResultPage(result: result),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final Locale locale = Localizations.localeOf(context);
    final BillFormatter fmt = BillFormatter(locale.languageCode);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.calculatorTitle)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.page,
            AppSpacing.sm,
            AppSpacing.page,
            AppSpacing.xl,
          ),
          children: <Widget>[
            ChoiceGroup<_CalculatorMode>(
              options: <ChoiceOption<_CalculatorMode>>[
                ChoiceOption<_CalculatorMode>(
                  value: _CalculatorMode.electricity,
                  label: l10n.serviceElectricity,
                  icon: Icons.bolt_rounded,
                ),
                ChoiceOption<_CalculatorMode>(
                  value: _CalculatorMode.gas,
                  label: l10n.serviceGas,
                  icon: Icons.local_fire_department_rounded,
                ),
                ChoiceOption<_CalculatorMode>(
                  value: _CalculatorMode.both,
                  label: l10n.energyBoth,
                ),
              ],
              selected: _mode,
              onSelected: (_CalculatorMode mode) {
                setState(() => _mode = mode);
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            if (_hasElectricity) ...<Widget>[
              _buildElectricitySection(l10n, fmt),
              const SizedBox(height: AppSpacing.lg),
            ],
            if (_hasGas) ...<Widget>[
              _buildGasSection(l10n),
              const SizedBox(height: AppSpacing.lg),
            ],
            _buildSettingsSection(l10n, locale),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: theme.colorScheme.surface,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.page,
              AppSpacing.sm,
              AppSpacing.page,
              AppSpacing.md,
            ),
            child: FilledButton.icon(
              key: const Key('calculate-button'),
              onPressed: _calculate,
              icon: const Icon(Icons.calculate_rounded),
              label: Text(l10n.calculateButton),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildElectricitySection(
    AppLocalizations l10n,
    BillFormatter fmt,
  ) {
    final bool isTou = _electricityTariff.isTimeOfUse;

    return FormSection(
      title: l10n.sectionElectricity,
      icon: Icons.bolt_rounded,
      iconColor: AppColors.electricity,
      children: <Widget>[
        LabeledDropdown<ElectricityTariff>(
          key: const Key('electricity-tariff'),
          label: l10n.tariffLabel,
          value: _electricityTariff,
          items: <DropdownMenuItem<ElectricityTariff>>[
            for (final ElectricityTariff tariff in ElectricityTariff.values)
              dropdownItem<ElectricityTariff>(
                tariff,
                l10n.electricityTariff(tariff),
              ),
          ],
          onChanged: (ElectricityTariff tariff) {
            setState(() => _electricityTariff = tariff);
          },
        ),
        if (!isTou)
          _numberField(
            key: const Key('electricity-kwh'),
            controller: _kwhController,
            label: l10n.consumptionKwhLabel,
            helper: l10n.consumptionHelper,
            validator: (String? raw) => _validateRequiredNumber(raw, l10n),
          )
        else
          for (final MapEntry<ChargeSlot, double> entry
              in _electricityTariff.touPrices.entries)
            _numberField(
              key: Key('electricity-slot-${entry.key.name}'),
              controller: _slotControllers[entry.key]!,
              label: '${l10n.chargeSlot(entry.key)} (${l10n.unitKwh})',
              helper:
                  '${fmt.price(entry.value)} ${l10n.currencyDa}/${l10n.unitKwh}',
              validator: (String? raw) => _validateOptionalNumber(raw, l10n),
            ),
        LabeledDropdown<double>(
          key: const Key('electricity-pmd'),
          label: l10n.pmdLabel,
          helperText: l10n.pmdHelper,
          value: _pmd,
          items: <DropdownMenuItem<double>>[
            for (final double pmd in kPmdOptions)
              dropdownItem<double>(pmd, '${fmt.quantity(pmd)} ${l10n.unitKw}'),
          ],
          onChanged: (double pmd) {
            setState(() => _pmd = pmd);
          },
        ),
      ],
    );
  }

  Widget _buildGasSection(AppLocalizations l10n) {
    return FormSection(
      title: l10n.sectionGas,
      icon: Icons.local_fire_department_rounded,
      iconColor: AppColors.gas,
      children: <Widget>[
        LabeledDropdown<GasTariff>(
          key: const Key('gas-tariff'),
          label: l10n.tariffLabel,
          value: _gasTariff,
          items: <DropdownMenuItem<GasTariff>>[
            for (final GasTariff tariff in GasTariff.values)
              dropdownItem<GasTariff>(tariff, l10n.gasTariff(tariff)),
          ],
          onChanged: (GasTariff tariff) {
            setState(() => _gasTariff = tariff);
          },
        ),
        ChoiceGroup<_GasInputMode>(
          options: <ChoiceOption<_GasInputMode>>[
            ChoiceOption<_GasInputMode>(
              value: _GasInputMode.volume,
              label: l10n.gasInputModeVolume,
            ),
            ChoiceOption<_GasInputMode>(
              value: _GasInputMode.thermies,
              label: l10n.gasInputModeThermies,
            ),
            ChoiceOption<_GasInputMode>(
              value: _GasInputMode.meter,
              label: l10n.gasInputModeMeter,
            ),
          ],
          selected: _gasMode,
          onSelected: (_GasInputMode mode) {
            setState(() => _gasMode = mode);
          },
        ),
        ...switch (_gasMode) {
          _GasInputMode.volume => <Widget>[
            _numberField(
              key: const Key('gas-volume'),
              controller: _gasVolumeController,
              label: l10n.gasVolumeLabel,
              validator: (String? raw) => _validateRequiredNumber(raw, l10n),
            ),
          ],
          _GasInputMode.thermies => <Widget>[
            _numberField(
              key: const Key('gas-thermies'),
              controller: _gasThermiesController,
              label: l10n.gasThermiesLabel,
              validator: (String? raw) => _validateRequiredNumber(raw, l10n),
            ),
          ],
          _GasInputMode.meter => <Widget>[
            _numberField(
              key: const Key('gas-previous'),
              controller: _gasPreviousController,
              label: l10n.gasPreviousIndexLabel,
              validator: (String? raw) => _validateRequiredNumber(raw, l10n),
            ),
            _numberField(
              key: const Key('gas-current'),
              controller: _gasCurrentController,
              label: l10n.gasCurrentIndexLabel,
              helper: l10n.gasMeterHelper,
              validator: (String? raw) => _validateCurrentIndex(raw, l10n),
            ),
          ],
        },
        _numberField(
          key: const Key('gas-pcs'),
          controller: _gasPcsController,
          label: l10n.gasPcsLabel,
          helper: l10n.gasPcsHelper,
          validator: (String? raw) => _validatePcs(raw, l10n),
        ),
      ],
    );
  }

  Widget _buildSettingsSection(AppLocalizations l10n, Locale locale) {
    final ThemeData theme = Theme.of(context);
    final String languageCode = locale.languageCode;
    final String? zoneNote = switch (_wilaya.zone) {
      SupportZone.south => l10n.zoneSouthNote,
      SupportZone.highlands => l10n.zoneHighlandsNote,
      SupportZone.none => null,
    };

    return FormSection(
      title: l10n.sectionBillSettings,
      icon: Icons.tune_rounded,
      iconColor: theme.colorScheme.primary,
      children: <Widget>[
        _FieldLabel(text: l10n.usageLabel),
        ChoiceGroup<UsageCategory>(
          options: <ChoiceOption<UsageCategory>>[
            ChoiceOption<UsageCategory>(
              value: UsageCategory.household,
              label: l10n.usageHousehold,
            ),
            ChoiceOption<UsageCategory>(
              value: UsageCategory.agriculture,
              label: l10n.usageAgriculture,
            ),
            ChoiceOption<UsageCategory>(
              value: UsageCategory.economic,
              label: l10n.usageEconomic,
            ),
          ],
          selected: _usage,
          onSelected: (UsageCategory usage) {
            setState(() => _usage = usage);
          },
        ),
        LabeledDropdown<String>(
          key: const Key('wilaya-dropdown'),
          label: l10n.locationLabel,
          value: _wilaya.code,
          items: <DropdownMenuItem<String>>[
            for (final Wilaya wilaya in AlgeriaWilayas.all)
              dropdownItem<String>(
                wilaya.code,
                '${wilaya.code} · ${wilaya.localizedName(languageCode)}',
              ),
          ],
          onChanged: (String code) {
            final Wilaya? next = AlgeriaWilayas.byCode(code);
            if (next == null) {
              return;
            }
            setState(() {
              _wilaya = next;
              if (next.alwaysChefLieu) {
                _communeIsChefLieu = false;
              }
            });
          },
        ),
        if (zoneNote != null)
          _InfoNote(icon: Icons.volunteer_activism_rounded, text: zoneNote),
        _FieldLabel(text: l10n.communeTypeLabel),
        if (_wilaya.alwaysChefLieu)
          _InfoNote(
            icon: Icons.verified_rounded,
            text: l10n.communeAlwaysChefLieu,
          )
        else ...<Widget>[
          ChoiceGroup<bool>(
            options: <ChoiceOption<bool>>[
              ChoiceOption<bool>(
                value: true,
                label: l10n.communeChefLieu,
              ),
              ChoiceOption<bool>(
                value: false,
                label: l10n.communeOther,
              ),
            ],
            selected: _communeIsChefLieu,
            onSelected: (bool value) {
              setState(() => _communeIsChefLieu = value);
            },
          ),
          Text(
            l10n.communeHelper,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        _FieldLabel(text: l10n.paymentLabel),
        ChoiceGroup<PaymentChannel>(
          options: <ChoiceOption<PaymentChannel>>[
            ChoiceOption<PaymentChannel>(
              value: PaymentChannel.cash,
              label: l10n.paymentCash,
            ),
            ChoiceOption<PaymentChannel>(
              value: PaymentChannel.other,
              label: l10n.paymentOther,
            ),
          ],
          selected: _payment,
          onSelected: (PaymentChannel payment) {
            setState(() => _payment = payment);
          },
        ),
      ],
    );
  }

  Widget _numberField({
    required Key key,
    required TextEditingController controller,
    required String label,
    required FormFieldValidator<String> validator,
    String? helper,
  }) {
    return TextFormField(
      key: key,
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textInputAction: TextInputAction.next,
      autocorrect: false,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        labelText: label,
        helperText: helper,
        helperMaxLines: 2,
      ),
      validator: validator,
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.labelLarge?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _InfoNote extends StatelessWidget {
  const _InfoNote({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondaryContainer.withValues(alpha: 0.55),
        borderRadius: AppRadius.field,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 20, color: theme.colorScheme.onSecondaryContainer),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSecondaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
