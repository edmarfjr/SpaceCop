import '../../l10n/l10n.dart';

/// The highest Nível de Ameaça.
const int maxThreat = 6;

/// Nível de Ameaça: after the first mission completed, each run can be
/// played harder. Level N has every modifier of levels 1 to N; winning a
/// run at a level opens the next one. Each level adds [xpPerThreat] to the
/// run's XP.
abstract final class Threat {
  /// Share of XP each level adds.
  static const double xpPerThreat = 0.1;

  /// Level 1: enemies have more HP; level 5: bosses more still.
  static double enemyHpScale(int threat, {required bool boss}) =>
      (threat >= 1 ? 1.1 : 1.0) * (boss && threat >= 5 ? 1.2 : 1.0);

  /// Level 2: max HP lost when the run starts.
  static int startMaxHpCut(int threat) => threat >= 2 ? 10 : 0;

  /// Level 3: share of the Créditos battles pay.
  static double creditsScale(int threat) => threat >= 3 ? 0.75 : 1;

  /// Level 4: damage the player takes.
  static double incomingDamageScale(int threat) => threat >= 4 ? 1.15 : 1;

  /// Level 6: share of the missing HP a new act restores, instead of
  /// [normal].
  static double actHeal(int threat, double normal) =>
      threat >= 6 ? 0.4 : normal;

  /// The run's XP multiplier.
  static double xpScale(int threat) => 1 + threat * xpPerThreat;

  /// The highest level that can be picked, given the highest won (-1 if
  /// no mission was completed yet).
  static int unlockedUpTo(int highestWon) =>
      (highestWon + 1).clamp(0, maxThreat);

  /// What [level] adds, in the current language.
  static String modifier(int level) => switch (level) {
    1 => tr.threatMod1,
    2 => tr.threatMod2,
    3 => tr.threatMod3,
    4 => tr.threatMod4,
    5 => tr.threatMod5,
    6 => tr.threatMod6,
    _ => '',
  };
}
