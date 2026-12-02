import 'dart:math';

import '../battle/battle_state.dart' show ticksPerSecond;
import '../battle/enemies.dart';
import '../grid.dart';
import '../../l10n/l10n.dart';
import '../chips/battle_chip.dart';
import '../chips/chip_library.dart';
import 'relics.dart';
import 'run_state.dart';

/// What an option asks of the player before it applies.
enum EventPick {
  none,

  /// One chip of the deck, passed to [EventOption.apply].
  deckChip,

  /// Like [deckChip], but picked on the campfire's upgrade screen.
  upgrade,
}

/// What happens after an option applies, besides going back to the map.
sealed class EventFollowUp {
  const EventFollowUp();
}

/// Pick one of [offers].
class OfferChoice extends EventFollowUp {
  const OfferChoice(this.title, this.offers);

  final String title;
  final List<EventOffer> offers;
}

/// Pick one of [cards] for the deck, on the card reward screen; it can be
/// skipped.
class CardChoice extends EventFollowUp {
  const CardChoice(this.title, this.cards);

  final String title;
  final List<ChipDef> cards;
}

class EventOffer {
  const EventOffer(this.label, this.apply, {this.description = '', this.relic});

  final String label;

  /// What the offer does, shown under [label].
  final String description;

  /// The relic this offer gives, for its icon.
  final RelicDef? relic;
  final void Function(RunState run) apply;
}

/// Fight right away. [onWin] replaces the battle's usual rewards; null
/// keeps them (an [elite] fight pays like an elite node).
class StartFight extends EventFollowUp {
  const StartFight({required this.elite, this.onWin, this.encounter});

  final bool elite;

  /// The enemies to fight; null rolls the act's usual ones.
  final Encounter Function(RunState run)? encounter;

  /// What winning gives instead of the usual rewards; it may return null
  /// when there is nothing left to offer.
  final OfferChoice? Function(RunState run)? onWin;
}

/// Pick one card of the deck that passes [pickable], then [apply] it.
class PickCard extends EventFollowUp {
  const PickCard(this.title, this.apply, {this.pickable, this.upgrade = false});

  final String title;

  /// Picked on the campfire's upgrade screen.
  final bool upgrade;
  final bool Function(ChipDef def)? pickable;
  final EventFollowUp? Function(RunState run, ChipCard picked) apply;

  List<ChipCard> cards(RunState run) => [
    for (final card in run.deck)
      if (pickable?.call(card.def) ?? true) card,
  ];
}

class EventOption {
  const EventOption({
    required String Function() label,
    required this.apply,
    String Function()? cost,
    String Function()? reward,
    this.pick = EventPick.none,
    this.pickable,
    this.price = 0,
  }) : _label = label,
       _cost = cost,
       _reward = reward;

  // Texts are read when shown, in the current language.
  final String Function() _label;
  final String Function()? _cost;
  final String Function()? _reward;

  String get label => _label();
  String get cost => _cost?.call() ?? '';
  String get reward => _reward?.call() ?? '';

  final EventPick pick;

  /// With a deck pick, which cards may be picked (all if null).
  final bool Function(ChipDef def)? pickable;

  /// Créditos the option needs; [apply] pays them.
  final int price;

  /// Deck cards this option can be applied to.
  List<ChipCard> pickableCards(RunState run) => [
    for (final card in run.deck)
      if (pickable?.call(card.def) ?? true) card,
  ];

  /// Options are disabled without a card to pick or the Créditos to pay.
  bool available(RunState run) =>
      run.credits >= price &&
      (pick == EventPick.none || pickableCards(run).isNotEmpty);

  /// [picked] is set when [pick] isn't [EventPick.none].
  final EventFollowUp? Function(RunState run, ChipCard? picked) apply;
}

class EventDef {
  const EventDef({
    required this.id,
    required String Function() title,
    required String Function() text,
    required this.options,
  }) : _title = title,
       _text = text;

  /// Stable name of the event, for saves and art; [title] is translated.
  final String id;
  final String Function() _title;
  final String Function() _text;
  final List<EventOption> options;

  String get title => _title();
  String get text => _text();
}

/// What a "?" node turns out to be once entered.
enum UnknownRoom { event, battle, elite, shop }

/// 55% event, 20% normal battle, 10% elite, 15% shop. With [noFights]
/// (Radar de Rota) the fights become events.
UnknownRoom rollUnknownRoom(Random random, {bool noFights = false}) =>
    switch (random.nextInt(100)) {
      < 55 => UnknownRoom.event,
      < 85 when noFights => UnknownRoom.event,
      < 75 => UnknownRoom.battle,
      < 85 => UnknownRoom.elite,
      _ => UnknownRoom.shop,
    };

/// HP costs never kill: the run keeps at least 1 HP.
void _payHp(RunState run, int amount) => run.hp = max(1, run.hp - amount);

EventFollowUp? _disconnect(RunState run, ChipCard? _) => null;

/// 1 of 2 relics the run doesn't own yet; null if none is left.
OfferChoice? relicChoice(RunState run) {
  final pool = run.rollRelics(2);
  if (pool.isEmpty) return null;
  return OfferChoice(tr.eventChooseRelic, [
    for (final relic in pool)
      EventOffer(
        relic.name,
        (run) => run.addRelic(relic),
        description: relic.description,
        relic: relic,
      ),
  ]);
}

/// A message with a single button, to show what an option did.
OfferChoice _notice(String text) =>
    OfferChoice(text, [EventOffer(tr.commonContinue, (_) {})]);

/// [names] as a list: "A e B e C".
String _and(List<String> names) => names.reduce(tr.eventAnd);

bool _upgradeable(ChipDef def) => Chips.upgradeOf(def) != null;

bool _upgradeableAttack(ChipDef def) =>
    def.type == ChipType.attack && _upgradeable(def);

/// A random card of [cost] for the deck; returns it.
ChipDef _addRandom(RunState run, int cost) {
  final pool = run.cardsWhere((c) => c.cost == cost).toList();
  final def = pool[run.random.nextInt(pool.length)];
  run.deck.add(ChipCard(def));
  return def;
}

// Arsenal Desprotegido.

EventFollowUp? _loot(RunState run, ChipCard? _) {
  _payHp(run, 10);
  final pool = run.cardsWhere((c) => c.type == ChipType.attack).toList()
    ..shuffle(run.random);
  return CardChoice(tr.eventArmoryChooseWeapon, pool.take(3).toList());
}

EventFollowUp? _dismantle(RunState run, ChipCard? picked) {
  run.deck.remove(picked);
  run.gainCredits(40);
  return null;
}

// Cela do Informante.

