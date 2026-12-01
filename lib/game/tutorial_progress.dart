import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'career_progress.dart';

/// Whether the combat tutorial still has to be played: the first battle of
/// the next run is the tutorial until it is finished or skipped. Saved with
/// shared_preferences; until [init], it counts as done.
class TutorialProgress {
  TutorialProgress._();

  static final instance = TutorialProgress._();

  static const _key = 'tutorialDone';

  SharedPreferences? _prefs;
  bool _done = true;

  /// After [CareerProgress.init]: a player with career XP from before the
  /// tutorial existed doesn't get it forced on them.
  Future<void> init() async {
    try {
      final prefs = _prefs = await SharedPreferences.getInstance();
      _done = prefs.getBool(_key) ?? CareerProgress.instance.xp > 0;
    } catch (e) {
      debugPrint('Tutorial progress not loaded: $e');
    }
  }

  bool get done => _done;

  /// Settings, "Tutorial": false plays it again on the next run.
  set done(bool value) {
    _done = value;
    _prefs?.setBool(_key, value);
  }
}
