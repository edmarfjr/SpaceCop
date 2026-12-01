import 'package:flutter/material.dart';

import '../../game/star_cop_game.dart';
import '../../l10n/l10n.dart';
import '../components/components.dart';
import '../theme.dart';
import 'reward_screens.dart' show UpgradePicker;

/// Campfire: rest, or upgrade one card instead.
class RestOverlay extends StatefulWidget {
  const RestOverlay({super.key, required this.game});

  final StarCopGame game;

  @override
  State<RestOverlay> createState() => _RestOverlayState();
}

class _RestOverlayState extends State<RestOverlay> {
  bool _upgrading = false;

  StarCopGame get game => widget.game;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final run = game.run;
    final upgradeable = run.upgradeable;
    if (_upgrading) {
      return UpgradePicker(
        game: game,
        cards: upgradeable,
        onPick: game.upgradeHere,
        onCancel: () => setState(() => _upgrading = false),
      );
    }
    // Nothing to do here: let the player move on.
    final stuck = !run.canRest && upgradeable.isEmpty;
    return ScreenPanel(
      title: l10n.restTitle,
      children: [
        Text('HP ${run.hp}/${run.maxHp}'),
        const SizedBox(height: Space.lg),
        PetMenu(
          children: [
            PetButton(
              label: run.canRest ? l10n.restRest : l10n.restRestBlocked,
              autofocus: !stuck,
              onPressed: run.canRest ? game.restHere : null,
            ),
            PetButton(
              label: l10n.restUpgrade,
              onPressed: upgradeable.isEmpty
                  ? null
                  : () => setState(() => _upgrading = true),
            ),
            if (stuck)
              PetButton(
                label: l10n.restMoveOn,
                autofocus: true,
                onPressed: game.finishNode,
              ),
          ],
        ),
      ],
    );
  }
}
