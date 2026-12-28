part of '../live_map_screen.dart';

/// Both drawers resize from the header only. Body swipes stay in the active
/// list or tab, even when it reaches the end of its scroll range.
class _MapDrawerSheet extends StatefulWidget {
  const _MapDrawerSheet({
    this.surfaceKey,
    required this.minimum,
    required this.initial,
    required this.maximum,
    required this.header,
    required this.body,
  });

  final GlobalKey? surfaceKey;
  final double minimum;
  final double initial;
  final double maximum;
  final Widget header;
  final Widget body;

  @override
  State<_MapDrawerSheet> createState() => _MapDrawerSheetState();
}

class _MapDrawerSheetState extends State<_MapDrawerSheet>
    with SingleTickerProviderStateMixin {
  late final _extent = AnimationController(
    vsync: this,
    value: widget.initial,
    duration: const Duration(milliseconds: 160),
  );
  bool _manuallySized = false;
  double? _beforeExpand;

  // Temporary keyboard and rotation limits should not overwrite a chosen height.
  double _bounded(double value) =>
      value.clamp(widget.minimum, widget.maximum).toDouble();
  double get _height => _bounded(_extent.value);
  bool get _expanded => _height >= widget.maximum - .001;

  @override
  void didUpdateWidget(covariant _MapDrawerSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_manuallySized && widget.initial != oldWidget.initial) {
      _extent.value = widget.initial;
    }
  }

  @override
  void dispose() {
    _extent.dispose();
    super.dispose();
  }

  void _toggleHeight() {
    _manuallySized = true;
    final expand = !_expanded;
    if (expand) _beforeExpand = _height;
    final compact =
        widget.initial < widget.maximum ? widget.initial : widget.minimum;
    unawaited(_extent.animateTo(
      expand ? widget.maximum : _bounded(_beforeExpand ?? compact),
      curve: Curves.easeOutCubic,
    ));
  }

  void _resize(DragUpdateDetails details, double availableHeight) {
    if (availableHeight <= 0) return;
    _manuallySized = true;
    _beforeExpand = null;
    // Apply only the finger movement. There is no fling or snap on release.
    _extent.value = _bounded(_height - details.delta.dy / availableHeight);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final resizable = widget.minimum < widget.maximum;
    return LayoutBuilder(builder: (context, constraints) {
      final availableHeight = constraints.maxHeight;
      return AnimatedBuilder(
        animation: _extent,
        builder: (context, child) => SizedBox(
          height: _height * availableHeight,
          child: child,
        ),
        child: SizeChangedLayoutNotifier(
          key: widget.surfaceKey,
          child: Material(
            elevation: 4,
            shadowColor: scheme.shadow.withValues(alpha: .15),
            color: scheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  dragStartBehavior: DragStartBehavior.down,
                  onVerticalDragStart: resizable ? (_) => _extent.stop() : null,
                  onVerticalDragUpdate: resizable
                      ? (details) => _resize(details, availableHeight)
                      : null,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
                    child: Row(
                      children: [
                        if (resizable)
                          ListenableBuilder(
                            listenable: _extent,
                            builder: (context, child) {
                              final labels = MaterialLocalizations.of(context);
                              return Semantics(
                                button: true,
                                expanded: _expanded,
                                label: _expanded
                                    ? labels.expandedIconTapHint
                                    : labels.collapsedIconTapHint,
                                child: GestureDetector(
                                  key: const ValueKey('map-drag-handle'),
                                  behavior: HitTestBehavior.opaque,
                                  onTap: _toggleHeight,
                                  child: child,
                                ),
                              );
                            },
                            child: const _MapDragHandle(),
                          )
                        else
                          const SizedBox(width: 12),
                        Expanded(child: widget.header),
                      ],
                    ),
                  ),
                ),
                Expanded(child: widget.body),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class _MapDragHandle extends StatelessWidget {
  const _MapDragHandle();

  @override
  Widget build(BuildContext context) {
    final dot = BoxDecoration(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
      shape: BoxShape.circle,
    );
    return SizedBox.square(
      dimension: 48,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 3,
        children: [
          for (var row = 0; row < 2; row++)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 3,
              children: [
                for (var column = 0; column < 3; column++)
                  DecoratedBox(
                    decoration: dot,
                    child: const SizedBox.square(dimension: 3.5),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _PersistentMapBottomDrawer extends StatefulWidget {
  const _PersistentMapBottomDrawer({
    required this.surfaceKey,
    required this.isOpen,
    required this.vehicles,
    required this.onClose,
    required this.onVehicleSelected,
  });

  final GlobalKey surfaceKey;
  final bool isOpen;
  final List<VehicleSummary> vehicles;
  final VoidCallback onClose;
  final ValueChanged<VehicleSummary> onVehicleSelected;

  @override
  State<_PersistentMapBottomDrawer> createState() =>
      _PersistentMapBottomDrawerState();
}

class _PersistentMapBottomDrawerState
    extends State<_PersistentMapBottomDrawer> {
  late bool _keepDrawerMounted;
  List<VehicleSummary> _drawerVehicles = const [];

  @override
  void initState() {
    super.initState();
    _keepDrawerMounted = widget.isOpen;
    _drawerVehicles = widget.vehicles;
  }

  @override
  void didUpdateWidget(covariant _PersistentMapBottomDrawer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isOpen) {
      _keepDrawerMounted = true;
      _drawerVehicles = widget.vehicles;
    }
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !widget.isOpen,
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        offset: widget.isOpen ? Offset.zero : const Offset(0, 1.08),
        onEnd: () {
          if (!widget.isOpen && _keepDrawerMounted && mounted) {
            setState(() {
              _keepDrawerMounted = false;
              _drawerVehicles = const [];
            });
          }
        },
        child: !_keepDrawerMounted
            ? const SizedBox.shrink()
            : SafeArea(
                top: false,
                child: LayoutBuilder(builder: (context, constraints) {
                  // The scaffold already consumed the IME inset. Keep the search
                  // field and a usable first result together above the keyboard.
                  final height = math.max(1.0, constraints.maxHeight);
                  final smallList =
                      _drawerVehicles.isNotEmpty && _drawerVehicles.length <= 3;
                  final largeText =
                      MediaQuery.textScalerOf(context).scale(14) > 19;
                  final rowHeight = largeText ? 126.0 : 53.0;
                  final toolbar = largeText ? 68.0 : 52.0;
                  final minimumPixels =
                      toolbar + rowHeight + (smallList ? 0 : 48);
                  // Leave room above a raised list for the selected marker.
                  // A temporary keyboard can still use the full search area.
                  final maximum = MediaQuery.viewInsetsOf(context).bottom > 0
                      ? .96
                      : math.max(
                          math.min(.96, minimumPixels / height),
                          math.min(
                              _mapDrawerMaxChildSize,
                              1 -
                                  (MediaQuery.paddingOf(context).top + 144) /
                                      height));
                  final minimum = math.min(
                      maximum,
                      math.max(smallList ? 0.0 : _mapDrawerMinChildSize,
                          minimumPixels / height));
                  final preferred = smallList
                      ? (toolbar + _drawerVehicles.length * rowHeight + 8) /
                          height
                      : _mapDrawerInitialChildSize;
                  final initial = preferred.clamp(minimum, maximum).toDouble();
                  return Align(
                    alignment: Alignment.bottomCenter,
                    child: _MapBottomDrawer(
                      isOpen: widget.isOpen,
                      vehicles: _drawerVehicles,
                      onClose: widget.onClose,
                      onVehicleSelected: widget.onVehicleSelected,
                      surfaceKey: widget.surfaceKey,
                      minimum: minimum,
                      initial: initial,
                      maximum: maximum,
                    ),
                  );
                }),
              ),
      ),
    );
  }
}

/// Playback markers and the toolbar share this geometry so moving a numbered
/// head away from a button never changes its recorded GPS anchor.
class _MapToolLayout {
  _MapToolLayout(this.availableHeight,
      {required bool replay,
      required bool history,
      bool follow = false,
      this.floating = false})
      : topRow = history || (replay && availableHeight < 340),
        bottom = replay ? 168 : 12,
        hasFollow = follow;

  static const double button = 48;
  static const double gap = 2;
  final double availableHeight, bottom;
  final bool topRow, hasFollow, floating;
  EdgeInsets get insets => topRow
      ? const EdgeInsets.only(top: 16, right: 76)
      : EdgeInsets.only(top: 72, right: 16, bottom: bottom);
  Alignment get alignment =>
      topRow ? Alignment.topRight : Alignment.centerRight;
  bool get inline => topRow || availableHeight - insets.vertical < button * 2;
  bool get stacked =>
      !inline &&
      availableHeight - insets.vertical >= math.max(200, splitStackHeight);

  // Four tools in two pairs plus any standalone live-map buttons.
  double get splitStackHeight =>
      button * 4 +
      gap +
      (hasFollow ? button + gap : 0) +
      (floating ? button + gap : 0);

  // The follow control is absent during Replay and History.
  Rect playbackBounds(Rect safeArea) {
    assert(!hasFollow);
    const total = button * 4 + gap;
    final size = stacked
        ? const Size(button, total)
        : inline
            ? const Size(total, button)
            : const Size(button * 2 + gap, button * 2);
    return alignment.inscribe(size, insets.deflateRect(safeArea));
  }
}

class _MapSideActionButtons extends StatelessWidget {
  const _MapSideActionButtons({
    required this.onZoomIn,
    required this.onZoomOut,
    required this.onLayerTap,
    required this.onSettingsTap,
    required this.replayActive,
    required this.historyActive,
    required this.following,
    this.onRecenterTap,
    this.onFloat,
    this.split = false,
  });

  final VoidCallback? onZoomIn;
  final VoidCallback? onZoomOut;
  final VoidCallback onLayerTap;
  final VoidCallback onSettingsTap;
  final bool replayActive;
  final bool historyActive;
  final bool following;
  final VoidCallback? onRecenterTap;
  final VoidCallback? onFloat;
  final bool split;

  @override
  Widget build(BuildContext context) {
    final drawer =
        context.dependOnInheritedWidgetOfExactType<_VehicleDrawerLayout>()!;
    return LayoutBuilder(builder: (context, box) {
      final layout = _MapToolLayout(box.maxHeight,
          history: historyActive,
          replay: replayActive,
          floating: onFloat != null,
          follow: onRecenterTap != null);
      // Allow 8dp at each end of the stack. Keep the controls available on
      // short landscape screens until the user enlarges the details drawer.
      if (drawer.enlarged && box.maxHeight < layout.splitStackHeight + 16) {
        return const SizedBox.shrink();
      }
      final stacked =
          split ? box.maxHeight >= layout.splitStackHeight : layout.stacked;
      final tools = [
        if (onFloat != null)
          _MapControlSurface(
            child: SizedBox.square(
              dimension: _MapToolLayout.button,
              child: IconButton(
                key: const ValueKey('map-picture-in-picture'),
                tooltip: context.widgetL10n.mapFloat,
                icon:
                    const Icon(Icons.picture_in_picture_alt_rounded, size: 19),
                onPressed: onFloat,
              ),
            ),
          ),
        if (onRecenterTap != null)
          _MapControlSurface(
            emphasized: following,
            child: SizedBox.square(
              dimension: _MapToolLayout.button,
              child: IconButton(
                key: const ValueKey('vehicle-recenter'),
                tooltip: context.mobileText('Recenter'),
                onPressed: onRecenterTap,
                color: following
                    ? Theme.of(context).colorScheme.onPrimary
                    : Theme.of(context).colorScheme.onSurface,
                icon: const Icon(Icons.my_location_rounded, size: 19),
              ),
            ),
          ),
        _MapControlPair(
          horizontal: !split && layout.inline,
          first: IconButton(
            tooltip: context.mobileText('Zoom in'),
            icon: const Icon(Icons.add_rounded, size: 19),
            onPressed: onZoomIn,
          ),
          second: IconButton(
            tooltip: context.mobileText('Zoom out'),
            icon: const Icon(Icons.remove_rounded, size: 19),
            onPressed: onZoomOut,
          ),
        ),
        _MapControlPair(
          horizontal: !split && layout.inline,
          first: IconButton(
            tooltip: context.mobileText('Map type'),
            icon: const Icon(Icons.layers_rounded, size: 18),
            onPressed: onLayerTap,
          ),
          second: IconButton(
            tooltip: context.mobileText('Map details'),
            icon: const Icon(Icons.settings_rounded, size: 18),
            onPressed: onSettingsTap,
          ),
        ),
      ];
      return Padding(
        padding: split ? const EdgeInsets.only(right: 12) : layout.insets,
        child: Align(
          alignment: split ? Alignment.centerRight : layout.alignment,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Flex(
              direction: stacked ? Axis.vertical : Axis.horizontal,
              mainAxisSize: MainAxisSize.min,
              spacing: _MapToolLayout.gap,
              children: tools,
            ),
          ),
        ),
      );
    });
  }
}

class _MapControlPair extends StatelessWidget {
  const _MapControlPair({
    required this.horizontal,
    required this.first,
    required this.second,
  });

  final bool horizontal;
  final Widget first;
  final Widget second;

  @override
  Widget build(BuildContext context) {
    return Flex(
      direction: horizontal ? Axis.horizontal : Axis.vertical,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final button in [first, second])
          _MapControlSurface(
            child: SizedBox.square(
                dimension: _MapToolLayout.button, child: button),
          ),
      ],
    );
  }
}

class _MapActionDrawer extends StatelessWidget {
  const _MapActionDrawer({
    required this.child,
    required this.backgroundColor,
    required this.handleColor,
    required this.maxHeightFactor,
  });

  final Widget child;
  final Color backgroundColor;
  final Color handleColor;
  final double maxHeightFactor;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: mediaQuery.viewInsets.bottom),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: mediaQuery.size.height * maxHeightFactor,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 8),
                Align(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: handleColor,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                Flexible(child: SingleChildScrollView(child: child)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MapLayerDrawer extends StatefulWidget {
  const _MapLayerDrawer({
    required this.initialLayerId,
    required this.onLayerSelected,
  });

  final String initialLayerId;
  final ValueChanged<_MapLayerOption> onLayerSelected;

  @override
  State<_MapLayerDrawer> createState() => _MapLayerDrawerState();
}

class _MapLayerDrawerState extends State<_MapLayerDrawer> {
  late String _selectedLayerId;

  @override
  void initState() {
    super.initState();
    _selectedLayerId = widget.initialLayerId;
  }

  void _selectLayer(_MapLayerOption layer) {
    setState(() {
      _selectedLayerId = layer.id;
    });
    widget.onLayerSelected(layer);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final primaryOptions = _primaryMapLayerOptions;
    final detailOptions = _detailMapLayerOptions;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                  child: Text(
                context.mobileText('Map type'),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: scheme.onSurface,
                ),
              )),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                visualDensity: VisualDensity.compact,
                splashRadius: 18,
                icon: const Icon(Icons.close_rounded),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              for (var index = 0; index < primaryOptions.length; index++) ...[
                Expanded(
                  child: _MapLayerCard(
                    option: primaryOptions[index],
                    isSelected: _selectedLayerId == primaryOptions[index].id,
                    onTap: () => _selectLayer(primaryOptions[index]),
                    large: true,
                  ),
                ),
                if (index != primaryOptions.length - 1)
                  const SizedBox(width: 14),
              ],
            ],
          ),
          const SizedBox(height: 14),
          Divider(color: scheme.outlineVariant, height: 1),
          const SizedBox(height: 16),
          Text(
            context.mobileText('Map details'),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: scheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: detailOptions.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 12,
              mainAxisSpacing: 14,
              childAspectRatio: 0.78,
            ),
            itemBuilder: (context, index) {
              final option = detailOptions[index];
              return _MapLayerCard(
                option: option,
                isSelected: _selectedLayerId == option.id,
                onTap: () => _selectLayer(option),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _MapLayerCard extends StatelessWidget {
  const _MapLayerCard({
    required this.option,
    required this.isSelected,
    required this.onTap,
    this.large = false,
  });

  final _MapLayerOption option;
  final bool isSelected;
  final VoidCallback onTap;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final labelColor = scheme.onSurface;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Tooltip(
        message: option.name,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? scheme.primary : scheme.outlineVariant,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: large ? 58 : 52,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _MapLayerPreview(option: option),
                      if (isSelected)
                        Positioned(
                          top: 6,
                          right: 6,
                          child: Container(
                            width: 18,
                            height: 18,
                            decoration: BoxDecoration(
                              color: scheme.primary,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.check_rounded,
                              size: 13,
                              color: scheme.onPrimary,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              option.shortLabel,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: large ? 12 : 10,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                color: labelColor,
                height: 1.15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapLayerPreview extends StatelessWidget {
  const _MapLayerPreview({required this.option});
  final _MapLayerOption option;
  @override
  Widget build(BuildContext context) {
    switch (option.previewStyle) {
      case _LayerPreviewStyle.road:
        return Stack(fit: StackFit.expand, children: [
          const DecoratedBox(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Color(0xFFD6F1E4), Color(0xFFB8E3E8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight))),
          Positioned(
              left: -8,
              bottom: -6,
              child: Transform.rotate(
                  angle: -0.28,
                  child: Container(
                      width: 70,
                      height: 30,
                      decoration: BoxDecoration(
                          color: const Color(0xFFF7EFE0),
                          borderRadius: BorderRadius.circular(18))))),
          Positioned(
              right: -6,
              top: -4,
              child: Transform.rotate(
                  angle: 0.8,
                  child: Container(
                      width: 56,
                      height: 18,
                      decoration: BoxDecoration(
                          color: const Color(0xFF7EC6DF),
                          borderRadius: BorderRadius.circular(14))))),
          Positioned(
              left: 18,
              top: 10,
              child: Transform.rotate(
                  angle: -0.75,
                  child: Container(
                      width: 60,
                      height: 7,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10)))))
        ]);
      case _LayerPreviewStyle.satellite:
        return Stack(fit: StackFit.expand, children: [
          const DecoratedBox(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Color(0xFF6A7266), Color(0xFF444A42)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight))),
          Positioned(
              left: -8,
              top: 22,
              child: Transform.rotate(
                  angle: 0.64,
                  child: Container(
                      width: 92,
                      height: 12,
                      decoration: BoxDecoration(
                          color: const Color(0xFFD3D1CB),
                          borderRadius: BorderRadius.circular(8))))),
          Positioned(
              left: -6,
              top: 24,
              child: Transform.rotate(
                  angle: 0.64,
                  child: Container(
                      width: 92,
                      height: 4,
                      decoration: BoxDecoration(
                          color: const Color(0xFF7D8378),
                          borderRadius: BorderRadius.circular(8)))))
        ]);
      case _LayerPreviewStyle.terrain:
        return Stack(fit: StackFit.expand, children: [
          const DecoratedBox(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Color(0xFFD6E0D0), Color(0xFFA9BC9D)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight))),
          Positioned(
              right: -8,
              top: -6,
              child: Transform.rotate(
                  angle: 0.42,
                  child: Container(
                      width: 50,
                      height: 82,
                      decoration: BoxDecoration(
                          color: const Color(0xFFF4F0E6),
                          borderRadius: BorderRadius.circular(24))))),
          Positioned(
              right: 10,
              top: 4,
              child: Transform.rotate(
                  angle: 0.38,
                  child: Container(
                      width: 7,
                      height: 70,
                      decoration: BoxDecoration(
                          color: const Color(0xFF7BB9A8),
                          borderRadius: BorderRadius.circular(10)))))
        ]);
      case _LayerPreviewStyle.hybrid:
        return Stack(fit: StackFit.expand, children: [
          const DecoratedBox(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Color(0xFF49514A), Color(0xFF313731)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight))),
          Positioned(
              left: -8,
              top: 22,
              child: Transform.rotate(
                  angle: 0.58,
                  child: Container(
                      width: 96,
                      height: 11,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8))))),
          Positioned(
              left: -6,
              top: 24,
              child: Transform.rotate(
                  angle: 0.58,
                  child: Container(
                      width: 96,
                      height: 4,
                      decoration: BoxDecoration(
                          color: const Color(0xFF879180),
                          borderRadius: BorderRadius.circular(8)))))
        ]);
      case _LayerPreviewStyle.osm:
        return Stack(fit: StackFit.expand, children: [
          const DecoratedBox(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Color(0xFFE8F5EC), Color(0xFFD6E7F3)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight))),
          Positioned(
              left: -4,
              bottom: 10,
              child: Transform.rotate(
                  angle: 0.1,
                  child: Container(
                      width: 86,
                      height: 10,
                      decoration: BoxDecoration(
                          color: const Color(0xFFF8F1E3),
                          borderRadius: BorderRadius.circular(12))))),
          Positioned(
              left: 8,
              top: -10,
              child: Transform.rotate(
                  angle: 0.8,
                  child: Container(
                      width: 54,
                      height: 10,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10)))))
        ]);
      case _LayerPreviewStyle.dark:
        return Stack(fit: StackFit.expand, children: [
          const DecoratedBox(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Color(0xFF22272E), Color(0xFF111419)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight))),
          Positioned(
              left: 6,
              top: 10,
              child: Container(
                  width: 56,
                  height: 5,
                  decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(8)))),
          Positioned(
              right: 6,
              bottom: 12,
              child: Container(
                  width: 44,
                  height: 5,
                  decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(8))))
        ]);
      case _LayerPreviewStyle.light:
        return Stack(fit: StackFit.expand, children: [
          const DecoratedBox(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Color(0xFFF8F8F8), Color(0xFFE8ECEF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight))),
          Positioned(
              left: -2,
              bottom: 12,
              child: Container(
                  width: 88,
                  height: 7,
                  decoration: BoxDecoration(
                      color: const Color(0xFFC7CDD3),
                      borderRadius: BorderRadius.circular(10)))),
          Positioned(
              left: 12,
              top: -8,
              child: Transform.rotate(
                  angle: 0.84,
                  child: Container(
                      width: 54,
                      height: 6,
                      decoration: BoxDecoration(
                          color: const Color(0xFFD4D8DE),
                          borderRadius: BorderRadius.circular(8)))))
        ]);
      case _LayerPreviewStyle.voyager:
        return Stack(fit: StackFit.expand, children: [
          const DecoratedBox(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Color(0xFFE5F6F1), Color(0xFFF4F3E6)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight))),
          Positioned(
              left: 10,
              top: 10,
              child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                      border:
                          Border.all(color: const Color(0xFF87C8B4), width: 7),
                      shape: BoxShape.circle))),
          Positioned(
              left: -10,
              top: 22,
              child: Container(
                  width: 60,
                  height: 8,
                  decoration: BoxDecoration(
                      color: const Color(0xFFB7D9E7),
                      borderRadius: BorderRadius.circular(10))))
        ]);
      case _LayerPreviewStyle.esriSatellite:
        return Stack(fit: StackFit.expand, children: [
          const DecoratedBox(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Color(0xFF4E5C58), Color(0xFF29322F)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight))),
          Positioned(
              right: -12,
              top: 8,
              child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                      color: const Color(0xFF6F8D86).withValues(alpha: 0.7),
                      shape: BoxShape.circle))),
          Positioned(
              left: 8,
              bottom: 8,
              child: Container(
                  width: 36,
                  height: 8,
                  decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(10))))
        ]);
      case _LayerPreviewStyle.toner:
        return Stack(fit: StackFit.expand, children: [
          const DecoratedBox(
              decoration: BoxDecoration(color: Color(0xFFF4F4F4))),
          Positioned(
              left: -10,
              top: 20,
              child: Transform.rotate(
                  angle: 0.55,
                  child: Container(
                      width: 100,
                      height: 10,
                      decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10))))),
          Positioned(
              left: 18,
              bottom: 14,
              child: Container(
                  width: 38,
                  height: 5,
                  decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.65),
                      borderRadius: BorderRadius.circular(8))))
        ]);
      case _LayerPreviewStyle.watercolor:
        return Stack(fit: StackFit.expand, children: [
          const DecoratedBox(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Color(0xFFF8E2D0), Color(0xFFD6ECF2)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight))),
          Positioned(
              left: -8,
              top: 4,
              child: Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                      color: const Color(0xFFE3C8A5).withValues(alpha: 0.7),
                      shape: BoxShape.circle))),
          Positioned(
              right: -6,
              bottom: -6,
              child: Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                      color: const Color(0xFF8EC3D9).withValues(alpha: 0.72),
                      shape: BoxShape.circle)))
        ]);
    }
  }
}