EventFollowUp? _freeInformant(RunState run, ChipCard? _) =>
    const StartFight(elite: false, onWin: relicChoice);

EventFollowUp? _upgradePicked(RunState run, ChipCard? picked) {
  if (picked != null) run.upgrade(picked);
  return null;
}

// Terminal de Segurança.

EventFollowUp? _hack(RunState run, ChipCard? _) {
  if (run.random.nextBool()) return const StartFight(elite: true);
  run.gainCredits(75);
  return _notice(tr.eventTerminalHacked);
}

EventFollowUp? _copyFiles(RunState run, ChipCard? _) {
  run.energyBaseBonus--;
  final relic = run.randomRelic(kind: RelicKind.combat);
  if (relic == null) return null;
  run.addRelic(relic);
  return _notice(tr.eventNoticeFound(relic.name));
}

// Cofre da Organização.

EventFollowUp? _forceVault(RunState run, ChipCard? _) {
  _payHp(run, 15);
  run.gainCredits(100);
  return null;
}

bool _explosive(ChipDef def) => def.family == ChipFamily.explosive;

EventFollowUp? _blowVault(RunState run, ChipCard? picked) {
  run.deck.remove(picked);
  run.gainCredits(150);
  return null;
}

// Campo de Tiro.

EventFollowUp? _practice(RunState run, ChipCard? picked) {
  _payHp(run, 10);
  return _upgradePicked(run, picked);
}

EventFollowUp? _hardPractice(RunState run, ChipCard? picked) {
  _payHp(run, 20);
  _upgradePicked(run, picked);
  if (!run.deck.any((c) => _upgradeableAttack(c.def))) return null;
  return PickCard(
    tr.eventChooseSecondCard,
    _upgradeSecond,
    upgrade: true,
    pickable: _upgradeableAttack,
  );
}

EventFollowUp? _upgradeSecond(RunState run, ChipCard picked) =>
    _upgradePicked(run, picked);

// Agente Infiltrada.

EventFollowUp? _takeGear(RunState run, ChipCard? _) => relicChoice(run);

EventFollowUp? _cover(RunState run, ChipCard? picked) {
  run.rest();
  return _upgradePicked(run, picked);
}

EventFollowUp? _sendAway(RunState run, ChipCard? _) {
  final pool = run.cardsWhere((c) => c.rarity == Rarity.rare).toList();
  run.deck.add(ChipCard(pool[run.random.nextInt(pool.length)]));
  return null;
}

// Enfermaria Clandestina.

const int _clinicHeal = 30;
const int _implantMaxHp = 10;

EventFollowUp? _medChamber(RunState run, ChipCard? _) {
  run
    ..hp = min(run.maxHp, run.hp + _clinicHeal)
    ..deck.add(ChipCard(Chips.bug));
  return null;
}

EventFollowUp? _stealSupplies(RunState run, ChipCard? _) {
  run.deck
    ..add(ChipCard(Chips.recover))
    ..add(ChipCard(Chips.recover));
  return null;
}

EventFollowUp? _implant(RunState run, ChipCard? _) {
  run
    ..energyBaseBonus += 1
    ..maxHp -= _implantMaxHp
    ..hp = min(run.hp, run.maxHp);
  return null;
}

// Hangar de Contrabando.

const int _boxPrice = 60;

EventFollowUp? _mysteryBox(RunState run, ChipCard? _) {
  run.credits -= _boxPrice;
  final relic = run.random.nextBool() ? run.randomRelic() : null;
  if (relic == null) {
    run.deck.add(ChipCard(Chips.bug));
    return _notice(tr.eventHangarBoxJunk(Chips.bug.name));
  }
  run.addRelic(relic);
  return _notice(tr.eventHangarBoxRelic(relic.name));
}

bool _tradeable(ChipDef def) => def.rarity != Rarity.rare;

/// The picked card becomes a random card of a higher rarity.
EventFollowUp? _trade(RunState run, ChipCard? picked) {
  if (picked == null) return null;
  final pool = run
      .cardsWhere((c) => c.rarity.index > picked.def.rarity.index)
      .toList();
  final def = pool[run.random.nextInt(pool.length)];
  run.deck[run.deck.indexOf(picked)] = ChipCard(def);
  return _notice(tr.eventNoticeBecame(picked.def.name, def.name));
}

// Triturador de Evidências.

const int _shredHp = 8;

EventFollowUp? _shred(RunState run, ChipCard? picked) {
  _shredOne(run, picked);
  if (run.deck.isEmpty) return null;
  return PickCard(tr.eventShredderMore(_shredHp), _shredSecond);
}

EventFollowUp? _shredSecond(RunState run, ChipCard picked) {
  _shredOne(run, picked);
  return null;
}

void _shredOne(RunState run, ChipCard? picked) {
  if (picked == null) return;
  _payHp(run, _shredHp);
  run.deck.remove(picked);
}

EventFollowUp? _recoverDocument(RunState run, ChipCard? _) {
  final def = _addRandom(run, 2);
  return _notice(tr.eventShredderRecovered(def.name));
}

// Refeitório dos Capangas.

/// The next battle's enemies start stunned this long.
const int sabotageStunTicks = 2 * ticksPerSecond;

EventFollowUp? _sabotage(RunState run, ChipCard? _) {
  run.openingStunTicks = sabotageStunTicks;
  return null;
}

EventFollowUp? _ambush(RunState run, ChipCard? _) =>
    const StartFight(elite: true, onWin: ambushWon);

/// Refeitório's ambush was won: 50 Créditos and 1 of 2 relics.
OfferChoice? ambushWon(RunState run) {
  run.gainCredits(50);
  return relicChoice(run);
}

// The second mission: the ruins of an ancient civilization, home of a
// tribe of small aliens.

// Mural dos Ancestrais.

EventFollowUp? _decipher(RunState run, ChipCard? _) {
  final pool = run.cardsWhere((c) => c.family == ChipFamily.energy).toList()
    ..shuffle(run.random);
  return CardChoice(tr.eventMuralChooseEnergy, pool.take(3).toList());
}

const int _symbolsCredits = 60;

EventFollowUp? _copySymbols(RunState run, ChipCard? _) {
  if (run.hasRelic(Relics.decoder)) {
    run.gainCredits(_symbolsCredits);
    return _notice(tr.eventMuralKnown(_symbolsCredits));
  }
  run.addRelic(Relics.decoder);
  return _notice(tr.eventNoticeFound(Relics.decoder.name));
}

// Altar da Oferenda.

const int _bloodMaxHp = 10;

