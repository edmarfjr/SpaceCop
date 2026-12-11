import 'package:flutter/material.dart';

import '../../domain/chips/battle_chip.dart';
import '../../game/audio.dart';
import '../../game/settings.dart';
import '../../game/star_cop_game.dart';
import '../../game/tutorial_progress.dart';
import '../../l10n/l10n.dart';
import '../components/components.dart';
import '../feedback.dart';
import '../theme.dart';
import '../widgets/card_showcase.dart';
import '../widgets/chip_picker.dart';

/// Pause icon in battle: a button to resume (a stray tap doesn't), the
/// deck, the manual, the settings, and quitting.
class PauseOverlay extends StatelessWidget {
  const PauseOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scrim(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ScreenTitle(l10n.pauseTitle),
          const SizedBox(height: Space.xs),
          Text(l10n.pauseTime(game.run.playTime), style: GbText.highlight),
          const SizedBox(height: Space.lg),
          PetMenu(
            children: [
              for (final (i, (label, action)) in [
                (l10n.commonContinue, game.closeMenus),
                (l10n.pauseViewDeck, game.showDeck),
                (l10n.commonManual, game.openManualOverRun),
                (l10n.commonSettings, game.openSettings),
                // An Arena fight isn't saved: back to its screen.
                if (game.inArena)
                  (l10n.arenaLeave, game.leaveArenaBattle)
                else
                  // Saved: "Continuar" on the title screen picks it up.
                  (l10n.commonMainMenu, game.saveAndQuit),
              ].indexed)
                PetButton(label: label, autofocus: i == 0, onPressed: action),
              if (game.tutorial != null)
                PetButton(
                  label: l10n.tutorialSkip,
                  variant: PetButtonVariant.danger,
                  onPressed: () => showDialog<void>(
                    context: context,
                    barrierColor: AppColors.scrim,
                    builder: (_) => _SkipTutorialDialog(game: game),
                  ),
                ),
              if (!game.inArena)
                PetButton(
                  label: l10n.pauseAbandon,
                  variant: PetButtonVariant.danger,
                  onPressed: () => showDialog<void>(
                    context: context,
                    barrierColor: AppColors.scrim,
                    builder: (_) => _AbandonDialog(game: game),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// "Pular tutorial?": the rest of the battle is a normal one; focus on
/// "Voltar".
class _SkipTutorialDialog extends StatelessWidget {
  const _SkipTutorialDialog({required this.game});

  final StarCopGame game;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final navigator = Navigator.of(context);
    return VirtualScreen(
      child: Center(
        child: PetDialog(
          width: 180,
          accent: AppColors.caution,
          title: l10n.tutorialSkipTitle,
          message: l10n.tutorialSkipBody,
          actions: [
            PetButton(
              label: l10n.commonBack,
              autofocus: true,
              onPressed: navigator.pop,
            ),
            PetButton(
              label: l10n.tutorialSkipConfirm,
              variant: PetButtonVariant.danger,
              onPressed: () {
                navigator.pop();
                game.skipTutorial();
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// "Abandonar run?": the run ends with its report; focus on "Voltar".
class _AbandonDialog extends StatelessWidget {
  const _AbandonDialog({required this.game});

  final StarCopGame game;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final navigator = Navigator.of(context);
    return VirtualScreen(
      child: Center(
        child: PetDialog(
          width: 180,
          accent: AppColors.caution,
          title: l10n.abandonTitle,
          message: l10n.abandonBody,
          actions: [
            PetButton(
              label: l10n.commonBack,
              autofocus: true,
              onPressed: navigator.pop,
            ),
            PetButton(
              label: l10n.abandonConfirm,
              variant: PetButtonVariant.danger,
              onPressed: () {
                navigator.pop();
                game.abandonRun();
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// From the menu or the pause, all on one screen: a PET window for the
/// sound (music and effects volumes, mute) and one for the language.
class SettingsOverlay extends StatefulWidget {
  const SettingsOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  State<SettingsOverlay> createState() => _SettingsOverlayState();
}

class _SettingsOverlayState extends State<SettingsOverlay> {
  static const _volumeStep = 0.1;

  /// Width of the language window; the sound window takes the rest.
  static const _languageWidth = 112.0;

  final _audio = GameAudio.instance;
  final _settings = GameSettings.instance;
  final _tutorial = TutorialProgress.instance;

  void _setMusic(double volume) =>
      setState(() => _audio.setMusicVolume(volume));

  void _setSfx(double volume) {
    setState(() => _audio.setSfxVolume(volume));
    _audio.play(Sfx.tap);
  }

  void _setMuted(bool muted) {
    if (_audio.muted != muted) setState(_audio.toggleMute);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scanlines(
      child: Padding(
        padding: const EdgeInsets.all(Space.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ScreenTitle(l10n.settingsTitle, expand: true),
            const SizedBox(height: Space.xl),
            // The two windows side by side, same height, in the middle.
            Expanded(
              child: Center(
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: PetWindow(
                          title: l10n.settingsSound,
                          padding: const EdgeInsets.all(5),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _VolumeRow(
                                label: l10n.settingsMusic,
                                volume: _audio.musicVolume,
                                muted: _audio.muted,
                                step: _volumeStep,
                                onChange: _setMusic,
                                autofocus: true,
                              ),
                              const SizedBox(height: 5),
                              _VolumeRow(
                                label: l10n.settingsEffects,
                                volume: _audio.sfxVolume,
                                muted: _audio.muted,
                                step: _volumeStep,
                                onChange: _setSfx,
                              ),
                              const SizedBox(height: Space.lg),
                              Row(
                                children: [
                                  _RowLabel(l10n.settingsAudio),
                                  PetButton(
                                    label: l10n.settingsOn,
                                    selected: !_audio.muted,
                                    onPressed: () => _setMuted(false),
                                  ),
                                  const SizedBox(width: Space.sm),
                                  PetButton(
                                    label: l10n.settingsOff,
                                    selected: _audio.muted,
                                    onPressed: () => _setMuted(true),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: Space.lg),
                      SizedBox(
                        width: _languageWidth,
                        child: PetMenu(
                          title: l10n.settingsLanguage,
                          children: [
                            for (final language in GameLanguage.values)
                              PetButton(
                                label: language.label,
                                selected: language == _settings.language.value,
                                onPressed: () => setState(
                                  () => _settings.setLanguage(language),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // CRT: the retro TV filter over every screen.
            Row(
              children: [
                _RowLabel(l10n.settingsCrt),
                PetButton(
                  label: l10n.settingsOn,
                  selected: _settings.crt.value,
                  onPressed: () => setState(() => _settings.setCrt(true)),
                ),
                const SizedBox(width: Space.sm),
                PetButton(
                  label: l10n.settingsTutorialOff,
                  selected: !_settings.crt.value,
                  onPressed: () => setState(() => _settings.setCrt(false)),
                ),
              ],
            ),
            const SizedBox(height: Space.sm),
            // DEBUG: on, every card, relic and deck is open.
            Row(
              children: [
                const _RowLabel('DEBUG'),
                PetButton(
                  label: l10n.settingsOn,
                  selected: _settings.debug.value,
                  onPressed: () => setState(() => _settings.setDebug(true)),
                ),
                const SizedBox(width: Space.sm),
                PetButton(
                  label: l10n.settingsTutorialOff,
                  selected: !_settings.debug.value,
                  onPressed: () => setState(() => _settings.setDebug(false)),
                ),
              ],
            ),
            const SizedBox(height: Space.sm),
            // "Tutorial": on, the next run starts with the combat tutorial.
            Row(
              children: [
                _RowLabel(l10n.settingsTutorial),
                PetButton(
                  label: l10n.settingsOn,
                  selected: !_tutorial.done,
                  onPressed: () => setState(() => _tutorial.done = false),
                ),
                const SizedBox(width: Space.sm),
                PetButton(
                  label: l10n.settingsTutorialOff,
                  selected: _tutorial.done,
                  onPressed: () => setState(() => _tutorial.done = true),
                ),
                const Spacer(),
                PetButton(
                  label: l10n.commonBack,
                  onPressed: widget.game.closeSettings,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// The label column of the sound window's rows.
class _RowLabel extends StatelessWidget {
  const _RowLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) =>
      SizedBox(width: 44, child: Text(text, style: GbText.body, maxLines: 1));
}

/// "Label  [-] ▮▮▮▮▮▯▯▯▯▯ [+]  50%". The bar's cells can be tapped too.
/// Grayed out while the sound is [muted].
class _VolumeRow extends StatelessWidget {
  const _VolumeRow({
    required this.label,
    required this.volume,
    required this.muted,
    required this.step,
    required this.onChange,
    this.autofocus = false,
  });

  final String label;
  final double volume;
  final bool muted;
  final double step;
  final ValueChanged<double> onChange;
  final bool autofocus;

  static const _cells = 10;

  @override
  Widget build(BuildContext context) {
    final level = (volume * _cells).round();
    final fill = muted ? AppColors.textDisabled : AppColors.focus;
    return Row(
      children: [
        _RowLabel(label),
        PetButton(
          label: '-',
          size: PetButtonSize.compact,
          autofocus: autofocus,
          onPressed: level > 0 ? () => onChange(volume - step) : null,
        ),
        const SizedBox(width: Space.sm),
        for (var i = 0; i < _cells; i++)
          GestureDetector(
            onTap: withTap(() => onChange((i + 1) / _cells)),
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0.5),
              child: Container(
                width: 6,
                height: 9,
                decoration: BoxDecoration(
                  color: i < level ? fill : AppColors.background,
                  border: Border.all(
                    color: AppColors.frame,
                    width: Stroke.hairline,
                  ),
                ),
              ),
            ),
          ),
        const SizedBox(width: Space.sm),
        PetButton(
          label: '+',
          size: PetButtonSize.compact,
          onPressed: level < _cells ? () => onChange(volume + step) : null,
        ),
        Expanded(
          child: Text(
            context.l10n.settingsVolume(level * 10),
            style: GbText.body.copyWith(
              color: muted ? AppColors.textDisabled : AppColors.text,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}

/// Deck icon in battle, or "Deck" on the map: the run's deck, read-only.
/// In battle, tabs split it into the draw pile, the hand and the discard
/// pile (the draw pile grouped, so its order stays hidden). A tap anywhere
/// but the tabs closes it.
class DeckOverlay extends StatefulWidget {
  const DeckOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  State<DeckOverlay> createState() => _DeckOverlayState();
}

enum _DeckTab {
  draw,
  hand,
  discard,
  all;

  String label(AppLocalizations l10n) => switch (this) {
    draw => l10n.deckTabDraw,
    hand => l10n.deckTabHand,
    discard => l10n.deckTabDiscard,
    all => l10n.deckTabAll,
  };
}

class _DeckOverlayState extends State<DeckOverlay> {
  _DeckTab _tab = _DeckTab.draw;

  /// The card tapped, shown big with its use (see [CardPreview]).
  ChipDef? _zoomed;

  StarCopGame get game => widget.game;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final deck = game.battleWorld?.battle.deck;
    List<ChipCard> cards(_DeckTab tab) => switch (tab) {
      _DeckTab.draw => deck!.drawPile,
      _DeckTab.hand => deck!.hand,
      _DeckTab.discard => deck!.discardPile,
      _DeckTab.all => game.run.deck,
    };
    final tab = deck == null ? _DeckTab.all : _tab;
    final shown = cards(tab);
    if (_zoomed case final def?) {
      return CardPreview(
        def: def,
        sprites: game.sprites,
        onClose: withTap(() => setState(() => _zoomed = null))!,
      );
    }
    return GestureDetector(
      onTap: withTap(game.closeMenus),
      child: ColoredBox(
        color: AppColors.overlay,
        child: Padding(
          padding: Insets.screen,
          child: Column(
            children: [
              if (deck != null)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (final (i, t) in _DeckTab.values.indexed) ...[
                      if (i > 0) const SizedBox(width: Space.md),
                      PetButton(
                        label: l10n.deckTab(t.label(l10n), cards(t).length),
                        size: PetButtonSize.small,
                        active: t == tab,
                        onPressed: () => setState(() => _tab = t),
                      ),
                    ],
                  ],
                ),
              const SizedBox(height: Space.md),
              Expanded(
                child: shown.isEmpty
                    ? Center(child: Text(l10n.deckEmpty, style: GbText.muted))
                    : ChipPicker(
                        title: deck == null
                            ? l10n.deckHintRun(shown.length)
                            : l10n.deckHintBattle,
                        cards: shown,
                        sprites: game.sprites,
                        grouped: true,
                        onPick: (card) => setState(() => _zoomed = card.def),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
