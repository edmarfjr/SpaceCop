import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

/// Access to the game's texts. See lib/l10n/README.md.
///
/// - In widgets, use `context.l10n`: the widget rebuilds when the language
///   changes.
/// - Where there is no [BuildContext] (domain, Flame components), use [tr],
///   the texts of the current language.
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// The texts of the language the game is shown in (see [L10n.load]).
AppLocalizations get tr => L10n._current;

abstract final class L10n {
  static AppLocalizations _current = lookupAppLocalizations(
    const Locale('pt'),
  );

  /// Locales the game is translated to, the first one the default.
  static const supportedLocales = AppLocalizations.supportedLocales;

  static const delegates = AppLocalizations.localizationsDelegates;

  /// Switches [tr] to [locale]'s texts.
  static void load(Locale locale) =>
      _current = lookupAppLocalizations(locale);
}