EventFollowUp? _offerBlood(RunState run, ChipCard? _) {
  run
    ..maxHp -= _bloodMaxHp
    ..hp = min(run.hp, run.maxHp);
  final pool = [
    for (final r in run.relicPool)
      if (r.rarity == Rarity.rare && !run.hasRelic(r)) r,
  ];
  final relic = pool.isEmpty
      ? run.randomRelic()
      : pool[run.random.nextInt(pool.length)];
  if (relic == null) return null;
  run.addRelic(relic);
  return _notice(tr.eventNoticeAltarGrants(relic.name));
}

EventFollowUp? _offerCard(RunState run, ChipCard? picked) {
  run.deck.remove(picked);
  if (!run.deck.any((c) => _upgradeable(c.def))) return null;
  return PickCard(
    tr.eventChooseUpgrade,
    _upgradeSecond,
    upgrade: true,
    pickable: _upgradeable,
  );
}

// Fonte Luminosa.

EventFollowUp? _drink(RunState run, ChipCard? _) {
  run
    ..hp = run.maxHp
    ..deck.add(ChipCard(Chips.bug));
  return null;
}

EventFollowUp? _fillFlask(RunState run, ChipCard? _) {
  final pool = run
      .cardsWhere(
        (c) => c.family == ChipFamily.consumable && c.rarity == Rarity.rare,
      )
      .toList();
  final def = pool[run.random.nextInt(pool.length)];
  run.deck.add(ChipCard(def));
  return _notice(tr.eventNoticeTake(def.name));
}

// Ninho do Escaravelho.

const int _nestCredits = 100;
const int _grabPartHp = 15;

Encounter _scarabNest(RunState run) => const Encounter([
  EnemySpawn(Enemies.scarab, GridPos(4, 0)),
  EnemySpawn(Enemies.scarab, GridPos(5, 1)),
  EnemySpawn(Enemies.scarab, GridPos(4, 2)),
]);

EventFollowUp? _disarmNest(RunState run, ChipCard? _) =>
    const StartFight(elite: false, encounter: _scarabNest, onWin: nestWon);

/// Ninho do Escaravelho's swarm was beaten: [_nestCredits] Créditos.
OfferChoice? nestWon(RunState run) {
  run.gainCredits(_nestCredits);
  return _notice(tr.eventNestWon(_nestCredits));
}

EventFollowUp? _grabPart(RunState run, ChipCard? _) {
  _payHp(run, _grabPartHp);
  if (run.hasRelic(Relics.superconductor)) {
    run.gainCredits(_symbolsCredits);
    return _notice(tr.eventNestSpareCoil(_symbolsCredits));
  }
  run.addRelic(Relics.superconductor);
  return _notice(tr.eventNestRipped(Relics.superconductor.name));
}

// Prisioneiro da Tribo.

const int _cageShockHp = 10;
const int _intelCredits = 60;

EventFollowUp? _freePrisoner(RunState run, ChipCard? _) {
  _payHp(run, _cageShockHp);
  return relicChoice(run);
}

EventFollowUp? _tradeIntel(RunState run, ChipCard? _) {
  run.gainCredits(_intelCredits);
  return null;
}

// Câmara de Estase.

const int _stasisShockHp = 20;

Encounter _stasisGuards(RunState run) => const Encounter([
  EnemySpawn(Enemies.sentinel, GridPos(5, 0)),
  EnemySpawn(Enemies.sentinel, GridPos(5, 2)),
]);

EventFollowUp? _forceStasis(RunState run, ChipCard? _) =>
    const StartFight(elite: true, encounter: _stasisGuards, onWin: relicChoice);

EventFollowUp? _hackStasis(RunState run, ChipCard? _) {
  final relic = run.random.nextBool() ? run.randomRelic() : null;
  if (relic == null) {
    _payHp(run, _stasisShockHp);
    return _notice(tr.eventStasisShock(_stasisShockHp));
  }
  run.addRelic(relic);
  return _notice(tr.eventStasisOpen(relic.name));
}

// Festa da Colheita.

const int _feastCredits = 40;

/// Base energy added to the next battle only (Festa da Colheita).
const int danceEnergy = 1;

EventFollowUp? _lootFeast(RunState run, ChipCard? _) {
  run.gainCredits(_feastCredits);
  final pool = run.cardsWhere((c) => c.rarity == Rarity.common).toList()
    ..shuffle(run.random);
  return CardChoice(tr.eventChooseCard, pool.take(3).toList());
}

EventFollowUp? _dance(RunState run, ChipCard? _) {
  run
    ..rest()
    ..nextBattleEnergy += danceEnergy;
  return null;
}

// Forja Ancestral.

const int _forgeHp = 10;

EventFollowUp? _forge(RunState run, ChipCard? picked) {
  _payHp(run, _forgeHp);
  _upgradePicked(run, picked);
  if (!run.deck.any((c) => _upgradeable(c.def))) return null;
  return PickCard(
    tr.eventChooseSecondCard,
    _upgradeSecond,
    upgrade: true,
    pickable: _upgradeable,
  );
}

bool _projectile(ChipDef def) => def.family == ChipFamily.projectile;

EventFollowUp? _smelt(RunState run, ChipCard? picked) {
  run.deck.remove(picked);
  if (run.deck.any((c) => _projectile(c.def))) {
    return PickCard(
      tr.eventForgeChooseSecond,
      _smeltSecond,
      pickable: _projectile,
    );
  }
  return meleeChoice(run);
}

EventFollowUp? _smeltSecond(RunState run, ChipCard picked) {
  run.deck.remove(picked);
  return meleeChoice(run);
}

/// 3 of the Corpo-a-corpo cards above Comum (Forja Ancestral).
CardChoice meleeChoice(RunState run) => CardChoice(
  tr.eventForgeChooseWeapon,
  ([
    for (final def in run.cardPool)
      if (def.family == ChipFamily.melee && def.rarity != Rarity.common) def,
  ]..shuffle(run.random)).take(3).toList(),
);

// Oráculo do Totem.

const int _kneelMaxHp = 5;

Encounter _totemGuards(RunState run) => const Encounter([
  EnemySpawn(Enemies.etWarrior, GridPos(4, 0)),
  EnemySpawn(Enemies.etShaman, GridPos(5, 1)),
  EnemySpawn(Enemies.etWarrior, GridPos(4, 2)),
]);

EventFollowUp? _destroyTotem(RunState run, ChipCard? _) =>
    const StartFight(elite: false, encounter: _totemGuards, onWin: relicChoice);

EventFollowUp? _askOracle(RunState run, ChipCard? _) =>
    CardChoice(tr.eventChooseCard, run.rollRewards(3));

EventFollowUp? _kneel(RunState run, ChipCard? _) {
  run
    ..maxHp += _kneelMaxHp
    ..hp += _kneelMaxHp;
  return null;
}

// Ponte Quebrada.

const int _fallHp = 25;
const int _jumpCredits = 50;

