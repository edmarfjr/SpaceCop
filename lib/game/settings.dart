import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/l10n.dart';

/// Languages the game can be shown in, one per ARB file in lib/l10n.
enum GameLanguage {
  pt('Português'),
  en('English'),
  es('Español');

  const GameLanguage(this.label);

  /// The language's name in itself.
  final String label;

  Locale get locale => Locale(name);

  /// The device's language when the game has it, English otherwise.
  static GameLanguage fromDevice() {
    final code = PlatformDispatcher.instance.locale.languageCode;
    return values.firstWhere((l) => l.name == code, orElse: () => en);
  }
}

/// Player settings other than sound (see GameAudio), saved with
/// shared_preferences. Works with the defaults until [init].
class GameSettings {
  GameSettings._();

  static final instance = GameSettings._();

  SharedPreferences? _prefs;

  /// The game's language; [tr] follows it. Until the player picks one, the
  /// device's.
  final ValueNotifier<GameLanguage> language = ValueNotifier(GameLanguage.pt);

  /// Debug mode: every card, relic and starter deck open, whatever the
  /// career. Off, the player's progression decides again.
  final ValueNotifier<bool> debug = ValueNotifier(false);

  static const _debugKey = 'debug';

  /// The CRT filter over every screen (see CrtFilter). On by default.
  final ValueNotifier<bool> crt = ValueNotifier(true);

  static const _crtKey = 'crt';

  void setCrt(bool value) {
    crt.value = value;
    _prefs?.setBool(_crtKey, value);
  }

  void setDebug(bool value) {
    debug.value = value;
    _prefs?.setBool(_debugKey, value);
  }

  Future<void> init() async {
    var value = GameLanguage.fromDevice();
    try {
      final prefs = _prefs = await SharedPreferences.getInstance();
      debug.value = prefs.getBool(_debugKey) ?? false;
      crt.value = prefs.getBool(_crtKey) ?? true;
      final code = prefs.getString('language');
      value = GameLanguage.values.firstWhere(
        (l) => l.name == code,
        orElse: () => value,
      );
    } catch (e) {
      debugPrint('Settings not loaded: $e');
    }
    _apply(value);
  }

  void setLanguage(GameLanguage value) {
    _apply(value);
    _prefs?.setString('language', value.name);
  }

  void _apply(GameLanguage value) {
    // [tr] first, so whoever listens to [language] already reads the new
    // texts.
    L10n.load(value.locale);
    language.value = value;
  }
}
