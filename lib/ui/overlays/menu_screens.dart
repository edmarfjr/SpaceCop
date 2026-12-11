import 'dart:math';

import 'package:flame/components.dart' show Sprite;
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';

import '../../domain/chips/battle_chip.dart';
import '../../domain/chips/chip_library.dart';
import '../../domain/meta/career.dart';
import '../../domain/meta/commendations.dart';
import '../../domain/meta/threat.dart';
import '../../game/career_progress.dart';
import '../../game/star_cop_game.dart';
import '../../l10n/l10n.dart';
import '../components/components.dart';
import '../theme.dart';
import '../widgets/card_showcase.dart';
import '../widgets/chip_card_view.dart';
import '../widgets/sheet_sprite.dart';

/// While the game starts: the title and a bar filling as the art loads.
/// Looks like the page's own loader (web/index.html), shown before it.
class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key, required this.progress});

  final ValueListenable<double> progress;

  @override
  Widget build(BuildContext context) => ScreenPanel(
    title: context.l10n.appTitle,
    children: [
      const SizedBox(height: 10),
      Text(context.l10n.menuLoading, style: GbText.body),
      const SizedBox(height: Space.lg),
      ValueListenableBuilder(
        valueListenable: progress,
        builder: (context, done, _) => PetProgressBar(
          value: done,
          width: 120,
          height: 8,
          color: AppColors.success,
          track: AppColors.backgroundInset,
          border: AppColors.text,
        ),
      ),
    ],
  );
}

/// The title screen: a new run, or the saved one.
class MenuOverlay extends StatelessWidget {
  const MenuOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final buttons = [
      if (game.savedRun != null) (l10n.commonContinue, game.continueRun),
      (l10n.menuNewGame, game.startNewRun),
      (l10n.menuArena, game.openArena),
      (l10n.menuCompendium, game.openCompendium),
      (l10n.commonManual, game.openManual),
      (l10n.commonSettings, game.openSettings),
    ];
    return ScreenPanel(
      header: _AnimatedTitle(frames: game.sprites.titleFx),
      children: [
        const SizedBox(height: 10),
        PetMenu(
          title: l10n.menuWindowTitle,
          width: 104,
          children: [
            for (final (i, (label, action)) in buttons.indexed)
              PetButton(label: label, autofocus: i == 0, onPressed: action),
          ],
        ),
      ],
    );
  }
}

/// After "Novo jogo": pick one of [Chips.starterDecks] to start the run with.
class DeckSelectOverlay extends StatefulWidget {
  const DeckSelectOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  State<DeckSelectOverlay> createState() => _DeckSelectOverlayState();
}

class _DeckSelectOverlayState extends State<DeckSelectOverlay> {
  int _index = 0;

  /// The card tapped in the deck's box, shown in the showcase; null shows
  /// the deck's first card, the one on its button.
  ChipDef? _card;

  /// Shows deck [i], from the showcase's default card.
  void _showDeck(int i) => setState(() {
    if (i != _index) _card = null;
    _index = i;
  });

  /// Tapping a deck focuses it too, so the focus frame marks the deck shown.
  final _focus = [
    for (final _ in CareerProgress.instance.shownDecks) FocusNode(),
  ];

  /// The decks offered; locked ones are shown but can't start a run.
  final _decks = CareerProgress.instance.shownDecks;

  /// The Nível de Ameaça picked; starts at the highest one open.
  int _threat = CareerProgress.instance.threatUnlockedUpTo;

  void _changeThreat(int by) => setState(
    () => _threat = (_threat + by).clamp(
      0,
      CareerProgress.instance.threatUnlockedUpTo,
    ),
  );

  StarCopGame get game => widget.game;

  @override
  void dispose() {
    for (final node in _focus) {
      node.dispose();
    }
    super.dispose();
  }