EventFollowUp? _jump(RunState run, ChipCard? _) {
  if (run.random.nextInt(10) < 3) {
    _payHp(run, _fallHp);
    return _notice(tr.eventBridgeFell(_fallHp));
  }
  run.gainCredits(_jumpCredits);
  final def = _addRandom(run, 1 + run.random.nextInt(2));
  return _notice(tr.eventBridgeCrossed(_jumpCredits, def.name));
}

EventFollowUp? _buildBridge(RunState run, ChipCard? picked) {
  run.deck.remove(picked);
  if (run.deck.isEmpty) return null;
  return PickCard(tr.eventBridgeMore, _buildSecond);
}

EventFollowUp? _buildSecond(RunState run, ChipCard picked) {
  run.deck.remove(picked);
  return null;
}

// The third mission: the abyss.

bool _curse(ChipDef def) => def == Chips.bug || def == Chips.whisper;

bool _notCurse(ChipDef def) => !_curse(def);

/// [count] distinct rare cards to pick one from.
CardChoice _rareChoice(RunState run, String title) {
  final pool = run.cardsWhere((c) => c.rarity == Rarity.rare).toList()
    ..shuffle(run.random);
  return CardChoice(title, pool.take(3).toList());
}

/// A rare relic the run doesn't own (any relic if none is left).
RelicDef? _rareRelic(RunState run) {
  final pool = [
    for (final r in run.relicPool)
      if (r.rarity == Rarity.rare && !run.hasRelic(r)) r,
  ];
  return pool.isEmpty
      ? run.randomRelic()
      : pool[run.random.nextInt(pool.length)];
}

/// A fight in the abyss was won: a rare relic instead of the usual spoils.
OfferChoice? rareRelicWon(RunState run) {
  final relic = _rareRelic(run);
  if (relic == null) return null;
  run.addRelic(relic);
  return _notice(tr.eventNoticeFound(relic.name));
}

/// [count] random shadows of act 3 on the enemy side.
Encounter _shadows(RunState run, int count) {
  const cells = [GridPos(4, 0), GridPos(5, 2), GridPos(5, 0)];
  final pool = Enemies.shadowBasics;
  return Encounter([
    for (var i = 0; i < count; i++)
      EnemySpawn(pool[run.random.nextInt(pool.length)], cells[i]),
  ]);
}

// Arquivo dos Últimos Dias.

const int _archiveMaxHp = 10;
const int _archiveCredits = 80;

EventFollowUp? _watchArchive(RunState run, ChipCard? _) {
  run
    ..maxHp -= _archiveMaxHp
    ..hp = min(run.hp, run.maxHp);
  return _rareChoice(run, tr.eventChooseCard);
}

EventFollowUp? _copyArchive(RunState run, ChipCard? _) {
  run
    ..gainCredits(_archiveCredits)
    ..deck.add(ChipCard(Chips.bug));
  return null;
}

// Os Que Fugiram.

Encounter _echoes(RunState run) => _shadows(run, 2);

EventFollowUp? _searchBodies(RunState run, ChipCard? _) {
  if (run.random.nextBool()) {
    return const StartFight(elite: false, encounter: _echoes, onWin: echoesWon);
  }
  return _bodiesRelic(run);
}

OfferChoice? _bodiesRelic(RunState run) {
  final relic = run.randomRelic();
  if (relic == null) return null;
  run.addRelic(relic);
  return _notice(tr.eventFledOnBodies(relic.name));
}

/// The Ecos fell: the relic on the bodies, and nothing else.
OfferChoice? echoesWon(RunState run) => _bodiesRelic(run);

EventFollowUp? _followGaze(RunState run, ChipCard? _) {
  run.deck.add(ChipCard(Chips.whisper));
  return _rareChoice(run, tr.eventChooseCard);
}

// Câmara do Sono Eterno.

/// Share of HP the act's boss loses (Reforçar as correntes).
const double chainsBossCut = 0.15;
const int _linkCredits = 60;

EventFollowUp? _reinforceChains(RunState run, ChipCard? picked) {
  run
    ..deck.remove(picked)
    ..bossHpCut += chainsBossCut;
  if (!run.deck.any((c) => _notCurse(c.def))) return null;
  return PickCard(
    tr.eventSleeperChooseSecond,
    _removeSecond,
    pickable: _notCurse,
  );
}

EventFollowUp? _removeSecond(RunState run, ChipCard picked) {
  run.deck.remove(picked);
  return null;
}

EventFollowUp? _stealLink(RunState run, ChipCard? _) {
  if (run.hasRelic(Relics.abyssLink)) {
    run.gainCredits(_linkCredits);
    return _notice(tr.eventSleeperSpareLink(_linkCredits));
  }
  run.addRelic(Relics.abyssLink);
  return _notice(tr.eventNoticeTake(Relics.abyssLink.name));
}

// Sussurro na Escuridão.

const int _earsHp = 5;

EventFollowUp? _acceptPact(RunState run, ChipCard? _) {
  run.deck.addAll([ChipCard(Chips.whisper), ChipCard(Chips.whisper)]);
  final families = [
    for (final family in ChipFamily.values)
      if (run.deck.any((c) => c.def.family == family && _upgradeable(c.def)))
        family,
  ];
  if (families.isEmpty) return null;
  return OfferChoice(tr.eventWhisperChooseFamily, [
    for (final family in families)
      EventOffer(family.label, (run) {
        for (final card in List.of(run.deck)) {
          if (card.def.family == family) run.upgrade(card);
        }
      }, description: tr.eventWhisperFamilyDescription(family.label)),
  ]);
}

EventFollowUp? _answerBack(RunState run, ChipCard? _) =>
    const StartFight(elite: true, onWin: rareRelicWon);

EventFollowUp? _coverEars(RunState run, ChipCard? _) {
  _payHp(run, _earsHp);
  return null;
}

// Biblioteca Viva.

const int _burnLibraryHp = 15;

bool _rewritable(ChipDef def) => _notCurse(def);

EventFollowUp? _readBook(RunState run, ChipCard? picked) {
  if (picked == null) return null;
  final pool = [
    for (final c in run.cardPool)
      if (c.rarity == picked.def.rarity &&
          c.id != picked.def.id &&
          Chips.upgradeOf(c) != null)
        c,
  ];
  if (pool.isEmpty) return null;
  final def = Chips.upgradeOf(pool[run.random.nextInt(pool.length)])!;
  run.deck[run.deck.indexOf(picked)] = ChipCard(def);
  return _notice(tr.eventNoticeBecame(picked.def.name, def.name));
}

