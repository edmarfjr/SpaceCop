import 'package:flutter/material.dart';

import '../../domain/chips/battle_chip.dart';
import '../../game/sprites.dart';
import '../../l10n/l10n.dart';
import '../components/components.dart';
import '../theme.dart';
import 'chip_card_view.dart';

/// Lets the player pick one chip of the deck (remove, duplicate...).
/// Shared by the shop and the events. "Cancelar" (or Esc) calls [onCancel].
///
/// Scrolls its own cards, so a [ScreenPanel] gives it the room left.
class ChipPicker extends StatelessWidget with ScrollableContent {
  const ChipPicker({
    super.key,
    required this.title,
    required this.cards,
    required this.sprites,
    this.onPick,
    this.onCancel,
    this.grouped = false,
    this.selected = const {},
  });

  final String title;
  final List<ChipCard> cards;
  final GameSprites sprites;

  /// Null shows the deck read-only.
  final ValueChanged<ChipCard>? onPick;
  final VoidCallback? onCancel;

  /// Groups equal chips into one bigger card with a count ("x4"). Picking
  /// a group picks its first copy.
  final bool grouped;

  /// Cards drawn as picked (ungrouped view only).
  final Set<ChipCard> selected;

  @override
  Widget build(BuildContext context) {
    final pick = onPick;
    final cancel = onCancel;
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(title, style: GbText.body),
        const SizedBox(height: Space.md),
        Flexible(
          child: SingleChildScrollView(
            child: Wrap(
              spacing: Space.sm,
              runSpacing: Space.sm,
              alignment: WrapAlignment.center,
              children: grouped
                  ? [
                      for (final (i, MapEntry(key: def, value: count))
                          in _counts.entries.indexed)
                        _grouped(def, count, autofocus: i == 0),
                    ]
                  : [
                      for (final (i, card) in cards.indexed)
                        SelectionFrame(
                          selected: selected.contains(card),
                          child: ChipCardView(
                            def: card.def,
                            sprites: sprites,
                            width: 40,
                            autofocus: i == 0,
                            onTap: pick == null ? null : () => pick(card),
                          ),
                        ),
                    ],
            ),
          ),
        ),
        if (cancel != null) ...[
          const SizedBox(height: Space.md),
          PetButton(label: context.l10n.cardViewCancel, onPressed: cancel),
        ],
      ],
    );
    if (cancel == null) return content;
    return Actions(
      actions: {
        DismissIntent: CallbackAction<DismissIntent>(
          onInvoke: (_) {
            cancel();
            return null;
          },
        ),
      },
      child: content,
    );
  }

  /// Copies of each chip, in deck order.
  Map<ChipDef, int> get _counts {
    final counts = <ChipDef, int>{};
    for (final card in cards) {
      counts.update(card.def, (n) => n + 1, ifAbsent: () => 1);
    }
    return counts;
  }

  Widget _grouped(ChipDef def, int count, {bool autofocus = false}) {
    final pick = onPick;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ChipCardView(
          def: def,
          sprites: sprites,
          width: 64,
          autofocus: autofocus,
          onTap: pick == null
              ? null
              : () => pick(cards.firstWhere((c) => c.def == def)),
        ),
        Text(
          'x$count',
          style: GbText.body.copyWith(
            color: AppColors.highlight,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