class _MapSettingsDrawer extends ConsumerStatefulWidget {
  const _MapSettingsDrawer({
    required this.initialSettings,
    required this.config,
    required this.onChanged,
  });

  final _MapVisualSettings initialSettings;
  final LiveMapRoleConfig config;
  final ValueChanged<_MapVisualSettings> onChanged;

  @override
  ConsumerState<_MapSettingsDrawer> createState() => _MapSettingsDrawerState();
}

class _MapSettingsDrawerState extends ConsumerState<_MapSettingsDrawer> {
  late _MapVisualSettings _settings;

  @override
  void initState() {
    super.initState();
    _settings = widget.initialSettings;
  }

  void _update(_MapVisualSettings next) {
    setState(() {
      _settings = next;
    });
    widget.onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final items = <_SettingTileData>[
      _SettingTileData(
        icon: Icons.label_outline_rounded,
        title: context.mobileText('Vehicle Label'),
        subtitle: context.mobileText(
          'Show vehicle name next to the icon on the map',
        ),
        value: _settings.vehicleLabel,
        onChanged: (value) => _update(_settings.copyWith(vehicleLabel: value)),
      ),
      _SettingTileData(
        icon: Icons.layers_outlined,
        title: context.mobileText('Cluster'),
        subtitle: context.mobileText(
          'Group nearby vehicles. Dense views are grouped automatically to keep the map responsive.',
        ),
        value: _settings.cluster,
        onChanged: (value) => _update(_settings.copyWith(cluster: value)),
      ),
      _SettingTileData(
        icon: Icons.waves_rounded,
        title: context.mobileText('Ripple'),
        subtitle: context.mobileText(
          'Show animated pulse around running vehicles',
        ),
        value: _settings.ripple,
        onChanged: (value) => _update(_settings.copyWith(ripple: value)),
      ),
      if (widget.config.supportsGeofence)
        _SettingTileData(
          icon: Icons.hexagon_outlined,
          title: context.mobileText('Geofence'),
          subtitle: context.mobileText(
            'Display geofence boundaries on the map',
          ),
          value: _settings.geofence,
          onChanged: (value) => _update(_settings.copyWith(geofence: value)),
        ),
      if (widget.config.supportsPoi)
        _SettingTileData(
          icon: Icons.place_outlined,
          title: 'POI',
          subtitle: context.mobileText('Show points of interest markers'),
          value: _settings.poi,
          onChanged: (value) => _update(_settings.copyWith(poi: value)),
        ),
      if (widget.config.supportsRoute)
        _SettingTileData(
          icon: Icons.route_outlined,
          title: context.mobileText('Route'),
          subtitle: context.mobileText('Display saved routes on the map'),
          value: _settings.route,
          onChanged: (value) => _update(_settings.copyWith(route: value)),
        ),
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 6),
      itemBuilder: (context, index) {
        final item = items[index];
        final AsyncValue<dynamic>? overlay = switch (item.icon) {
          Icons.hexagon_outlined when _settings.geofence =>
            ref.watch(liveMapGeofencesProvider),
          Icons.place_outlined when _settings.poi =>
            ref.watch(liveMapPoisProvider),
          Icons.route_outlined when _settings.route =>
            ref.watch(liveMapRoutesProvider),
          _ => null,
        };
        return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _MapSettingTile(data: item),
              if (overlay?.hasError == true)
                TextButton.icon(
                    icon: const Icon(Icons.refresh),
                    label: Text(context.mobileText('Retry')),
                    onPressed: () {
                      if (item.icon == Icons.hexagon_outlined) {
                        ref.invalidate(liveMapGeofencesProvider);
                      }
                      if (item.icon == Icons.place_outlined) {
                        ref.invalidate(liveMapPoisProvider);
                      }
                      if (item.icon == Icons.route_outlined) {
                        ref.invalidate(liveMapRoutesProvider);
                      }
                    }),
            ]);
      },
    );
  }
}