EventFollowUp? _burnLibrary(RunState run, ChipCard? _) {
  _payHp(run, _burnLibraryHp);
  run.deck.removeWhere((c) => _curse(c.def));
  return null;
}

// Espelho Errado.

EventFollowUp? _touchMirror(RunState run, ChipCard? picked) {
  if (picked == null) return null;
  run.deck.add(ChipCard(picked.def));
  return _notice(tr.eventMirrorTwo(picked.def.name));
}

EventFollowUp? _breakMirror(RunState run, ChipCard? _) =>
    const StartFight(elite: true, onWin: mirrorWon);

/// Your Reflexo fell: 2 random uncommon cards.
OfferChoice? mirrorWon(RunState run) {
  final pool = run.cardsWhere((c) => c.rarity == Rarity.uncommon).toList()
    ..shuffle(run.random);
  final cards = pool.take(2).toList();
  run.deck.addAll([for (final def in cards) ChipCard(def)]);
  return _notice(tr.eventMirrorWon(_and([for (final c in cards) c.name])));
}

// Último Sobrevivente.

/// Battles with +1 base energy after hearing the story.
const int storyBattles = 2;

EventFollowUp? _hearStory(RunState run, ChipCard? _) {
  run
    ..hp = min(run.maxHp, run.hp + (run.maxHp * 0.5).round())
    ..energyBattles = storyBattles;
  return null;
}

EventFollowUp? _mercy(RunState run, ChipCard? _) {
  if (run.hasRelic(Relics.lastBlessing)) return null;
  run.addRelic(Relics.lastBlessing);
  return _notice(tr.eventNoticeReceive(Relics.lastBlessing.name));
}

// Altar do Inominável.

const int _namelessMaxHp = 15;

EventFollowUp? _offerMaxHp(RunState run, ChipCard? _) {
  run
    ..maxHp -= _namelessMaxHp
    ..hp = min(run.hp, run.maxHp);
  final pool = run.rollBossRelics();
  if (pool.isEmpty) return null;
  return OfferChoice(tr.eventChooseRelic, [
    for (final relic in pool)
      EventOffer(
        relic.name,
        (run) => run.addRelic(relic),
        description: relic.description,
        relic: relic,
      ),
  ]);
}

EventFollowUp? _offerBadge(RunState run, ChipCard? _) {
  run.credits = 0;
  final names = <String>[];
  for (var i = 0; i < 2; i++) {
    final relic = _rareRelic(run);
    if (relic == null) break;
    run.addRelic(relic);
    names.add(relic.name);
  }
  if (names.isEmpty) return null;
  return _notice(tr.eventNoticeAltarGrants(_and(names)));
}

Encounter _acolytes(RunState run) => _shadows(run, 3);

EventFollowUp? _desecrate(RunState run, ChipCard? _) =>
    const StartFight(elite: false, encounter: _acolytes, onWin: rareRelicWon);

// Fenda no Real.

const int _closeRiftHp = 10;

EventFollowUp? _takeHerGear(RunState run, ChipCard? _) {
  final pool = run.cardPool.toList();
  final def = pool[run.random.nextInt(pool.length)];
  run.deck.addAll([ChipCard(def), ChipCard(Chips.whisper)]);
  final relic = run.randomRelic();
  if (relic != null) run.addRelic(relic);
  return _notice(
    tr.eventNoticeTake(_and([def.name, if (relic != null) relic.name])),
  );
}

EventFollowUp? _closeRift(RunState run, ChipCard? picked) {
  _payHp(run, _closeRiftHp);
  return _upgradePicked(run, picked);
}

// Transmissão para a Base.

const int _supplyCredits = 100;

EventFollowUp? _askSupplies(RunState run, ChipCard? _) {
  run
    ..gainCredits(_supplyCredits)
    ..freeShopItem = true;
  return null;
}

EventFollowUp? _sendAlert(RunState run, ChipCard? _) {
  run.bossBarrier = true;
  return null;
}

abstract final class Events {
  // The first mission: the criminal organization's base.

  static final armory = EventDef(
    id: 'armory',
    title: () => tr.eventArmoryTitle,
    text: () => tr.eventArmoryBody,
    options: [
      EventOption(
        label: () => tr.eventArmoryOptLoot,
        cost: () => tr.eventArmoryOptLootCost,
        reward: () => tr.eventArmoryOptLootReward,
        apply: _loot,
      ),
      EventOption(
        label: () => tr.eventArmoryOptDismantle,
        cost: () => tr.eventRemoveCard,
        reward: () => tr.eventGainCredits(40),
        pick: EventPick.deckChip,
        apply: _dismantle,
      ),
      EventOption(label: () => tr.eventArmoryOptSneak, apply: _disconnect),
    ],
  );

  static final informant = EventDef(
    id: 'informant',
    title: () => tr.eventInformantTitle,
    text: () => tr.eventInformantBody,
    options: [
      EventOption(
        label: () => tr.eventInformantOptFree,
        cost: () => tr.eventInformantOptFreeCost,
        reward: () => tr.eventRelicOf2,
        apply: _freeInformant,
      ),
      EventOption(
        label: () => tr.eventInformantOptInterrogate,
        reward: () => tr.eventUpgradeCard,
        pick: EventPick.upgrade,
        pickable: _upgradeable,
        apply: _upgradePicked,
      ),
      EventOption(label: () => tr.eventInformantOptIgnore, apply: _disconnect),
    ],
  );

  static final securityTerminal = EventDef(
    id: 'securityTerminal',
    title: () => tr.eventTerminalTitle,
    text: () => tr.eventTerminalBody,
    options: [
      EventOption(
        label: () => tr.eventOptHack,
        cost: () => tr.eventTerminalOptHackCost,
        reward: () => tr.eventTerminalOptHackReward,
        apply: _hack,
      ),
      EventOption(
        label: () => tr.eventTerminalOptCopy,
        cost: () => tr.eventTerminalOptCopyCost,
        reward: () => tr.eventTerminalOptCopyReward,
        apply: _copyFiles,
      ),
      EventOption(label: () => tr.eventTerminalOptShutDown, apply: _disconnect),
    ],
  );

  static final vault = EventDef(
    id: 'vault',
    title: () => tr.eventVaultTitle,
    text: () => tr.eventVaultBody,
    options: [
      EventOption(
        label: () => tr.eventVaultOptForce,
        cost: () => tr.eventLoseHp(15),
        reward: () => tr.eventGainCredits(100),
        apply: _forceVault,
      ),
      EventOption(
        label: () => tr.eventVaultOptBlow,
        cost: () => tr.eventVaultOptBlowCost,
        reward: () => tr.eventGainCredits(150),
        pick: EventPick.deckChip,
        pickable: _explosive,
        apply: _blowVault,
      ),
      EventOption(label: () => tr.eventVaultOptLeave, apply: _disconnect),
    ],
  );

