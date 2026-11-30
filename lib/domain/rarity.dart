import 'dart:math';

import '../l10n/l10n.dart';

/// How often a card or relic is offered, and how much it costs in the shop.
enum Rarity {
  common,
  uncommon,
  rare;

  /// Name shown in game.
  String get label => switch (this) {
    Rarity.common => tr.rarityCommon,
    Rarity.uncommon => tr.rarityUncommon,
    Rarity.rare => tr.rarityRare,
  };

  /// Chance, in percent, of this rarity on a roll. Elite rewards roll
  /// better; [lucky] (Chip da Sorte) doubles the rare chance, taken from
  /// the common one.
  int weight({bool elite = false, bool lucky = false}) {
    final rare = (elite ? 20 : 10) * (lucky ? 2 : 1);
    return switch (this) {
      Rarity.common => 100 - (elite ? 40 : 30) - rare,
      Rarity.uncommon => elite ? 40 : 30,
      Rarity.rare => rare,
    };
  }
}

/// Picks up to [count] distinct items of [pool]. Each pick first rolls a
/// rarity (among those still left, by [Rarity.weight]), then takes a random
/// item of it, so a rarity's chance doesn't depend on how many items it has.
List<T> pickByRarity<T>(
  Iterable<T> pool,
  Rarity Function(T item) rarityOf,
  int count,
  Random random, {
  bool elite = false,
  bool lucky = false,
}) {
  final left = List.of(pool);
  final picked = <T>[];
  while (picked.length < count && left.isNotEmpty) {
    final rarities = {for (final item in left) rarityOf(item)};
    var roll = random.nextInt(
      rarities.fold(0, (sum, r) => sum + r.weight(elite: elite, lucky: lucky)),
    );
    final rarity = rarities.firstWhere((r) {
      roll -= r.weight(elite: elite, lucky: lucky);
      return roll < 0;
    });
    final options = [
      for (final item in left)
        if (rarityOf(item) == rarity) item,
    ];
    final item = options[random.nextInt(options.length)];
    left.remove(item);
    picked.add(item);
  }
  return picked;
}
