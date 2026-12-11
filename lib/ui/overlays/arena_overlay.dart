import 'package:flutter/material.dart';

import '../../domain/battle/bestiary.dart';
import '../../domain/chips/chip_library.dart';
import '../../game/audio.dart';
import '../../game/bestiary_progress.dart';
import '../../game/career_progress.dart';
import '../../game/star_cop_game.dart';
import '../../l10n/l10n.dart';
import '../components/components.dart';
import '../feedback.dart';
import '../theme.dart';
import '../widgets/sheet_sprite.dart';

/// Menu, "Arena": a combat test. Pick one of the starting decks open to the
/// career, or the DRAFT (a deck of card rewards picked before each fight),
/// and up to [Arena.maxFoes] enemies unlocked in the Compêndio (a
/// boss alone; all of them in debug mode), then fight them; the fight ends back here, picks kept.
class ArenaOverlay extends StatefulWidget {
  const ArenaOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  State<ArenaOverlay> createState() => _ArenaOverlayState();
}

class _ArenaOverlayState extends State<ArenaOverlay> {
  StarCopGame get game => widget.game;

  /// The starting decks the career has open.
  final _decks = [
    for (final deck in CareerProgress.instance.shownDecks)
      if (CareerProgress.instance.deckUnlocked(deck)) deck,
  ];

  late StarterDeck _deck = _decks.contains(game.arenaDeck)
      ? game.arenaDeck!
      : _decks.first;

  /// The DRAFT is picked instead of [_deck]: a deck of card rewards,
  /// made anew for each fight.
  late bool _draft = game.arenaDraft;

  /// One per deck button, the DRAFT's last: tapping a deck focuses it too,
  /// and focusing one (keyboard) picks it, so the focus cursor and the
  /// yellow frame stay on the same deck, like on the deck selection.
  late final _deckFocus = [
    for (var i = 0; i <= _decks.length; i++) FocusNode(),
  ];

  /// Picks deck [i]; past the decks, the DRAFT.
  void _pickDeck(int i) {
    final draft = i == _decks.length;
    if (draft == _draft && (draft || _decks[i] == _deck)) return;
    setState(() {
      _draft = draft;
      if (!draft) _deck = _decks[i];
    });
  }

  /// The button for deck [i] (past the decks, the DRAFT's), showing [child].
  Widget _deckButton(int i, Widget child) {
    final picked = i == _decks.length ? _draft : !_draft && _decks[i] == _deck;
    // No tooltip: the deck's name is right above.
    return PetButton.custom(
      size: PetButtonSize.icon,
      selected: picked,
      // The focus starts on the deck picked.
      autofocus: picked,
      focusNode: _deckFocus[i],
      onFocusChange: (focused) {
        if (focused) _pickDeck(i);
      },
      onPressed: () {
        _deckFocus[i].requestFocus();
        _pickDeck(i);
      },
      child: child,
    );
  }

  @override
  void dispose() {
    for (final node in _deckFocus) {
      node.dispose();
    }
    super.dispose();
  }

  /// The enemies the Compêndio has unlocked; all of them in debug mode
  /// ([BestiaryProgress.unlocked]).
  final _known = [
    for (final entry in Bestiary.all)
      if (BestiaryProgress.instance.unlocked(entry)) entry,
  ];

  /// The last picks, but only those still unlocked (debug mode may have
  /// been turned off since).
  late final List<FoeEntry> _foes = [
    for (final entry in game.arenaFoes)
      if (_known.contains(entry)) entry,
  ];

  /// [entry] added to the picks: a boss replaces them all, and anything
  /// else replaces a boss. Null if it can't be added (full, or no room on
  /// the grid).
  List<FoeEntry>? _with(FoeEntry entry) {
    final boss = entry.tier == FoeTier.boss;
    final picks = boss || _foes.any((f) => f.tier == FoeTier.boss)
        ? [entry]
        : [..._foes, entry];
    return Arena.encounter(picks) == null ? null : picks;
  }

  void _add(FoeEntry entry) {
    final picks = _with(entry);
    if (picks == null) return;
    setState(
      () => _foes
        ..clear()
        ..addAll(picks),
    );
  }

  void _remove(int i) => setState(() => _foes.removeAt(i));

  static Color _tierColor(FoeTier tier) => switch (tier) {
    FoeTier.common => AppColors.text,
    FoeTier.elite => AppColors.warning,
    FoeTier.boss => bossColor,
  };

  /// [entry]'s sprite fitted in a [size] square.
  Widget _sprite(FoeEntry entry, double size) {
    final sprite = game.sprites.enemy(entry.def);
    final longest = sprite.src.width > sprite.src.height
        ? sprite.src.width
        : sprite.src.height;
    return SizedBox.square(
      dimension: size,
      child: Center(
        child: SheetSprite(sprite: sprite, scale: size / longest),
      ),
    );
  }

