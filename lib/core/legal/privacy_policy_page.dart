import 'package:material_ui/material_ui.dart';

import '../app_info.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_spacing.dart';

/// In-app privacy policy, mirroring the hosted policy page.
///
/// Kept fully offline so users can read how local data and advertising work
/// without opening a browser.
class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    final List<_PolicySection> sections = <_PolicySection>[
      _PolicySection(l10n.privacyLocalTitle, l10n.privacyLocalBody),
      _PolicySection(
        l10n.privacyAdsTitle,
        '${l10n.privacyAdsBody}\n\n${l10n.privacyGoogleBody}',
      ),
      _PolicySection(l10n.privacyNoCollectTitle, l10n.privacyNoCollectBody),
      _PolicySection(l10n.privacyChildrenTitle, l10n.privacyChildrenBody),
      _PolicySection(l10n.privacyRetentionTitle, l10n.privacyRetentionBody),
      _PolicySection(l10n.privacyChangesTitle, l10n.privacyChangesBody),
      _PolicySection(l10n.privacyContactTitle, l10n.privacyContactBody),
    ];

    return Scaffold(
      key: const Key('privacy-policy-page'),
      appBar: AppBar(title: Text(l10n.privacyPolicyTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.page,
            AppSpacing.lg,
            AppSpacing.page,
            AppSpacing.xxl,
          ),
          children: <Widget>[
            Text(
              l10n.privacyEffectiveDate(kPrivacyPolicyEffectiveDate),
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.privacyIntro,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
            const SizedBox(height: AppSpacing.lg),
            _IndependenceCallout(text: l10n.privacyIndependentBody),
            const SizedBox(height: AppSpacing.lg),
            for (final _PolicySection section in sections) ...<Widget>[
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(section.title, style: theme.textTheme.titleSmall),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      section.body,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        height: 1.5,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            Text(
              l10n.disclaimerShort,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PolicySection {
  const _PolicySection(this.title, this.body);

  final String title;
  final String body;
}

class _IndependenceCallout extends StatelessWidget {
  const _IndependenceCallout({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: AppRadius.card,
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(
            Icons.info_outline_rounded,
            color: theme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
