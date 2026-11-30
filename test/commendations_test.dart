import 'package:flutter_test/flutter_test.dart';
import 'package:starcop/domain/chips/chip_library.dart';
import 'package:starcop/domain/meta/commendations.dart';
import 'package:starcop/domain/run/run_state.dart';

void main() {
  test('every commendation names a real starter deck, once', () {
    final deckIds = {for (final d in Chips.starterDecks) d.id};
    final named = [for (final c in Commendations.all) c.deckId];
    expect(named.toSet().length, named.length);
    expect(deckIds, containsAll(named));
    // The standard deck is always open.
    expect(Commendations.deckUnlocked('standard', CareerRecord()), isTrue);
  });

  test('a fresh career has only the open decks', () {
    final record = CareerRecord();
    for (final c in Commendations.all) {
      expect(Commendations.deckUnlocked(c.deckId, record), isFalse);
    }
  });

  test('a melee-only win counts; a mixed one does not', () {
    final run = RunState(deck: [])
      ..endBattle(50, won: true, cardUses: {Chips.baton.usageKey: 2})
      ..endBattle(
        50,
        won: true,
        cardUses: {Chips.baton.usageKey: 1, Chips.shot.usageKey: 1},
      )
      ..endBattle(50, won: true)
      ..endBattle(50, won: false, cardUses: {Chips.sword.usageKey: 1});
    expect(run.meleeOnlyWins, 1);
    expect(RunState.fromJson(run.toJson()).meleeOnlyWins, 1);
  });

  test('a run adds to the record and earns commendations', () {
    final record = CareerRecord();
    final run = RunState(deck: [])
      ..bossesDefeated = 1
      ..elitesDefeated = 3
      ..meleeOnlyWins = 1
      ..cardUses.addAll({
        Chips.vShot.usageKey: 60,
        '${Chips.vShot.id}+': 40,
        Chips.shot.usageKey: 10,
      });
    record.add(run);
    expect(record.bossesDefeated, 1);
    expect(record.bestElitesInRun, 3);
    expect(record.energyCardsUsed, 100);
    for (final c in Commendations.all) {
      expect(c.earned(record), isTrue, reason: c.id);
    }
    // The best elites in a run is kept, not summed.
    record.add(RunState(deck: [])..elitesDefeated = 1);
    expect(record.bestElitesInRun, 3);
    expect(
      CareerRecord.fromJson(record.toJson()).energyCardsUsed,
      record.energyCardsUsed,
    );
  });
}