class _MapSettingTile extends StatelessWidget {
  const _MapSettingTile({required this.data});

  final _SettingTileData data;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            shape: BoxShape.circle,
          ),
          child: Icon(data.icon, size: 18, color: scheme.onSurface),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.title,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: scheme.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                data.subtitle,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: scheme.onSurfaceVariant,
                  height: 1.25,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Transform.scale(
          scale: 0.86,
          child: Switch(
            value: data.value,
            onChanged: data.onChanged,
            activeThumbColor: scheme.surface,
            activeTrackColor: scheme.onSurface,
            inactiveThumbColor: scheme.outlineVariant.withValues(alpha: 0.5),
            inactiveTrackColor: scheme.outlineVariant,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
      ],
    );
  }
}

class _SettingTileData {
  const _SettingTileData({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
}

class _MapBottomDrawer extends ConsumerStatefulWidget {
  const _MapBottomDrawer({
    required this.isOpen,
    required this.vehicles,
    required this.onVehicleSelected,
    required this.onClose,
    required this.surfaceKey,
    required this.minimum,
    required this.initial,
    required this.maximum,
  });

  final bool isOpen;
  final List<VehicleSummary> vehicles;
  final ValueChanged<VehicleSummary> onVehicleSelected;
  final VoidCallback onClose;
  final GlobalKey surfaceKey;
  final double minimum;
  final double initial;
  final double maximum;

  @override
  ConsumerState<_MapBottomDrawer> createState() => _MapBottomDrawerState();
}

class _MapBottomDrawerState extends ConsumerState<_MapBottomDrawer> {
  final _search = TextEditingController();
  final _focus = FocusNode();
  final _rowsController = ScrollController(keepScrollOffset: false);

  @override
  void dispose() {
    _rowsController.dispose();
    _focus.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final directory =
        ref.watch(liveMapControllerProvider.select((s) => s.fleet != null));
    return _MapDrawerSheet(
      surfaceKey: widget.surfaceKey,
      minimum: widget.minimum,
      initial: widget.initial,
      maximum: widget.maximum,
      header: Row(children: [
        Expanded(child: _searchBox(context, directory)),
        _MapDrawerCloseButton(onPressed: widget.onClose),
      ]),
      body: directory
          ? _FleetVehiclesTab(
              isOpen: widget.isOpen,
              onVehicleSelected: widget.onVehicleSelected,
              searchController: _search,
              scrollController: _rowsController)
          : ValueListenableBuilder(
              valueListenable: _search,
              builder: (context, _, __) => _VehiclesTab(
                  vehicles: widget.vehicles,
                  onVehicleSelected: widget.onVehicleSelected,
                  searchController: _search,
                  scrollController: _rowsController)),
    );
  }

  Widget _searchBox(BuildContext context, bool directory) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final style = theme.textTheme.bodySmall
        ?.copyWith(fontSize: 13, height: 1.25, color: scheme.onSurface);
    // The field retains a full touch target around a smaller visual surface.
    return Stack(alignment: Alignment.center, children: [
      Positioned.fill(
          child: Center(
        child: ListenableBuilder(
            listenable: _focus,
            builder: (context, _) => Container(
                  key: const ValueKey('map-search-surface'),
                  height: math.max(34.0,
                      MediaQuery.textScalerOf(context).scale(13) * 1.25 + 12),
                  decoration: BoxDecoration(
                      color: scheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(999),
                      border: _focus.hasFocus
                          ? Border.all(color: scheme.outline)
                          : null),
                )),
      )),
      TextField(
        key: const ValueKey('fleet-directory-search'),
        controller: _search,
        focusNode: _focus,
        maxLength: directory ? 120 : null,
        textInputAction: TextInputAction.search,
        textAlignVertical: TextAlignVertical.center,
        onTapOutside: (_) => _focus.unfocus(),
        style: style,
        decoration: InputDecoration(
          hintText: context.mobileText('Search vehicle'),
          hintStyle: style?.copyWith(color: scheme.onSurfaceVariant),
          hintMaxLines: 1,
          filled: false,
          counterText: '',
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 6),
          isDense: true,
          prefixIcon: const Icon(Icons.search_rounded, size: 18),
          prefixIconConstraints:
              const BoxConstraints.tightFor(width: 36, height: 48),
          suffixIcon: ValueListenableBuilder(
              valueListenable: _search,
              builder: (context, value, _) => value.text.isEmpty
                  ? const SizedBox.shrink()
                  : IconButton(
                      tooltip: context.widgetL10n.clearSearch,
                      onPressed: _search.clear,
                      icon: const Icon(Icons.cancel_rounded, size: 17))),
        ),
      ),
    ]);
  }
}
