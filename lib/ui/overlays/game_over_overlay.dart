import 'package:flutter/material.dart';

import '../../domain/chips/chip_library.dart';
import '../../domain/meta/career.dart';
import '../../game/career_progress.dart';
import '../../game/star_cop_game.dart';
import '../../l10n/l10n.dart';
import '../components/components.dart';
import '../theme.dart';

/// End of the run, won, lost or abandoned: the result on a banner, the
/// career's progress, then the report, the final deck and what the run
/// unlocked, each in a PET window.
class GameOverOverlay extends StatelessWidget {
  const GameOverOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final run = game.run;
    final won = game.phase.value == GamePhase.victory;
    final (banner, color) = won
        ? (l10n.gameOverWon, AppColors.success)
        : game.abandoned
        ? (l10n.gameOverAbandoned, AppColors.warning)
        : (l10n.gameOverFailed, AppColors.danger);
    final gain = game.careerGain;
    return Scanlines(
      color: AppColors.backgroundDeep,
      child: Column(
        children: [
          const SizedBox(height: Space.xl),
          ScreenBanner(banner, color: color, textColor: AppColors.textOnAccent),
          if (gain != null) _CareerStrip(gain: gain),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Space.xl,
                vertical: Space.md,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 5, child: _Report(game: game)),
                  const SizedBox(width: Space.xl),
                  Expanded(
                    flex: 4,
                    child: PetWindow(
                      title: l10n.gameOverFinalDeck(run.deck.length),
                      expand: true,
                      child: SingleChildScrollView(
                        child: Wrap(
                          spacing: Space.sm,
                          runSpacing: Space.sm,
                          children: [
                            for (final card in run.deck)
                              SpriteTile(
                                game.sprites.chip(card.def),
                                frame: card.def.upgraded
                                    ? AppColors.highlight
                                    : AppColors.frame,
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (gain != null && gain.unlockedAny) ...[
                    const SizedBox(width: Space.xl),
                    Expanded(
                      flex: 4,
                      child: _Unlocks(game: game, gain: gain),
                    ),
                  ],
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: Space.xl),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PetButton(
                  label: l10n.gameOverNewRun,
                  autofocus: true,
                  onPressed: game.startNewRun,
                ),
                const SizedBox(width: Space.xl),
                PetButton(label: l10n.gameOverMenu, onPressed: game.backToMenu),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The run's numbers, a label and its value per line.
class _Report extends StatelessWidget {
  const _Report({required this.game});

  final StarCopGame game;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final run = game.run;
    final floor = (run.current?.floor ?? -1) + 1;
    final stats = [
      (l10n.gameOverActFloor, '${run.act} · $floor'),
      (l10n.gameOverTime, run.playTime),
      (l10n.gameOverBattlesWon, '${run.battlesWon}'),
      (l10n.gameOverEnemiesDefeated, '${run.enemiesDefeated}'),
      (l10n.gameOverCreditsEarned, '${run.creditsEarned}'),
      (l10n.gameOverRelics, '${run.relics.length}'),
      (l10n.gameOverFavoriteCard, run.favoriteCard ?? '-'),
    ];
    return PetWindow(
      title: l10n.gameOverReport,
      expand: true,
      child: Column(
        children: [
          for (final (label, value) in stats)
            Padding(
              padding: const EdgeInsets.only(bottom: Space.xs),
              child: Row(
                children: [
                  Expanded(child: Text(label, style: GbText.small)),
                  // Long card names give way to the label.
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 80),
                    child: Text(
                      value,
                      textAlign: TextAlign.right,
                      overflow: TextOverflow.ellipsis,
                      style: GbText.highlight,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// What the run unlocked: a new Nível de Ameaça, decks (commendations),
/// and the cards and relics of the ranks reached.
class _Unlocks extends StatelessWidget {
  const _Unlocks({required this.game, required this.gain});

  final StarCopGame game;
  final CareerGain gain;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final newRanks = gain.newRanks;
    final newCommendations = gain.newCommendations;
    Widget line(String text, Color color) => Padding(
      padding: const EdgeInsets.only(bottom: Space.sm),
      child: Text(text, style: GbText.small.copyWith(color: color)),
    );
    return PetWindow(
      title: newRanks.isNotEmpty
          ? l10n.careerNewRank(newRanks.last.name)
          : newCommendations.isNotEmpty
          ? l10n.careerNewCommendation
          : l10n.careerNewThreatTitle,
      expand: true,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (gain.newThreat case final threat?)
              line(l10n.careerThreatUnlocked(threat), AppColors.warning),
            for (final c in newCommendations)
              line(
                l10n.careerDeckUnlocked(
                  c.name,
                  Chips.starterDecks.firstWhere((d) => d.id == c.deckId).name,
                ),
                AppColors.success,
              ),
            if (newRanks.isNotEmpty)
              line(l10n.careerUnlocked, AppColors.highlight),
            Wrap(
              spacing: Space.sm,
              runSpacing: Space.sm,
              children: [
                for (final rank in newRanks) ...[
                  for (final def in rank.cards)
                    SpriteTile(
                      game.sprites.chip(def),
                      frame: AppColors.highlight,
                    ),
                  for (final relic in rank.relics)
                    SpriteTile(
                      game.sprites.relic(relic),
                      frame: AppColors.highlight,
                    ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Under the end-of-run banner: the rank, the run's XP and a bar that
/// fills from where the career was to where it is now.
class _CareerStrip extends StatelessWidget {
  const _CareerStrip({required this.gain});

  final CareerGain gain;

  /// How far [xp] is between its rank and the next one, 0 to 1.
  static double _progress(int xp) {
    final rank = Career.rankOf(xp);
    final next = Career.nextRank(xp);
    if (next == null) return 1;
    return (xp - rank.xp) / (next.xp - rank.xp);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rank = Career.rankOf(gain.after);
    final next = Career.nextRank(gain.after);
    // A rank reached this run fills the bar from its start.
    final from = gain.newRanks.isEmpty ? _progress(gain.before) : 0.0;
    final to = _progress(gain.after);
    final animate = !MediaQuery.disableAnimationsOf(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.xl, Space.md, Space.xl, 0),
      child: Row(
        children: [
          Text(l10n.careerRank(rank.name), style: GbText.small),
          const SizedBox(width: Space.lg),
          Expanded(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: animate ? from : to, end: to),
              duration: Motion.fill,
              curve: Curves.easeOut,
              builder: (context, value, _) => PetProgressBar(
                value: value,
                color: AppColors.xp,
                track: AppColors.backgroundInset,
                border: AppColors.frame,
              ),
            ),
          ),
          const SizedBox(width: Space.lg),
          Text(l10n.careerXpGain(gain.xp.total), style: GbText.highlight),
          const SizedBox(width: Space.lg),
          Text(
            next == null
                ? l10n.careerMaxRank
                : l10n.careerToNext(next.xp - gain.after, next.name),
            style: GbText.muted,
          ),
        ],
      ),
    );
  }
}
