import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

import 'theme/metrics.dart';

/// Tube curvature; must match kWarp in shaders/crt.frag.
const _warp = Offset(1 / 64, 1 / 40);

/// Where on the child a point of the filtered screen shows: the same warp
/// as the shader, so taps land on what the player sees under the curve.
Offset crtWarp(Offset position, Size size) {
  final x = position.dx / size.width * 2 - 1;
  final y = position.dy / size.height * 2 - 1;
  final wx = x * (1 + y * y * _warp.dx);
  final wy = y * (1 + x * x * _warp.dy);
  return Offset((wx + 1) / 2 * size.width, (wy + 1) / 2 * size.height);
}

/// Draws everything under it through the CRT shader (shaders/crt.frag):
/// curved tube, scanlines on the rows of the virtual screen, phosphor mask,
/// bloom and vignette. Each frame the child is rendered to an image that the
/// shader samples, which works on every renderer (web and Skia too, unlike
/// `ImageFilter.shader`, which needs Impeller).
///
/// [enabled] off, or the shader not loaded, the child paints as usual. The
/// child keeps its state either way.
class CrtFilter extends StatelessWidget {
  const CrtFilter({super.key, required this.enabled, required this.child});

  final bool enabled;
  final Widget child;

  /// One for the whole app, made by [load].
  static ui.FragmentShader? _shader;

  /// Loads the shader; until then (or if it fails) there is no filter.
  static Future<void> load() async {
    try {
      final program = await ui.FragmentProgram.fromAsset('shaders/crt.frag');
      _shader = program.fragmentShader();
    } catch (e) {
      debugPrint('CRT shader not loaded: $e');
    }
  }

  @override
  Widget build(BuildContext context) => _CrtSampler(
    shader: enabled ? _shader : null,
    devicePixelRatio: MediaQuery.devicePixelRatioOf(context),
    child: child,
  );
}

class _CrtSampler extends SingleChildRenderObjectWidget {
  const _CrtSampler({
    required this.shader,
    required this.devicePixelRatio,
    required super.child,
  });

  final ui.FragmentShader? shader;
  final double devicePixelRatio;

  @override
  _RenderCrt createRenderObject(BuildContext context) =>
      _RenderCrt(shader, devicePixelRatio);

  @override
  void updateRenderObject(BuildContext context, _RenderCrt renderObject) {
    renderObject
      ..shader = shader
      ..devicePixelRatio = devicePixelRatio;
  }
}

class _RenderCrt extends RenderProxyBox {
  _RenderCrt(this._shader, this._devicePixelRatio);

  ui.FragmentShader? _shader;
  set shader(ui.FragmentShader? value) {
    if (value == _shader) return;
    _shader = value;
    markNeedsPaint();
  }

  double _devicePixelRatio;
  set devicePixelRatio(double value) {
    if (value == _devicePixelRatio) return;
    _devicePixelRatio = value;
    markNeedsPaint();
  }

  // Always a boundary with its own layer, on or off, so turning the filter
  // on and off never changes the render tree.
  @override
  bool get isRepaintBoundary => true;

  @override
  OffsetLayer updateCompositedLayer({required covariant _CrtLayer? oldLayer}) =>
      (oldLayer ?? _CrtLayer())
        ..shader = _shader
        ..size = size
        ..devicePixelRatio = _devicePixelRatio;

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    final child = this.child;
    if (child == null) return false;
    if (_shader == null) return child.hitTest(result, position: position);
    // Hit the child where the warped screen shows it. The shift is kept
    // with the hit, so the pointer's local positions match too.
    final warped = crtWarp(position, size);
    final shift = warped - position;
    return result.addWithRawTransform(
      transform: Matrix4.translationValues(shift.dx, shift.dy, 0),
      position: position,
      hitTest: (result, position) => child.hitTest(result, position: position),
    );
  }
}

/// With a shader, composites its children into an image and draws that
/// through the shader instead of adding them to the scene.
class _CrtLayer extends OffsetLayer {
  ui.FragmentShader? _shader;
  set shader(ui.FragmentShader? value) {
    if (value == _shader) return;
    _shader = value;
    // Never retained while filtering: redrawn every frame.
    engineLayer = null;
    markNeedsAddToScene();
  }

  Size _size = Size.zero;
  set size(Size value) {
    if (value == _size) return;
    _size = value;
    markNeedsAddToScene();
  }

  double _devicePixelRatio = 1;
  set devicePixelRatio(double value) {
    if (value == _devicePixelRatio) return;
    _devicePixelRatio = value;
    markNeedsAddToScene();
  }

  @override
  void addToScene(ui.SceneBuilder builder) {
    final shader = _shader;
    if (shader == null) {
      _releaseFrame();
      super.addToScene(builder);
      return;
    }
    if (_size.isEmpty) return;
    final image = _renderChildren();
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    _paintFiltered(canvas, shader, image);
    final picture = recorder.endRecording();
    builder.addPicture(offset, picture);
    // The engine reads the picture after this (on the web, while
    // rasterizing), so the frame's picture and image live until the next.
    _releaseFrame();
    _picture = picture;
    _image = image;
  }

  ui.Picture? _picture;
  ui.Image? _image;

  void _releaseFrame() {
    _picture?.dispose();
    _image?.dispose();
    _picture = null;
    _image = null;
  }

  @override
  void dispose() {
    _releaseFrame();
    super.dispose();
  }

  ui.Image _renderChildren() {
    final ratio = _devicePixelRatio;
    final scene = ui.SceneBuilder()
      ..pushTransform(Matrix4.diagonal3Values(ratio, ratio, 1).storage);
    addChildrenToScene(scene);
    scene.pop();
    final built = scene.build();
    final image = built.toImageSync(
      (_size.width * ratio).ceil(),
      (_size.height * ratio).ceil(),
    );
    built.dispose();
    return image;
  }

  void _paintFiltered(Canvas canvas, ui.FragmentShader shader, ui.Image image) {
    // The virtual screen as the game lays it out: scaled to fit, centered.
    final pixel = math.min(
      _size.width / virtualScreen.width,
      _size.height / virtualScreen.height,
    );
    shader
      ..setFloat(0, _size.width)
      ..setFloat(1, _size.height)
      ..setFloat(2, (_size.width - virtualScreen.width * pixel) / 2)
      ..setFloat(3, (_size.height - virtualScreen.height * pixel) / 2)
      ..setFloat(4, pixel)
      ..setFloat(5, _devicePixelRatio)
      ..setImageSampler(0, image);
    canvas.drawRect(Offset.zero & _size, Paint()..shader = shader);
  }
}