  static const _leftWidth = 168.0;
  static const _slotSize = 28.0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ready = Arena.encounter(_foes) != null;
    return Scanlines(
      child: Padding(
        padding: Insets.screen,
        child: Column(
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: _leftWidth,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ScreenTitle(l10n.menuArena, expand: true),
                        const SizedBox(height: Space.sm),
                        Text(
                          _draft
                              ? l10n.arenaDraftName(StarCopGame.draftPicks)
                              : _deck.name,
                          style: GbText.highlight,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: Space.xs),
                        Wrap(
                          spacing: Space.xs,
                          runSpacing: Space.xs,
                          children: [
                            for (final (i, deck) in _decks.indexed)
                              _deckButton(
                                i,
                                SheetSprite(
                                  sprite: game.sprites.chip(
                                    deck.cards.first.$1,
                                  ),
                                  scale: 1,
                                ),
                              ),
                            _deckButton(
                              _decks.length,
                              // As big as the decks' card art.
                              SizedBox.fromSize(
                                size: game.sprites
                                    .chip(_decks.first.cards.first.$1)
                                    .src
                                    .size,
                                child: Center(
                                  child: Text('?', style: GbText.highlight),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: Space.md),
                        PetWindow(
                          title: l10n.arenaFoesTitle(
                            _foes.length,
                            Arena.maxFoes,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              for (var i = 0; i < Arena.maxFoes; i++) _slot(i),
                            ],
                          ),
                        ),
                        const SizedBox(height: Space.xs),
                        Text(l10n.arenaHint, style: GbText.muted),
                      ],
                    ),
                  ),
                  const SizedBox(width: Space.md),
                  Expanded(child: _list(l10n)),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                PetButton(label: l10n.commonBack, onPressed: game.backToMenu),
                PetButton(
                  label: l10n.arenaFight,
                  onPressed: ready
                      ? () {
                          GameAudio.instance.play(Sfx.confirm);
                          if (_draft) {
                            game.startArenaDraft(_foes);
                          } else {
                            game.startArenaBattle(_deck, _foes);
                          }
                        }
                      : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Picked enemy [i], tapped to take it out; an empty frame past the
  /// picks.
  Widget _slot(int i) {
    final entry = i < _foes.length ? _foes[i] : null;
    // Past a boss there is no room for anything else.
    final closed = entry == null && _foes.any((f) => f.tier == FoeTier.boss);
    return GestureDetector(
      onTap: entry == null ? null : withTap(() => _remove(i)),
      child: Container(
        width: _slotSize + Space.md,
        height: _slotSize + Space.md,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.backgroundInset,
          border: Border.all(
            color: entry == null
                ? AppColors.textDisabled
                : _tierColor(entry.tier),
            width: Stroke.thin,
          ),
        ),
        child: entry != null
            ? Tooltip(message: entry.def.name, child: _sprite(entry, _slotSize))
            : Text(
                closed ? 'x' : '+',
                style: GbText.small.copyWith(color: AppColors.textDisabled),
              ),
      ),
    );
  }

  /// The unlocked enemies of the [Bestiary], by mission; tapped to add it.
  Widget _list(AppLocalizations l10n) => PetWindow(
    title: l10n.arenaListTitle,
    expand: true,
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_known.isEmpty) Text(l10n.arenaNoFoes, style: GbText.disabled),
          for (final act in const [1, 2, 3])
            // A mission with nothing unlocked yet is left out.
            if (_known.any((e) => e.act == act)) ...[
              Text(
                l10n.compendiumMission(act),
                style: GbText.body.copyWith(color: AppColors.highlight),
              ),
              for (final entry in _known)
                if (entry.act == act) _row(entry),
              const SizedBox(height: Space.md),
            ],
        ],
      ),
    ),
  );

  Widget _row(FoeEntry entry) {
    final open = _with(entry) != null;
    final color = open ? _tierColor(entry.tier) : AppColors.textDisabled;
    final count = _foes.where((f) => f == entry).length;
    return GestureDetector(
      onTap: open ? withTap(() => _add(entry)) : null,
      child: Opacity(
        opacity: open ? 1 : Fade.dimmed,
        child: Container(
          margin: const EdgeInsets.only(bottom: Space.xxs),
          padding: const EdgeInsets.symmetric(
            horizontal: Space.xs,
            vertical: Space.xxs,
          ),
          decoration: BoxDecoration(
            color: count > 0 ? AppColors.background : null,
            border: Border.all(
              color: count > 0 ? AppColors.highlight : Colors.transparent,
              width: Stroke.hairline,
            ),
          ),
          child: Row(
            children: [
              _sprite(entry, 14),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Text(
                  entry.def.name,
                  overflow: TextOverflow.ellipsis,
                  style: GbText.small.copyWith(color: color),
                ),
              ),
              if (count > 0) ...[
                PetBadge.count(count),
                const SizedBox(width: Space.sm),
              ],
              Text(
                entry.tier.label,
                style: GbText.small.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
