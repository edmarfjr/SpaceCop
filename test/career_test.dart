import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:starcop/domain/chips/battle_chip.dart';
import 'package:starcop/domain/chips/chip_library.dart';
import 'package:starcop/domain/meta/career.dart';
import 'package:starcop/domain/run/run_state.dart';

void main() {
  group('Career table', () {
    test('ranks rise in XP, starting at 0', () {
      expect(Career.ranks.first.xp, 0);
      for (var i = 1; i < Career.ranks.length; i++) {
        expect(Career.ranks[i].xp, greaterThan(Career.ranks[i - 1].xp));
      }
    });

    test('packs only hold pool cards and relics, each once', () {
      final cards = [for (final r in Career.ranks) ...r.cards];
      final relics = [for (final r in Career.ranks) ...r.relics];
      expect(cards.toSet().length, cards.length);
      expect(relics.toSet().length, relics.length);
      expect(Chips.all, containsAll(cards));
      // Boss and event relics have pools of their own.
      for (final relic in relics) {
        expect(RunState(deck: []).relicPool, contains(relic));
      }
    });

    test('the starting pool still fills rewards of every rarity', () {
      final locked = Career.lockedCards(0);
      for (final rarity in Rarity.values) {
        final open = Chips.all.where(
          (c) => c.rarity == rarity && !locked.contains(c.id),
        );
        expect(open.length, greaterThanOrEqualTo(3), reason: '$rarity');
      }
    });

    test('rank by XP and what stays locked', () {
      expect(Career.rankOf(0).id, 'recruit');
      expect(Career.rankOf(79).id, 'recruit');
      expect(Career.rankOf(80).id, 'corporal');
      expect(Career.rankOf(1 << 30).id, Career.ranks.last.id);
      expect(Career.nextRank(1 << 30), isNull);
      expect(Career.lockedCards(0), contains(Chips.ricochet.id));
      expect(Career.lockedCards(80), isNot(contains(Chips.ricochet.id)));
      expect(Career.lockedCards(Career.ranks.last.xp), isEmpty);
      expect(Career.lockedRelics(Career.ranks.last.xp), isEmpty);
    });
  });

  group('Run pools', () {
    RunState lockedRun() => RunState(
      deck: [],
      random: Random(1),
      lockedCards: Career.lockedCards(0),
      lockedRelics: Career.lockedRelics(0),
    );

    test('rewards, shops and relics never offer locked items', () {
      final run = lockedRun();
      for (var i = 0; i < 40; i++) {
        for (final card in run.rollRewards(3, elite: i.isEven)) {
          expect(run.lockedCards, isNot(contains(card.id)));
        }
        for (final card in run.rollRewards(3, boss: true)) {
          expect(run.lockedCards, isNot(contains(card.id)));
        }
        expect(
          run.lockedCards,
          isNot(contains(run.transformed(Chips.shot).id)),
        );
      }
      for (final relic in run.rollRelics(100)) {
        expect(run.lockedRelics, isNot(contains(relic.id)));
      }
    });

    test('a narrow filter falls back to every card', () {
      final run = RunState(
        deck: [],
        lockedCards: {for (final c in Chips.all) c.id},
      );
      expect(run.cardsWhere((c) => c.rarity == Rarity.rare), isNotEmpty);
    });

    test('locks and XP counters survive the save', () {
      final run = lockedRun()
        ..floorsReached = 7
        ..elitesDefeated = 2
        ..bossesDefeated = 1;
      final loaded = RunState.fromJson(run.toJson());
      expect(loaded.lockedCards, run.lockedCards);
      expect(loaded.lockedRelics, run.lockedRelics);
      expect(loaded.floorsReached, 7);
      expect(loaded.elitesDefeated, 2);
      expect(loaded.bossesDefeated, 1);
    });

    test('run XP adds every part', () {
      final run = RunState(deck: [])
        ..floorsReached = 10
        ..battlesWon = 6
        ..elitesDefeated = 1
        ..bossesDefeated = 1;
      expect(
        RunXp.of(run, won: false).total,
        10 * xpPerFloor + 6 * xpPerBattle + xpPerElite + xpPerBoss,
      );
      expect(
        RunXp.of(run, won: true).total - RunXp.of(run, won: false).total,
        xpVictory,
      );
    });

    test('elite and boss wins are counted apart', () {
      final run = RunState(deck: [])
        ..endBattle(50, won: true, elite: true)
        ..endBattle(50, won: true, boss: true)
        ..endBattle(50, won: false, elite: true);
      expect(run.battlesWon, 2);
      expect(run.elitesDefeated, 1);
      expect(run.bossesDefeated, 1);
    });
  });
}
