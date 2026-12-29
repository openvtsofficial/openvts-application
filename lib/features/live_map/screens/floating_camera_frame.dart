import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../shared/helpers/widget_localizations.dart';

/// A pass-through layer above the map and its drawer. Only the window takes
/// gestures. Moving or resizing it never reparents the platform video view.
class FloatingCameraFrame extends StatefulWidget {
  const FloatingCameraFrame({
    super.key,
    required this.full,
    this.pictureInPicture = false,
    required this.replay,
    this.slot = 0,
    this.slots = 1,
    required this.child,
  });
  final bool full, replay;
  final bool pictureInPicture;
  final int slot, slots;
  final Widget child;

  static const compactWidth = 218.0;
  static const compactExtraHeight = 14.0;

  @override
  State<FloatingCameraFrame> createState() => _FloatingCameraFrameState();
}

class _FloatingCameraFrameState extends State<FloatingCameraFrame> {
  Offset? _origin;
  double? _width;
  Offset _grab = Offset.zero;
  double _resizeStart = 0;

  @override
  Widget build(BuildContext context) {
    final full = widget.full;
    return Stack(fit: StackFit.expand, children: [
      if (full && !widget.pictureInPicture)
        const AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.light,
            child: ColoredBox(color: Colors.black)),
      SafeArea(
        key: const ValueKey('camera-safe-area'),
        top: !widget.pictureInPicture,
        bottom: !widget.pictureInPicture,
        left: !widget.pictureInPicture,
        right: !widget.pictureInPicture,
        minimum: full ? EdgeInsets.zero : const EdgeInsets.all(6),
        child: LayoutBuilder(builder: (context, constraints) {
          final area = constraints.biggest;
          final chrome = widget.replay ? 128.0 : 88.0;
          final minimum = widget.replay ? 248.0 : 164.0;
          final maxWidth = math.min(
              area.width, math.max(minimum, (area.height - chrome) * 16 / 9));
          final minWidth = math.min(maxWidth, minimum);
          // Stack two views on phones, tile across wider displays. Only
          // untouched windows reflow when the viewport or channel count changes.
          const gap = 8.0;
          final columns = math.max(
              1,
              math.min(
                  widget.slots > 2 ||
                          area.width > area.height ||
                          area.width >= 600
                      ? widget.slots
                      : 1,
                  (area.width / (minimum + gap)).floor()));
          final rows = (widget.slots / columns).ceil();
          final cellWidth = area.width / columns - gap;
          final cellHeight = area.height / rows - gap;
          final autoWidth = math.min(math.min(352.0, area.width * .69),
              math.min(cellWidth, (cellHeight - chrome) * 16 / 9));
          final width = full
              ? area.width
              : (_width ?? autoWidth).clamp(minWidth, maxWidth);
          final extra = width < FloatingCameraFrame.compactWidth
              ? FloatingCameraFrame.compactExtraHeight
              : 0.0;
          final height = full
              ? area.height
              : math.min(area.height, chrome + extra + width * 9 / 16);
          final size = Size(width, height);
          Offset fit(Offset pos, Size box) => Offset(
                pos.dx.clamp(0.0, math.max(0.0, area.width - box.width)),
                pos.dy.clamp(0.0, math.max(0.0, area.height - box.height)),
              );
          final column = widget.slot % columns;
          final row = widget.slot ~/ columns;
          // When all windows cannot fit, stagger the headers so that each
          // channel can still be brought to the front with one tap.
          final step = rows == 1
              ? 0.0
              : math.min(height + gap,
                  math.max(0.0, area.height - height - gap) / (rows - 1));
          final start = Offset(4 + column * (width + gap), 4 + row * step);
          final origin = fit(_origin ?? start, size);
          return Stack(children: [
            Positioned.fromRect(
              rect: origin & size,
              child: GestureDetector(
                key: const ValueKey('camera-window'),
                dragStartBehavior: DragStartBehavior.down,
                behavior: HitTestBehavior.opaque,
                onPanStart: full
                    ? null
                    : (d) {
                        _grab = d.globalPosition - origin;
                        _width = width;
                      },
                onPanUpdate: full
                    ? null
                    : (d) => setState(
                        () => _origin = fit(d.globalPosition - _grab, size)),
                child: Material(
                  elevation: full ? 0 : 10,
                  color: Colors.black,
                  clipBehavior: Clip.antiAlias,
                  borderRadius: BorderRadius.circular(full ? 0 : 15),
                  child: Stack(fit: StackFit.expand, children: [
                    widget.child,
                    if (!full)
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: GestureDetector(
                          key: const ValueKey('camera-resize'),
                          behavior: HitTestBehavior.opaque,
                          dragStartBehavior: DragStartBehavior.down,
                          onPanStart: (d) {
                            _grab = d.globalPosition;
                            _origin = origin;
                            _resizeStart = width;
                          },
                          onPanUpdate: (d) {
                            final delta = d.globalPosition - _grab;
                            final scale = delta.dx.abs() >= delta.dy.abs()
                                ? delta.dx
                                : delta.dy * 16 / 9;
                            setState(() => _width = (_resizeStart + scale)
                                .clamp(minWidth, maxWidth));
                          },
                          child: SizedBox.square(
                              dimension: 40,
                              child: RotatedBox(
                                  quarterTurns: 1,
                                  child: Icon(
                                    Icons.open_in_full_rounded,
                                    size: 17,
                                    color: Colors.white70,
                                    semanticLabel:
                                        context.widgetL10n.cameraResize,
                                  ))),
                        ),
                      ),
                  ]),
                ),
              ),
            ),
          ]);
        }),
      ),
    ]);
  }
}
