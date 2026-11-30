import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/chips/chip_library.dart';
import '../domain/meta/career.dart';
import '../domain/meta/commendations.dart';
import '../domain/meta/threat.dart';
import '../domain/run/run_state.dart';

/// What one finished run did to the career, for the end-of-run screen.
class CareerGain {
  const CareerGain({
    required this.xp,
    required this.before,
    required this.after,
    this.newCommendations = const [],
    this.newThreat,
  });

  /// The run's XP, part by part.
  final RunXp xp;

  /// Total career XP before and after the run.
  final int before;
  final int after;

  /// Commendations earned with this run, in order.
  final List<CommendationDef> newCommendations;

  /// The Nível de Ameaça this run opened; null if none.
  final int? newThreat;

  /// Ranks reached with this run, in order.
  List<RankDef> get newRanks => [
    for (final rank in Career.ranks)
      if (rank.xp > before && rank.xp <= after) rank,
  ];

  /// Something new to show: a rank, a commendation or a threat level.
  bool get unlockedAny =>
      newRanks.isNotEmpty || newCommendations.isNotEmpty || newThreat != null;
}

/// The policewoman's career: XP summed over every finished run (what
/// unlocks cards and relics, see [Career]) and the [CareerRecord] the
/// commendations read (what unlocks starter decks). Only raw numbers are
/// saved, so the tables can change without breaking anyone's save. Saved
/// with shared_preferences; empty until [init].
class CareerProgress {
  CareerProgress._();

  static final instance = CareerProgress._();

  static const _xpKey = 'careerXp';
  static const _recordKey = 'careerRecord';

  SharedPreferences? _prefs;
  int _xp = 0;
  CareerRecord _record = CareerRecord();

  Future<void> init() async {
    try {
      final prefs = _prefs = await SharedPreferences.getInstance();
      _xp = prefs.getInt(_xpKey) ?? 0;
      if (prefs.getString(_recordKey) case final text?) {
        _record = CareerRecord.fromJson(
          jsonDecode(text) as Map<String, Object?>,
        );
      }
    } catch (e) {
      debugPrint('Career not loaded: $e');
    }
  }

  int get xp => _xp;

  RankDef get rank => Career.rankOf(_xp);

  CareerRecord get record => _record;

  /// The highest Nível de Ameaça a run can be started at.
  int get threatUnlockedUpTo => Threat.unlockedUpTo(_record.highestThreatWon);

  /// Whether [deck] can start a run.
  bool deckUnlocked(StarterDeck deck) =>
      Commendations.deckUnlocked(deck.id, _record);

  /// The decks shown on the deck selection; the test deck only in debug
  /// builds.
  List<StarterDeck> get shownDecks => [
    for (final deck in Chips.starterDecks)
      if (deck.id != 'test' || kDebugMode) deck,
  ];

  /// A run [won] or lost ended: adds its XP and record, and saves.
  CareerGain finishRun(RunState run, {required bool won}) {
    final xp = RunXp.of(run, won: won);
    final before = _xp;
    final threatBefore = threatUnlockedUpTo;
    final earnedBefore = {
      for (final c in Commendations.all)
        if (c.earned(_record)) c.id,
    };
    _xp += xp.total;
    _record.add(run, won: won);
    _prefs
      ?..setInt(_xpKey, _xp)
      ..setString(_recordKey, jsonEncode(_record.toJson()));
    return CareerGain(
      xp: xp,
      before: before,
      after: _xp,
      newThreat: threatUnlockedUpTo > threatBefore ? threatUnlockedUpTo : null,
      newCommendations: [
        for (final c in Commendations.all)
          if (c.earned(_record) && !earnedBefore.contains(c.id)) c,
      ],
    );
  }
}
