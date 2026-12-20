import 'package:material_ui/material_ui.dart';

import '../l10n/generated/app_localizations.dart';

/// Delegates required to localise the app and the Material/Cupertino widgets.
///
/// We intentionally do not use `AppLocalizations.localizationsDelegates`
/// directly: on Flutter 3.50+ it still points at the legacy
/// `flutter_localizations` delegates, which do not implement the `material_ui`
/// localisation types. `GlobalMaterialLocalizations.delegates` (from
/// `material_ui`) bundles the Material, Cupertino and Widgets delegates.
const List<LocalizationsDelegate<dynamic>> kLocalizationDelegates =
    <LocalizationsDelegate<dynamic>>[
      AppLocalizations.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ];