  static final shootingRange = EventDef(
    id: 'shootingRange',
    title: () => tr.eventRangeTitle,
    text: () => tr.eventRangeBody,
    options: [
      EventOption(
        label: () => tr.eventRangeOptPractice,
        cost: () => tr.eventLoseHp(10),
        reward: () => tr.eventRangeOptPracticeReward,
        pick: EventPick.upgrade,
        pickable: _upgradeableAttack,
        apply: _practice,
      ),
      EventOption(
        label: () => tr.eventRangeOptHard,
        cost: () => tr.eventLoseHp(20),
        reward: () => tr.eventRangeOptHardReward,
        pick: EventPick.upgrade,
        pickable: _upgradeableAttack,
        apply: _hardPractice,
      ),
      EventOption(label: () => tr.eventRangeOptWatch, apply: _disconnect),
    ],
  );

  static final undercoverAgent = EventDef(
    id: 'undercoverAgent',
    title: () => tr.eventAgentTitle,
    text: () => tr.eventAgentBody,
    options: [
      EventOption(
        label: () => tr.eventAgentOptGear,
        reward: () => tr.eventRelicOf2,
        apply: _takeGear,
      ),
      EventOption(
        label: () => tr.eventAgentOptCover,
        reward: () => tr.eventAgentOptCoverReward,
        pick: EventPick.upgrade,
        pickable: _upgradeable,
        apply: _cover,
      ),
      EventOption(
        label: () => tr.eventAgentOptSendAway,
        reward: () => tr.eventAgentOptSendAwayReward,
        apply: _sendAway,
      ),
    ],
  );

  static final clinic = EventDef(
    id: 'clinic',
    title: () => tr.eventClinicTitle,
    text: () => tr.eventClinicBody,
    options: [
      EventOption(
        label: () => tr.eventClinicOptChamber,
        cost: () => tr.eventClinicOptChamberCost(Chips.bug.name),
        reward: () => tr.eventHealHp(_clinicHeal),
        apply: _medChamber,
      ),
      EventOption(
        label: () => tr.eventClinicOptSupplies,
        reward: () => tr.eventClinicOptSuppliesReward(Chips.recover.name),
        apply: _stealSupplies,
      ),
      EventOption(
        label: () => tr.eventClinicOptImplant,
        cost: () => tr.eventLoseMaxHp(_implantMaxHp),
        reward: () => tr.eventClinicOptImplantReward,
        apply: _implant,
      ),
    ],
  );

  static final hangar = EventDef(
    id: 'hangar',
    title: () => tr.eventHangarTitle,
    text: () => tr.eventHangarBody,
    options: [
      EventOption(
        label: () => tr.eventHangarOptBox,
        cost: () => tr.eventCredits(_boxPrice),
        reward: () => tr.eventHangarOptBoxReward(Chips.bug.name),
        price: _boxPrice,
        apply: _mysteryBox,
      ),
      EventOption(
        label: () => tr.eventHangarOptTrade,
        cost: () => tr.eventHangarOptTradeCost,
        reward: () => tr.eventHangarOptTradeReward,
        pick: EventPick.deckChip,
        pickable: _tradeable,
        apply: _trade,
      ),
      EventOption(label: () => tr.eventLeave, apply: _disconnect),
    ],
  );

  static final shredder = EventDef(
    id: 'shredder',
    title: () => tr.eventShredderTitle,
    text: () => tr.eventShredderBody,
    options: [
      EventOption(
        label: () => tr.eventShredderOptShred,
        cost: () => tr.eventShredderOptShredCost(_shredHp),
        reward: () => tr.eventRemoveUpTo2,
        pick: EventPick.deckChip,
        apply: _shred,
      ),
      EventOption(
        label: () => tr.eventShredderOptRecover,
        reward: () => tr.eventShredderOptRecoverReward,
        apply: _recoverDocument,
      ),
      EventOption(label: () => tr.eventLeave, apply: _disconnect),
    ],
  );

  static final messHall = EventDef(
    id: 'messHall',
    title: () => tr.eventMessHallTitle,
    text: () => tr.eventMessHallBody,
    options: [
      EventOption(
        label: () => tr.eventMessHallOptSabotage,
        reward: () => tr.eventStunNextFight,
        apply: _sabotage,
      ),
      EventOption(
        label: () => tr.eventMessHallOptAmbush,
        cost: () => tr.eventMessHallOptAmbushCost,
        reward: () => tr.eventMessHallOptAmbushReward,
        apply: _ambush,
      ),
      EventOption(label: () => tr.eventLeave, apply: _disconnect),
    ],
  );

  static final all = [
    armory,
    informant,
    securityTerminal,
    vault,
    shootingRange,
    undercoverAgent,
    clinic,
    hangar,
    shredder,
    messHall,
  ];

  // The second mission: the ruins.

  static final mural = EventDef(
    id: 'mural',
    title: () => tr.eventMuralTitle,
    text: () => tr.eventMuralBody,
    options: [
      EventOption(
        label: () => tr.eventMuralOptDecipher,
        reward: () => tr.eventMuralOptDecipherReward,
        apply: _decipher,
      ),
      EventOption(
        label: () => tr.eventMuralOptCopy,
        reward: () =>
            tr.eventRelicOrCredits(Relics.decoder.name, _symbolsCredits),
        apply: _copySymbols,
      ),
      EventOption(label: () => tr.eventLeave, apply: _disconnect),
    ],
  );

  static final altar = EventDef(
    id: 'altar',
    title: () => tr.eventAltarTitle,
    text: () => tr.eventAltarBody,
    options: [
      EventOption(
        label: () => tr.eventAltarOptBlood,
        cost: () => tr.eventLoseMaxHp(_bloodMaxHp),
        reward: () => tr.eventRareRelic,
        apply: _offerBlood,
      ),
      EventOption(
        label: () => tr.eventAltarOptCard,
        cost: () => tr.eventRemoveCard,
        reward: () => tr.eventAltarOptCardReward,
        pick: EventPick.deckChip,
        apply: _offerCard,
      ),
      EventOption(label: () => tr.eventLeave, apply: _disconnect),
    ],
  );

  static final fountain = EventDef(
    id: 'fountain',
    title: () => tr.eventFountainTitle,
    text: () => tr.eventFountainBody,
    options: [
      EventOption(
        label: () => tr.eventFountainOptDrink,
        cost: () => tr.eventFountainOptDrinkCost(Chips.bug.name),
        reward: () => tr.eventFountainOptDrinkReward,
        apply: _drink,
      ),
      EventOption(
        label: () => tr.eventFountainOptFlask,
        reward: () => tr.eventFountainOptFlaskReward,
        apply: _fillFlask,
      ),
      EventOption(label: () => tr.eventLeave, apply: _disconnect),
    ],
  );

