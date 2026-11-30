import 'package:flutter_test/flutter_test.dart';
import 'package:starcop/domain/battle/battle_state.dart';
import 'package:starcop/domain/battle/enemies.dart';
import 'package:starcop/domain/chips/chip_library.dart';
import 'package:starcop/domain/meta/career.dart';
import 'package:starcop/domain/meta/commendations.dart';
import 'package:starcop/domain/meta/threat.dart';
import 'package:starcop/domain/run/run_state.dart';

void main() {
  test('a level opens once the one below is won', () {
    expect(Threat.unlockedUpTo(-1), 0);
    expect(Threat.unlockedUpTo(0), 1);
    expect(Threat.unlockedUpTo(maxThreat), maxThreat);
    final record = CareerRecord();
    record.add(RunState(deck: [], threat: 0), won: false);
    expect(record.highestThreatWon, -1);
    record.add(RunState(deck: [], threat: 0), won: true);
    expect(record.highestThreatWon, 0);
    record.add(RunState(deck: [], threat: 0), won: true);
    expect(record.highestThreatWon, 0);
    expect(
      CareerRecord.fromJson(record.toJson()).highestThreatWon,
      record.highestThreatWon,
    );
  });

  test('levels add up on the run', () {
    final easy = RunState(deck: []);
    final hard = RunState(deck: [], threat: maxThreat);
    expect(hard.maxHp, easy.maxHp - 10);
    expect(hard.hp, hard.maxHp);
    expect(RunState(deck: [], threat: 1).maxHp, easy.maxHp);
    int credits(RunState run) => run
        .battleSpoils(elite: false)
        .whereType<CreditsSpoil>()
        .single
        .amount;
    expect(credits(hard), (credits(easy) * 0.75).round());
    expect(RunState.fromJson(hard.toJson()).threat, maxThreat);
  });

  test('a new act heals less at the top level', () {
    final easy = RunState(deck: [])..hp = 20;
    final hard = RunState(deck: [], threat: maxThreat)..hp = 20;
    easy.nextAct();
    hard.nextAct();
    expect(hard.hp, lessThan(easy.hp));
  });

  test('threat raises the run XP', () {
    final run = RunState(deck: [], threat: 3)..floorsReached = 10;
    expect(RunXp.of(run, won: false).total, (10 * xpPerFloor * 1.3).round());
  });

  test('enemies get more HP and hit harder', () {
    final encounter = Encounters.bossesOf(1).first;
    BattleState battle(int threat, {bool boss = false}) => BattleState(
      playerHp: 100,
      playerMaxHp: 100,
      deckCards: Chips.starterDecks[1].build(),
      encounter: encounter,
      enemyHpScale: Threat.enemyHpScale(threat, boss: boss),
      incomingDamageScale: Threat.incomingDamageScale(threat),
    );
    final normal = battle(0);
    final hard = battle(maxThreat, boss: true);
    expect(
      hard.enemies.first.maxHp,
      (normal.enemies.first.maxHp * 1.1 * 1.2).round(),
    );
    normal.damage(normal.player, 20);
    hard.damage(hard.player, 20);
    expect(normal.player.hp, 80);
    expect(hard.player.hp, 77);
  });

  test('every pack item knows its rank', () {
    for (final rank in Career.ranks) {
      for (final card in rank.cards) {
        expect(Career.rankOfCard(card.id), rank);
      }
      for (final relic in rank.relics) {
        expect(Career.rankOfRelic(relic.id), rank);
      }
    }
    expect(Career.rankOfCard(Chips.shot.id), isNull);
  });
}
