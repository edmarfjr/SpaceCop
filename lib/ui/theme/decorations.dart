import 'package:flutter/painting.dart';

import 'metrics.dart';
import 'palette.dart';

/// The PET shape: a rectangle with the top-right and bottom-left corners
/// cut by [bevel], framed by [side].
BeveledRectangleBorder petShape({
  BorderSide side = BorderSide.none,
  double bevel = Bevel.window,
}) => BeveledRectangleBorder(
  side: side,
  borderRadius: BorderRadius.only(
    topRight: Radius.circular(bevel),
    bottomLeft: Radius.circular(bevel),
  ),
);

/// PET window, the sci-fi box of the whole interface: [AppColors.surface]
/// inside, an [AppColors.frame] frame and two cut corners.
const petWindow = ShapeDecoration(
  color: AppColors.surface,
  shape: BeveledRectangleBorder(
    side: BorderSide(color: AppColors.frame),
    borderRadius: BorderRadius.only(
      topRight: Radius.circular(Bevel.window),
      bottomLeft: Radius.circular(Bevel.window),
    ),
  ),
);

/// [petWindow] framed in [color] instead: [AppColors.highlight] on a
/// selected item, [AppColors.danger] when hurt.
ShapeDecoration petWindowFramed(Color color, {double width = Stroke.thin}) =>
    ShapeDecoration(
      color: AppColors.surface,
      shape: petShape(
        side: BorderSide(color: color, width: width),
      ),
    );

/// [petWindow] framed as selected.
final petWindowSelected = petWindowFramed(
  AppColors.highlight,
  width: Stroke.focus,
);

/// The plain boxes that hold art or long text (an event's picture and
/// text, the Compêndio's detail, the spoils): black with a thin gray line.
const insetBox = BoxDecoration(
  color: AppColors.backgroundInset,
  border: Border.fromBorderSide(
    BorderSide(color: AppColors.frameMuted, width: Stroke.hairline),
  ),
);

/// A frame of [color] drawn over a widget (see `SelectionFrame`).
BoxDecoration outline(Color color, {double width = Stroke.focus}) =>
    BoxDecoration(
      border: Border.all(color: color, width: width),
    );