  static final scarabNest = EventDef(
    id: 'scarabNest',
    title: () => tr.eventNestTitle,
    text: () => tr.eventNestBody,
    options: [
      EventOption(
        label: () => tr.eventNestOptDisarm,
        cost: () => tr.eventNestOptDisarmCost,
        reward: () => tr.eventGainCredits(_nestCredits),
        apply: _disarmNest,
      ),
      EventOption(
        label: () => tr.eventNestOptGrab,
        cost: () => tr.eventLoseHp(_grabPartHp),
        reward: () =>
            tr.eventRelicOrCredits(Relics.superconductor.name, _symbolsCredits),
        apply: _grabPart,
      ),
      EventOption(label: () => tr.eventLeave, apply: _disconnect),
    ],
  );

  static final prisoner = EventDef(
    id: 'prisoner',
    title: () => tr.eventPrisonerTitle,
    text: () => tr.eventPrisonerBody,
    options: [
      EventOption(
        label: () => tr.eventPrisonerOptFree,
        cost: () => tr.eventPrisonerOptFreeCost(_cageShockHp),
        reward: () => tr.eventRelicOf2,
        apply: _freePrisoner,
      ),
      EventOption(
        label: () => tr.eventPrisonerOptTrade,
        reward: () => tr.eventGainCredits(_intelCredits),
        apply: _tradeIntel,
      ),
      EventOption(label: () => tr.eventPrisonerOptLeave, apply: _disconnect),
    ],
  );

  static final stasis = EventDef(
    id: 'stasis',
    title: () => tr.eventStasisTitle,
    text: () => tr.eventStasisBody,
    options: [
      EventOption(
        label: () => tr.eventStasisOptForce,
        cost: () => tr.eventStasisOptForceCost,
        reward: () => tr.eventRelicOf2,
        apply: _forceStasis,
      ),
      EventOption(
        label: () => tr.eventOptHack,
        cost: () => tr.eventStasisOptHackCost(_stasisShockHp),
        reward: () => tr.eventStasisOptHackReward,
        apply: _hackStasis,
      ),
      EventOption(label: () => tr.eventLeave, apply: _disconnect),
    ],
  );

  static final harvestFeast = EventDef(
    id: 'harvestFeast',
    title: () => tr.eventFeastTitle,
    text: () => tr.eventFeastBody,
    options: [
      EventOption(
        label: () => tr.eventFeastOptLoot,
        reward: () => tr.eventFeastOptLootReward(_feastCredits),
        apply: _lootFeast,
      ),
      EventOption(
        label: () => tr.eventFeastOptDance,
        reward: () => tr.eventFeastOptDanceReward(danceEnergy),
        apply: _dance,
      ),
      EventOption(
        label: () => tr.eventFeastOptSabotage,
        reward: () => tr.eventStunNextFight,
        apply: _sabotage,
      ),
    ],
  );

  static final forge = EventDef(
    id: 'forge',
    title: () => tr.eventForgeTitle,
    text: () => tr.eventForgeBody,
    options: [
      EventOption(
        label: () => tr.eventForgeOptForge,
        cost: () => tr.eventLoseHp(_forgeHp),
        reward: () => tr.eventForgeOptForgeReward,
        pick: EventPick.upgrade,
        pickable: _upgradeable,
        apply: _forge,
      ),
      EventOption(
        label: () => tr.eventForgeOptSmelt,
        cost: () => tr.eventForgeOptSmeltCost,
        reward: () => tr.eventForgeOptSmeltReward,
        pick: EventPick.deckChip,
        pickable: _projectile,
        apply: _smelt,
      ),
      EventOption(label: () => tr.eventLeave, apply: _disconnect),
    ],
  );

  static final oracle = EventDef(
    id: 'oracle',
    title: () => tr.eventOracleTitle,
    text: () => tr.eventOracleBody,
    options: [
      EventOption(
        label: () => tr.eventOracleOptAsk,
        reward: () => tr.eventOracleOptAskReward,
        apply: _askOracle,
      ),
      EventOption(
        label: () => tr.eventOracleOptDestroy,
        cost: () => tr.eventOracleOptDestroyCost,
        reward: () => tr.eventRelicOf2,
        apply: _destroyTotem,
      ),
      EventOption(
        label: () => tr.eventOracleOptKneel,
        reward: () => tr.eventGainMaxHp(_kneelMaxHp),
        apply: _kneel,
      ),
    ],
  );

  static final brokenBridge = EventDef(
    id: 'brokenBridge',
    title: () => tr.eventBridgeTitle,
    text: () => tr.eventBridgeBody,
    options: [
      EventOption(
        label: () => tr.eventBridgeOptJump,
        cost: () => tr.eventBridgeOptJumpCost(_fallHp),
        reward: () => tr.eventBridgeOptJumpReward(_jumpCredits),
        apply: _jump,
      ),
      EventOption(
        label: () => tr.eventBridgeOptBuild,
        reward: () => tr.eventRemoveUpTo2,
        pick: EventPick.deckChip,
        apply: _buildBridge,
      ),
      EventOption(label: () => tr.commonBack, apply: _disconnect),
    ],
  );

  /// The events of [act]; the ruins and the abyss have their own.
  static List<EventDef> of(int act) => switch (act) {
    2 => ruins,
    3 => abyss,
    _ => all,
  };

  // The third mission: the abyss.

  static final archive = EventDef(
    id: 'archive',
    title: () => tr.eventArchiveTitle,
    text: () => tr.eventArchiveBody,
    options: [
      EventOption(
        label: () => tr.eventArchiveOptWatch,
        cost: () => tr.eventLoseMaxHp(_archiveMaxHp),
        reward: () => tr.eventRareCardOf3,
        apply: _watchArchive,
      ),
      EventOption(
        label: () => tr.eventArchiveOptCopy,
        cost: () => tr.eventGetCard(Chips.bug.name),
        reward: () => tr.eventGainCredits(_archiveCredits),
        apply: _copyArchive,
      ),
      EventOption(label: () => tr.eventArchiveOptOff, apply: _disconnect),
    ],
  );

  static final fled = EventDef(
    id: 'fled',
    title: () => tr.eventFledTitle,
    text: () => tr.eventFledBody,
    options: [
      EventOption(
        label: () => tr.eventFledOptSearch,
        cost: () => tr.eventFledOptSearchCost,
        reward: () => tr.eventFledOptSearchReward,
        apply: _searchBodies,
      ),
      EventOption(
        label: () => tr.eventFledOptFollow,
        cost: () => tr.eventGetOneCard(Chips.whisper.name),
        reward: () => tr.eventRareCardOf3,
        apply: _followGaze,
      ),
      EventOption(label: () => tr.eventLeave, apply: _disconnect),
    ],
  );

