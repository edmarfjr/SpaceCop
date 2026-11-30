import '../../l10n/l10n.dart';
import '../chips/battle_chip.dart';
import '../chips/chip_library.dart';
import '../run/run_state.dart';

/// Raw facts about every finished run, summed or kept at their best:
/// all the [Commendations] read. Only these are saved, never which
/// commendations were earned, so goals can change without breaking saves.
class CareerRecord {
  CareerRecord({
    this.bossesDefeated = 0,
    this.bestElitesInRun = 0,
    this.meleeOnlyWins = 0,
    this.energyCardsUsed = 0,
    this.highestThreatWon = -1,
  });

  factory CareerRecord.fromJson(Map<String, Object?> json) => CareerRecord(
    bossesDefeated: json['bossesDefeated'] as int? ?? 0,
    bestElitesInRun: json['bestElitesInRun'] as int? ?? 0,
    meleeOnlyWins: json['meleeOnlyWins'] as int? ?? 0,
    energyCardsUsed: json['energyCardsUsed'] as int? ?? 0,
    highestThreatWon: json['highestThreatWon'] as int? ?? -1,
  );

  int bossesDefeated;
  int bestElitesInRun;

  /// Battles won using only Corpo-a-corpo cards (at least one).
  int meleeOnlyWins;

  /// Energia cards used in battle.
  int energyCardsUsed;

  /// The highest Nível de Ameaça a mission was completed at; -1 if none
  /// was.
  int highestThreatWon;

  Map<String, Object?> toJson() => {
    'bossesDefeated': bossesDefeated,
    'bestElitesInRun': bestElitesInRun,
    'meleeOnlyWins': meleeOnlyWins,
    'energyCardsUsed': energyCardsUsed,
    'highestThreatWon': highestThreatWon,
  };

  CareerRecord copy() => CareerRecord.fromJson(toJson());

  /// Adds what [run] did, once it is over; [won] if the mission was
  /// completed.
  void add(RunState run, {bool won = false}) {
    if (won && run.threat > highestThreatWon) highestThreatWon = run.threat;
    bossesDefeated += run.bossesDefeated;
    if (run.elitesDefeated > bestElitesInRun) {
      bestElitesInRun = run.elitesDefeated;
    }
    meleeOnlyWins += run.meleeOnlyWins;
    for (final MapEntry(:key, :value) in run.cardUses.entries) {
      if (Chips.byUsageKey(key)?.family == ChipFamily.energy) {
        energyCardsUsed += value;
      }
    }
  }
}

/// A career goal that unlocks the starter deck [deckId] once [progress]
/// reaches [goal].
class CommendationDef {
  const CommendationDef({
    required this.id,
    required this.deckId,
    required this.goal,
    required this.progress,
  });

  /// Not shown: picks the commendation's texts.
  final String id;
  final String deckId;
  final int goal;
  final int Function(CareerRecord record) progress;

  String get name => commendationName(id);

  /// What it asks for, as shown on a locked deck.
  String get task => commendationTask(id, goal);

  bool earned(CareerRecord record) => progress(record) >= goal;
}

int _bosses(CareerRecord r) => r.bossesDefeated;
int _elites(CareerRecord r) => r.bestElitesInRun;
int _meleeWins(CareerRecord r) => r.meleeOnlyWins;
int _energyCards(CareerRecord r) => r.energyCardsUsed;

/// The commendations, each unlocking one starter deck. A deck none of
/// them names is open from the start.
abstract final class Commendations {
  static const all = [
    // The first boss always ends Ato 1.
    CommendationDef(
      id: 'firstAct',
      deckId: 'projectile',
      goal: 1,
      progress: _bosses,
    ),
    CommendationDef(
      id: 'eliteHunter',
      deckId: 'explosive',
      goal: 3,
      progress: _elites,
    ),
    CommendationDef(
      id: 'closeQuarters',
      deckId: 'melee',
      goal: 1,
      progress: _meleeWins,
    ),
    CommendationDef(
      id: 'highVoltage',
      deckId: 'energy',
      goal: 100,
      progress: _energyCards,
    ),
  ];

  /// The commendation that unlocks [deckId]; null if it starts open.
  static CommendationDef? forDeck(String deckId) =>
      all.where((c) => c.deckId == deckId).firstOrNull;

  static bool deckUnlocked(String deckId, CareerRecord record) =>
      forDeck(deckId)?.earned(record) ?? true;
}

/// The name of the commendation [id], in the current language.
String commendationName(String id) => switch (id) {
  'firstAct' => tr.commendationFirstActName,
  'eliteHunter' => tr.commendationEliteHunterName,
  'closeQuarters' => tr.commendationCloseQuartersName,
  'highVoltage' => tr.commendationHighVoltageName,
  _ => id,
};

/// What the commendation [id] asks for, with its [goal].
String commendationTask(String id, int goal) => switch (id) {
  'firstAct' => tr.commendationFirstActTask,
  'eliteHunter' => tr.commendationEliteHunterTask(goal),
  'closeQuarters' => tr.commendationCloseQuartersTask,
  'highVoltage' => tr.commendationHighVoltageTask(goal),
  _ => id,
};
