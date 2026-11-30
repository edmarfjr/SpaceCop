import 'package:flutter/material.dart';

import '../../domain/chips/battle_chip.dart';
import '../../game/audio.dart';
import '../../game/settings.dart';
import '../../game/star_cop_game.dart';
import '../../l10n/l10n.dart';
import '../feedback.dart';
import '../theme.dart';
import '../widgets/card_showcase.dart';
import '../widgets/chip_picker.dart';

/// Pause icon in battle: a button to resume (a stray tap doesn't) and one
/// to the settings.
class PauseOverlay extends StatelessWidget {
  const PauseOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ColoredBox(
      color: Pico.black.withValues(alpha: 0.7),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.pauseTitle, style: GbText.title),
            Text(
              l10n.pauseTime(game.run.playTime),
              style: GbText.small.copyWith(color: Pico.yellow),
            ),
            const SizedBox(height: 8),
            for (final (i, (label, action)) in [
              (l10n.commonContinue, game.closeMenus),
              (l10n.pauseViewDeck, game.showDeck),
              (l10n.commonManual, game.openManualOverRun),
              (l10n.commonSettings, game.openSettings),
              // Saved: "Continuar" on the title screen picks it up.
              (l10n.commonMainMenu, game.saveAndQuit),
            ].indexed) ...[
              FilledButton(
                autofocus: i == 0,
                onPressed: withTap(action),
                child: Text(label),
              ),
              const SizedBox(height: 4),
            ],
            const SizedBox(height: 4),
            FilledButton(
              onPressed: withTap(
                () => showDialog<void>(
                  context: context,
                  barrierColor: Pico.black.withValues(alpha: 0.6),
                  builder: (_) => _AbandonDialog(game: game),
                ),
              ),
              child: Text(
                l10n.pauseAbandon,
                style: GbText.body.copyWith(color: Pico.coral),
              ),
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
    return VirtualScreen(
      size: wideScreen,
      child: Center(
        child: Container(
          width: 180,
          decoration: petWindowFramed(Pico.coral),
          clipBehavior: Clip.hardEdge,
          child: Material(
            type: MaterialType.transparency,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  color: Pico.coral,
                  padding: const EdgeInsets.fromLTRB(4, 2, 4, 1),
                  child: Text(
                    l10n.abandonTitle,
                    style: GbText.body.copyWith(color: Pico.midnight),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(4),
                  child: Text(l10n.abandonBody, style: GbText.small),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 0, 4, 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        autofocus: true,
                        onPressed: withTap(() => Navigator.of(context).pop()),
                        child: Text(l10n.commonBack),
                      ),
                      const SizedBox(width: 6),
                      TextButton(
                        onPressed: withTap(() {
                          Navigator.of(context).pop();
                          game.abandonRun();
                        }),
                        child: Text(
                          l10n.abandonConfirm,
                          style: GbText.body.copyWith(color: Pico.coral),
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

  void _setMusic(double volume) =>
      setState(() => _audio.setMusicVolume(volume));

  void _setSfx(double volume) {
    setState(() => _audio.setSfxVolume(volume));
    _audio.play(Sfx.tap);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scanlines(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Screen heading: the PET title bar, in capitals.
            Container(
              alignment: Alignment.center,
              color: petTitleBar,
              padding: const EdgeInsets.fromLTRB(8, 2, 8, 1),
              child: Text(
                l10n.settingsTitle.toUpperCase(),
                style: GbText.title,
              ),
            ),
            const SizedBox(height: 8),
            // The two windows side by side, same height, in the middle.
            Expanded(
              child: Center(
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: _SettingsWindow(
                          title: l10n.settingsSound,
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
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                _RowLabel(l10n.settingsAudio),
                                _ChoiceButton(
                                  text: l10n.settingsOn,
                                  selected: !_audio.muted,
                                  onPressed: () {
                                    if (_audio.muted)
                                      setState(_audio.toggleMute);
                                  },
                                ),
                                const SizedBox(width: 3),
                                _ChoiceButton(
                                  text: l10n.settingsOff,
                                  selected: _audio.muted,
                                  onPressed: () {
                                    if (!_audio.muted)
                                      setState(_audio.toggleMute);
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      SizedBox(
                        width: _languageWidth,
                        child: _SettingsWindow(
                          title: l10n.settingsLanguage,
                          children: [
                            for (final (i, language)
                                in GameLanguage.values.indexed) ...[
                              if (i > 0) const SizedBox(height: 3),
                              _ChoiceButton(
                                text: language.label,
                                selected: language == _settings.language.value,
                                onPressed: () => setState(
                                  () => _settings.setLanguage(language),
                                ),
                              ),
                            ],
                            /* const SizedBox(height: 5),
                            Text(
                              l10n.settingsLanguageHint,
                              style: GbText.small.copyWith(
                                color: Pico.lightGray,
                              ),
                            ),
                            */
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(
                onPressed: withTap(widget.game.closeSettings),
                child: Text(l10n.commonBack),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A PET window with a "> TITLE" bar over [children].
class _SettingsWindow extends StatelessWidget {
  const _SettingsWindow({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Container(
    decoration: petWindow,
    clipBehavior: Clip.hardEdge,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          color: petTitleBar,
          padding: const EdgeInsets.fromLTRB(4, 1, 4, 0),
          child: Text('> $title', style: GbText.small, maxLines: 1),
        ),
        Padding(
          padding: const EdgeInsets.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ],
    ),
  );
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
    final fill = muted ? Pico.darkGray : Pico.blue;
    return Row(
      children: [
        _RowLabel(label),
        _StepButton(
          text: '-',
          autofocus: autofocus,
          onPressed: level > 0 ? () => onChange(volume - step) : null,
        ),
        const SizedBox(width: 3),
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
                  color: i < level ? fill : Pico.darkBlue,
                  border: Border.all(color: petTitleBar, width: 0.5),
                ),
              ),
            ),
          ),
        const SizedBox(width: 3),
        _StepButton(
          text: '+',
          onPressed: level < _cells ? () => onChange(volume + step) : null,
        ),
        Expanded(
          child: Text(
            context.l10n.settingsVolume(level * 10),
            style: GbText.body.copyWith(
              color: muted ? Pico.darkGray : Pico.white,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}

/// A small PET button for "-" and "+".
class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.text,
    required this.onPressed,
    this.autofocus = false,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool autofocus;

  @override
  Widget build(BuildContext context) => FilledButton(
    autofocus: autofocus,
    style: const ButtonStyle(
      padding: WidgetStatePropertyAll(EdgeInsets.fromLTRB(4, 1, 4, 0)),
    ),
    onPressed: withTap(onPressed),
    child: Text(text),
  );
}

/// One option of a choice (sound on or muted, the language): a PET button
/// framed in [Pico.yellow], its text yellow too, while it is the current
/// one; the others gray.
class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({
    required this.text,
    required this.selected,
    required this.onPressed,
  });

  final String text;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => FilledButton(
    style: ButtonStyle(
      side: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.focused)
            ? const BorderSide(color: Pico.white, width: focusBorder)
            : selected
            ? const BorderSide(color: Pico.yellow)
            : const BorderSide(color: Pico.lavender, width: 0.5),
      ),
      foregroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.focused)
            ? Pico.midnight
            : selected
            ? Pico.yellow
            : Pico.lightGray,
      ),
    ),
    onPressed: withTap(onPressed),
    child: Text(text),
  );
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
        color: Pico.darkBlue.withValues(alpha: 0.95),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Column(
            children: [
              if (deck != null)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (final t in _DeckTab.values)
                      GestureDetector(
                        onTap: withTap(() => setState(() => _tab = t)),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          padding: buttonPadding,
                          decoration: BoxDecoration(
                            color: t == tab ? Pico.blue : Pico.midnight,
                            border: Border.all(color: petTitleBar),
                          ),
                          child: Text(
                            l10n.deckTab(t.label(l10n), cards(t).length),
                            style: GbText.body.copyWith(
                              color: t == tab ? Pico.midnight : Pico.white,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              const SizedBox(height: 4),
              Expanded(
                child: shown.isEmpty
                    ? Center(
                        child: Text(
                          l10n.deckEmpty,
                          style: GbText.small.copyWith(color: Pico.lightGray),
                        ),
                      )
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