  static final sleeper = EventDef(
    id: 'sleeper',
    title: () => tr.eventSleeperTitle,
    text: () => tr.eventSleeperBody,
    options: [
      EventOption(
        label: () => tr.eventSleeperOptChains,
        cost: () => tr.eventSleeperOptChainsCost,
        reward: () =>
            tr.eventSleeperOptChainsReward((chainsBossCut * 100).round()),
        pick: EventPick.deckChip,
        pickable: _notCurse,
        apply: _reinforceChains,
      ),
      EventOption(
        label: () => tr.eventSleeperOptLink,
        reward: () =>
            tr.eventRelicOrCredits(Relics.abyssLink.name, _linkCredits),
        apply: _stealLink,
      ),
      EventOption(label: () => tr.eventSleeperOptTiptoe, apply: _disconnect),
    ],
  );

  static final whisperDark = EventDef(
    id: 'whisperDark',
    title: () => tr.eventWhisperTitle,
    text: () => tr.eventWhisperBody,
    options: [
      EventOption(
        label: () => tr.eventWhisperOptPact,
        cost: () => tr.eventWhisperOptPactCost,
        reward: () => tr.eventWhisperOptPactReward,
        apply: _acceptPact,
      ),
      EventOption(
        label: () => tr.eventWhisperOptAnswer,
        cost: () => tr.eventWhisperOptAnswerCost,
        reward: () => tr.eventRareRelic,
        apply: _answerBack,
      ),
      EventOption(
        label: () => tr.eventWhisperOptEars,
        cost: () => tr.eventLoseHp(_earsHp),
        apply: _coverEars,
      ),
    ],
  );

  static final library = EventDef(
    id: 'library',
    title: () => tr.eventLibraryTitle,
    text: () => tr.eventLibraryBody,
    options: [
      EventOption(
        label: () => tr.eventLibraryOptRead,
        reward: () => tr.eventLibraryOptReadReward,
        pick: EventPick.deckChip,
        pickable: _rewritable,
        apply: _readBook,
      ),
      EventOption(
        label: () => tr.eventLibraryOptBurn,
        cost: () => tr.eventLoseHp(_burnLibraryHp),
        reward: () =>
            tr.eventLibraryOptBurnReward(Chips.bug.name, Chips.whisper.name),
        apply: _burnLibrary,
      ),
      EventOption(label: () => tr.eventLeave, apply: _disconnect),
    ],
  );

  static final mirror = EventDef(
    id: 'mirror',
    title: () => tr.eventMirrorTitle,
    text: () => tr.eventMirrorBody,
    options: [
      EventOption(
        label: () => tr.eventMirrorOptTouch,
        reward: () => tr.eventMirrorOptTouchReward,
        pick: EventPick.deckChip,
        pickable: _notCurse,
        apply: _touchMirror,
      ),
      EventOption(
        label: () => tr.eventMirrorOptBreak,
        cost: () => tr.eventMirrorOptBreakCost,
        reward: () => tr.eventMirrorOptBreakReward,
        apply: _breakMirror,
      ),
      EventOption(label: () => tr.eventMirrorOptTurn, apply: _disconnect),
    ],
  );

  static final survivor = EventDef(
    id: 'survivor',
    title: () => tr.eventSurvivorTitle,
    text: () => tr.eventSurvivorBody,
    options: [
      EventOption(
        label: () => tr.eventSurvivorOptStory,
        reward: () => tr.eventSurvivorOptStoryReward(storyBattles),
        apply: _hearStory,
      ),
      EventOption(
        label: () => tr.eventSurvivorOptMercy,
        reward: () => Relics.lastBlessing.name,
        apply: _mercy,
      ),
      EventOption(label: () => tr.eventLeave, apply: _disconnect),
    ],
  );

  static final namelessAltar = EventDef(
    id: 'namelessAltar',
    title: () => tr.eventNamelessTitle,
    text: () => tr.eventNamelessBody,
    options: [
      EventOption(
        label: () => tr.eventNamelessOptMaxHp,
        cost: () => tr.eventLoseMaxHp(_namelessMaxHp),
        reward: () => tr.eventNamelessOptMaxHpReward,
        apply: _offerMaxHp,
      ),
      EventOption(
        label: () => tr.eventNamelessOptBadge,
        cost: () => tr.eventNamelessOptBadgeCost,
        reward: () => tr.eventNamelessOptBadgeReward,
        apply: _offerBadge,
      ),
      EventOption(
        label: () => tr.eventNamelessOptDesecrate,
        cost: () => tr.eventNamelessOptDesecrateCost,
        reward: () => tr.eventRareRelic,
        apply: _desecrate,
      ),
    ],
  );

  static final rift = EventDef(
    id: 'rift',
    title: () => tr.eventRiftTitle,
    text: () => tr.eventRiftBody,
    options: [
      EventOption(
        label: () => tr.eventRiftOptGear,
        cost: () => tr.eventGetOneCard(Chips.whisper.name),
        reward: () => tr.eventRiftOptGearReward,
        apply: _takeHerGear,
      ),
      EventOption(
        label: () => tr.eventRiftOptClose,
        cost: () => tr.eventLoseHp(_closeRiftHp),
        reward: () => tr.eventUpgradeCard,
        pick: EventPick.upgrade,
        pickable: _upgradeable,
        apply: _closeRift,
      ),
      EventOption(label: () => tr.eventLeave, apply: _disconnect),
    ],
  );

  static final transmission = EventDef(
    id: 'transmission',
    title: () => tr.eventTransmissionTitle,
    text: () => tr.eventTransmissionBody,
    options: [
      EventOption(
        label: () => tr.eventTransmissionOptSupplies,
        reward: () => tr.eventTransmissionOptSuppliesReward(_supplyCredits),
        apply: _askSupplies,
      ),
      EventOption(
        label: () => tr.eventTransmissionOptAlert,
        reward: () => tr.eventTransmissionOptAlertReward,
        apply: _sendAlert,
      ),
      EventOption(
        label: () => tr.eventTransmissionOptNoRisk,
        apply: _disconnect,
      ),
    ],
  );

  static final abyss = [
    archive,
    fled,
    sleeper,
    whisperDark,
    library,
    mirror,
    survivor,
    namelessAltar,
    rift,
    transmission,
  ];

  static final ruins = [
    mural,
    altar,
    fountain,
    scarabNest,
    prisoner,
    stasis,
    harvestFeast,
    forge,
    oracle,
    brokenBridge,
  ];
}
