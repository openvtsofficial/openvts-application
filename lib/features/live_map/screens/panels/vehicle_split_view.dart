part of '../live_map_screen.dart';

typedef _VehiclePanel = ({
  Widget title,
  Widget? camera,
  Widget Function(Widget? camera) body,
});

/// Notify the map controls only when the drawer crosses its default size.
class _VehicleDrawerLayout extends InheritedWidget {
  const _VehicleDrawerLayout({required this.enlarged, required super.child});

  final bool enlarged;

  @override
  bool updateShouldNotify(_VehicleDrawerLayout oldWidget) =>
      enlarged != oldWidget.enlarged;
}

/// Keep the map mounted in the same slot for the lifetime of the screen.
/// flutter_map preserves its camera center and zoom when its bounds change.
class _VehicleSplitView extends StatefulWidget {
  const _VehicleSplitView({
    required this.map,
    required this.cameraOpen,
    required this.floating,
    required this.panel,
    required this.onClose,
    required this.resetExtent,
  });

  final Widget map;
  final bool cameraOpen;
  final bool floating;
  final _VehiclePanel? panel;
  final VoidCallback onClose;
  final bool resetExtent;

  @override
  State<_VehicleSplitView> createState() => _VehicleSplitViewState();
}

class _VehicleSplitViewState extends State<_VehicleSplitView>
    with SingleTickerProviderStateMixin {
  static const _initial = .25;
  late final _extent = AnimationController(
    vsync: this,
    value: widget.panel == null ? 0 : _initial,
    duration: const Duration(milliseconds: 240),
  );
  _VehiclePanel? _closing;
  double? _restore;

  @override
  void didUpdateWidget(covariant _VehicleSplitView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.resetExtent && !oldWidget.resetExtent) {
      // History and replay fit their paths using the very next layout.
      _closing = null;
      _extent.value = 0;
    } else if (oldWidget.panel == null && widget.panel != null) {
      _restore = null;
      _closing = null;
      _animateTo(_initial);
    } else if (oldWidget.panel != null && widget.panel == null) {
      _closing = oldWidget.panel;
      _animateTo(0).whenComplete(() {
        if (mounted && widget.panel == null) setState(() => _closing = null);
      });
    }
  }

  TickerFuture _animateTo(double target) => _extent.animateTo(
        target,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
      );

  @override
  void dispose() {
    _extent.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final panel = widget.panel ?? _closing;
    final padding = MediaQuery.paddingOf(context);
    return PopScope(
      canPop: widget.panel == null,
      onPopInvokedWithResult: (popped, _) {
        if (!popped && !widget.cameraOpen && widget.panel != null) {
          widget.onClose();
        }
      },
      child: LayoutBuilder(builder: (context, box) {
        final height = math.max(1.0, box.maxHeight);
        // Leave the grip and the selected marker visible at both ends.
        // Store fractions so rotation and the keyboard don't reset a drag.
        final maximum = math.max(_initial, 1 - (128 + padding.top) / height);
        final keyboard = View.of(context).viewInsets.bottom > 0;
        final minimum = keyboard
            ? math.min(maximum, 280.0 / height)
            : math.min(_initial, (56 + padding.bottom) / height);
        return AnimatedBuilder(
          animation: _extent,
          child: widget.map,
          builder: (context, map) {
            double currentFraction() => _extent.value.clamp(
                keyboard && widget.panel != null ? minimum : 0.0, maximum);
            final fraction = currentFraction();
            final expanded = fraction >= maximum - .001;

            void toggle() {
              if (!expanded) _restore = math.max(fraction, minimum);
              _animateTo(expanded
                  ? (_restore ?? _initial).clamp(minimum, maximum)
                  : maximum);
            }

            void resize(DragUpdateDetails details) {
              _restore = null;
              // Several drag events may arrive before Flutter lays out a frame.
              _extent.value = (currentFraction() - details.delta.dy / height)
                  .clamp(minimum, maximum);
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ClipRect(
                    key: const ValueKey('vehicle-split-map'),
                    child: _VehicleDrawerLayout(
                      enlarged: fraction > _initial,
                      child: map!,
                    ),
                  ),
                ),
                if (panel != null)
                  SizedBox(
                    key: const ValueKey('vehicle-split-drawer'),
                    height: widget.floating ? 0 : fraction * height,
                    child: IgnorePointer(
                      ignoring: widget.panel == null,
                      child: _panelContent(context, panel,
                          expanded: expanded, toggle: toggle, resize: resize),
                    ),
                  ),
              ],
            );
          },
        );
      }),
    );
  }

  Widget _panelContent(
    BuildContext context,
    _VehiclePanel panel, {
    required bool expanded,
    required VoidCallback toggle,
    required GestureDragUpdateCallback resize,
  }) {
    final scheme = Theme.of(context).colorScheme;
    final labels = MaterialLocalizations.of(context);
    Widget header(Widget? camera) => GestureDetector(
          key: const ValueKey('vehicle-split-handle'),
          behavior: HitTestBehavior.opaque,
          dragStartBehavior: DragStartBehavior.down,
          onVerticalDragStart: (_) => _extent.stop(),
          onVerticalDragUpdate: resize,
          child: Row(children: [
            Semantics(
              button: true,
              expanded: expanded,
              label: expanded
                  ? labels.expandedIconTapHint
                  : labels.collapsedIconTapHint,
              child: GestureDetector(
                key: const ValueKey('map-drag-handle'),
                behavior: HitTestBehavior.opaque,
                onTap: toggle,
                child: const _MapDragHandle(),
              ),
            ),
            Expanded(
                child: GestureDetector(
              onTap: toggle,
              behavior: HitTestBehavior.opaque,
              child: panel.title,
            )),
            if (camera != null) camera,
            _MapDrawerCloseButton(
                onPressed: widget.onClose, icon: Icons.close_rounded),
          ]),
        );
    return Material(
      color: scheme.surface,
      shape: Border(top: BorderSide(color: scheme.outlineVariant)),
      child: SafeArea(
        top: false,
        child: LayoutBuilder(builder: (context, bounds) {
          // When only the handle fits, clip the tabs below it. Keeping the
          // body mounted preserves its scroll position and in-flight requests.
          final minHeight = 112.0 +
              math.max(0.0, MediaQuery.textScalerOf(context).scale(32) - 32);
          final contentHeight = math.max(bounds.maxHeight, minHeight);
          // Short displays can clip the footer below the title and tabs.
          // Keep the camera reachable without requiring a drawer resize.
          final compact = bounds.maxHeight < minHeight + 48;
          return ClipRect(
            child: OverflowBox(
              alignment: Alignment.topCenter,
              minHeight: contentHeight,
              maxHeight: contentHeight,
              child: Column(children: [
                header(compact ? panel.camera : null),
                Expanded(child: panel.body(compact ? null : panel.camera)),
              ]),
            ),
          );
        }),
      ),
    );
  }
}