  /// Card width in the list: twice the frame, so the art stays pixel-sharp.
  static const _cardWidth = 64.0;
  static const _cardGap = Space.xs;
  static const _boxWidth =
      _cardWidth * 3 + _cardGap * 2 + Space.md * 2 + Stroke.thin * 2;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final career = CareerProgress.instance;
    final deck = _decks[_index];
    final locked = !career.deckUnlocked(deck);
    final commendation = Commendations.forDeck(deck.id);
    final shown = _card ?? deck.cards.first.$1;
    final cardCount = deck.cards.fold(0, (n, c) => n + c.$2);
    return Scanlines(
      child: Padding(
        padding: Insets.screen,
        child: Column(
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _CareerStatus(xp: career.xp),
                        const SizedBox(height: Space.sm),
                        ScreenTitle(deck.name, expand: true),
                        const SizedBox(height: Space.sm),
                        if (locked && commendation != null)
                          // What unlocks it, with the progress so far.
                          Text(
                            l10n.deckSelectLocked(
                              commendation.name,
                              commendation.task,
                              min(
                                commendation.progress(career.record),
                                commendation.goal,
                              ),
                              commendation.goal,
                            ),
                            style: GbText.small.copyWith(
                              color: AppColors.caution,
                            ),
                          )
                        else
                          Text(deck.tagline, style: GbText.small),
                        // The Nível de Ameaça, once a mission was won, and
                        // what the one picked adds.
                        if (career.threatUnlockedUpTo > 0) ...[
                          const SizedBox(height: Space.sm),
                          _ThreatPicker(
                            threat: _threat,
                            max: career.threatUnlockedUpTo,
                            onChange: _changeThreat,
                          ),
                        ],
                        if (_threat > 0) ...[
                          const SizedBox(height: Space.xs),
                          Text(
                            _threat > 1
                                ? l10n.deckSelectThreatAndBelow(
                                    _threat,
                                    Threat.modifier(_threat),
                                  )
                                : l10n.deckSelectThreat(
                                    _threat,
                                    Threat.modifier(_threat),
                                  ),
                            style: GbText.small.copyWith(
                              color: AppColors.warning,
                            ),
                          ),
                        ],
                        const SizedBox(height: 6),
                        FittedBox(
                          fit: BoxFit.contain,
                          child: Center(
                            child: CardShowcase(
                              sprites: game.sprites,
                              def: shown,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: Space.md),
                  SizedBox(
                    width: _boxWidth,
                    child: PetWindow(
                      title: l10n.deckSelectCardCount(cardCount),
                      expand: true,
                      child: SingleChildScrollView(
                        // A new deck starts its list from the top.
                        key: ValueKey(_index),
                        child: Wrap(
                          spacing: _cardGap,
                          runSpacing: _cardGap,
                          children: [
                            for (final (def, count) in deck.cards)
                              Stack(
                                children: [
                                  // Framed: the card in the showcase.
                                  SelectionFrame(
                                    selected: def == shown,
                                    child: ChipCardView(
                                      def: def,
                                      sprites: game.sprites,
                                      width: _cardWidth,
                                      selected: def == shown,
                                      onTap: () => setState(() => _card = def),
                                    ),
                                  ),
                                  if (count > 1)
                                    Positioned(
                                      right: 0,
                                      bottom: 0,
                                      child: PetBadge.count(count),
                                    ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Space.md),
            Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: PetButton(
                      label: l10n.commonBack,
                      onPressed: game.backToMenu,
                    ),
                  ),
                ),
                for (final (i, option) in _decks.indexed) ...[
                  if (i > 0) const SizedBox(width: Space.md),
                  Tooltip(
                    message: option.name,
                    // The deck shown keeps a yellow frame when the focus is
                    // elsewhere.
                    child: PetButton.custom(
                      size: PetButtonSize.icon,
                      selected: i == _index,
                      autofocus: i == 0,
                      focusNode: _focus[i],
                      onFocusChange: (focused) {
                        if (focused) _showDeck(i);
                      },
                      onPressed: () {
                        _focus[i].requestFocus();
                        _showDeck(i);
                      },
                      // A locked deck's button is dimmed.
                      child: Opacity(
                        opacity: career.deckUnlocked(option) ? 1 : Fade.locked,
                        child: SheetSprite(
                          sprite: game.sprites.chip(option.cards.first.$1),
                          scale: 1,
                        ),
                      ),
                    ),
                  ),
                ],
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: PetButton(
                      label: l10n.deckSelectStart,
                      onPressed: locked
                          ? null
                          : () => game.startRunWith(deck, threat: _threat),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Above the deck's name: the career's rank, and under it a bar of the XP
/// between this rank and the next, between the current level (the rank's
/// place in [Career.ranks]) and the next one.
class _CareerStatus extends StatelessWidget {
  const _CareerStatus({required this.xp});

  final int xp;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rank = Career.rankOf(xp);
    final next = Career.nextRank(xp);
    final progress = next == null ? 1.0 : (xp - rank.xp) / (next.xp - rank.xp);
    final level = Career.rankIndex(xp) + 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(rank.name.toUpperCase(), style: GbText.highlight),
        const SizedBox(height: Space.xs),
        Row(
          children: [
            Text(l10n.careerLevel(level), style: GbText.small),
            const SizedBox(width: Space.md),
            Expanded(
              child: PetProgressBar(
                value: progress,
                color: AppColors.xp,
                track: AppColors.backgroundInset,
                border: AppColors.frame,
              ),
            ),
            // At the last rank the bar is full and nothing follows it.
            if (next != null) ...[
              const SizedBox(width: Space.md),
              Text(l10n.careerLevel(level + 1), style: GbText.muted),
            ],
          ],
        ),
      ],
    );
  }
}

/// "- AMEAÇA N +": picks the Nível de Ameaça, from 0 to [max]; above 0 the
/// label turns [AppColors.warning].
class _ThreatPicker extends StatelessWidget {
  const _ThreatPicker({
    required this.threat,
    required this.max,
    required this.onChange,
  });

  final int threat;
  final int max;
  final ValueChanged<int> onChange;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      PetButton(
        label: '-',
        size: PetButtonSize.compact,
        onPressed: threat > 0 ? () => onChange(-1) : null,
      ),
      const SizedBox(width: Space.md),
      Text(
        context.l10n.deckSelectThreatLabel(threat),
        style: GbText.small.copyWith(
          color: threat > 0 ? AppColors.warning : AppColors.text,
        ),
      ),
      const SizedBox(width: Space.md),
      PetButton(
        label: '+',
        size: PetButtonSize.compact,
        onPressed: threat < max ? () => onChange(1) : null,
      ),
    ],
  );
}

/// The menu's title: plays [frames] once as the menu opens, then holds the
/// last one. The frames are taller than the final title: the band it ends
/// on takes the layout room, the start of the animation spills over it.
class _AnimatedTitle extends StatefulWidget {
  const _AnimatedTitle({required this.frames});

  final List<Sprite> frames;

  static const _frameTime = Duration(milliseconds: 100);

  /// Rows of the frame the finished title sits on.
  static const _height = 44.0;

  @override
  State<_AnimatedTitle> createState() => _AnimatedTitleState();
}

class _AnimatedTitleState extends State<_AnimatedTitle>
    with SingleTickerProviderStateMixin {
  late final AnimationController _play = AnimationController(
    vsync: this,
    duration: _AnimatedTitle._frameTime * widget.frames.length,
  )..forward();

  @override
  void dispose() {
    _play.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final frames = widget.frames;
    final size = frames.first.src.size;
    return SizedBox(
      width: size.width,
      height: _AnimatedTitle._height,
      child: OverflowBox(
        maxHeight: size.height,
        child: AnimatedBuilder(
          animation: _play,
          builder: (context, _) => SheetSprite(
            sprite:
                frames[min(
                  frames.length - 1,
                  (_play.value * frames.length).floor(),
                )],
            scale: 1,
          ),
        ),
      ),
    );
  }
}
