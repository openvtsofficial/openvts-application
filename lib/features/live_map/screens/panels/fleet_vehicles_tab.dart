part of '../live_map_screen.dart';

/// Uses the existing drawer, but the search and paging cover the authorized
/// server directory. A single page stays in memory and only built rows request
/// live state and day metrics. Previous/next preserve access to every vehicle.
class _FleetVehiclesTab extends ConsumerStatefulWidget {
  const _FleetVehiclesTab(
      {required this.isOpen,
      required this.onVehicleSelected,
      required this.searchController,
      required this.scrollController});
  final bool isOpen;
  final ValueChanged<VehicleSummary> onVehicleSelected;
  final TextEditingController searchController;
  final ScrollController scrollController;

  @override
  ConsumerState<_FleetVehiclesTab> createState() => _FleetVehiclesTabState();
}

class _FleetVehiclesTabState extends ConsumerState<_FleetVehiclesTab> {
  late final LiveMapController _controller;
  Timer? _searchTimer;
  final Map<Object, String> _builtRows = {};
  bool _reportScheduled = false;

  @override
  void initState() {
    super.initState();
    _controller = ref.read(liveMapControllerProvider.notifier);
    widget.searchController.addListener(_search);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !widget.isOpen) return;
      _controller.setFleetQuery(search: widget.searchController.text);
      _controller.setDirectoryVisible(true);
    });
  }

  @override
  void didUpdateWidget(covariant _FleetVehiclesTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isOpen == widget.isOpen) return;
    // The closing slide retains the rows for 220ms. Don't run a delayed
    // lookup or leave the map filtered by a search that is no longer visible.
    _searchTimer?.cancel();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_controller.mounted) return;
      if (!widget.isOpen) {
        _stopDirectory();
      } else {
        _controller.setFleetQuery(search: widget.searchController.text);
        _controller.setDirectoryVisible(true);
        _controller.setVisibleRowIds(_builtRows.values.toList(growable: false));
      }
    });
  }

  void _stopDirectory() {
    _controller.setDirectoryVisible(false);
    _controller.setFleetQuery(search: '');
  }

  void _search() {
    _searchTimer?.cancel();
    _searchTimer = Timer(const Duration(milliseconds: 300), () {
      if (mounted && widget.isOpen) {
        _controller.setFleetQuery(search: widget.searchController.text);
      }
    });
  }

  void _reportRow(Object owner, String? id) {
    if (id == null) {
      _builtRows.remove(owner);
    } else {
      _builtRows[owner] = id;
    }
    if (_reportScheduled) return;
    _reportScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _reportScheduled = false;
      if (mounted && widget.isOpen) {
        _controller.setVisibleRowIds(_builtRows.values.toList(growable: false));
      }
    });
  }

  @override
  void dispose() {
    _searchTimer?.cancel();
    widget.searchController.removeListener(_search);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_controller.mounted) _stopDirectory();
    });
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fleet = ref.watch(liveMapControllerProvider).fleet!;
    final scheme = Theme.of(context).colorScheme;
    final rows = fleet.directory;
    final paged =
        fleet.page.previousCursor != null || fleet.page.nextCursor != null;
    return Column(children: [
      if (fleet.directoryLoading) const LinearProgressIndicator(minHeight: 2),
      if (fleet.directoryError != null)
        TextButton.icon(
            onPressed: () => _controller.refreshDirectory(),
            icon: const Icon(Icons.refresh),
            label: Text(context.mobileText('Unable to load vehicles. Retry.'))),
      Expanded(
          child: rows.isEmpty
              ? _DrawerScrollFill(
                  scrollController: widget.scrollController,
                  child: _DrawerEmptyState(
                      icon: Icons.search_off_rounded,
                      title: fleet.directoryLoading
                          ? context.mobileText('Loading vehicles…')
                          : context.mobileText('No vehicles found'),
                      message: context
                          .mobileText('Try another name or plate number.')))
              : ListView.separated(
                  key: ValueKey((
                    'fleet-directory',
                    fleet.page.queryRevision,
                    fleet.page.start
                  )),
                  controller: widget.scrollController,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  cacheExtent: 100,
                  itemCount: rows.length,
                  separatorBuilder: (_, __) =>
                      Divider(height: 1, color: scheme.outlineVariant),
                  itemBuilder: (context, index) {
                    final row = rows[index];
                    return _MountedFleetRow(
                        key: ValueKey(row.id),
                        id: row.id,
                        report: _reportRow,
                        child: _VehicleListTile(
                            vehicle: row,
                            onTap: fleet.directoryLoading
                                ? null
                                : () => widget.onVehicleSelected(row)));
                  },
                )),
      if (paged)
        SafeArea(
            top: false,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                      key: const ValueKey('fleet-directory-previous'),
                      tooltip: context.mobileText('Previous'),
                      onPressed: fleet.directoryLoading ||
                              fleet.page.previousCursor == null
                          ? null
                          : () => _controller.loadDirectoryPage(previous: true),
                      icon: const Icon(Icons.chevron_left)),
                  Flexible(
                      child: Text(
                          rows.isEmpty
                              ? '0 / ${fleet.page.total}'
                              : '${fleet.page.start + 1}–${fleet.page.start + rows.length} / ${fleet.page.total}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis)),
                  IconButton(
                      key: const ValueKey('fleet-directory-next'),
                      tooltip: context.mobileText('Next'),
                      onPressed: fleet.directoryLoading ||
                              fleet.page.nextCursor == null
                          ? null
                          : () => _controller.loadDirectoryPage(),
                      icon: const Icon(Icons.chevron_right)),
                ])),
    ]);
  }
}

/// A sliver can recycle a row without rebuilding its parent. Report changes
/// from mounted rows so scrolling never rebuilds the entire drawer per pixel.
class _MountedFleetRow extends StatefulWidget {
  const _MountedFleetRow(
      {required this.id, required this.report, required this.child, super.key});
  final String id;
  final void Function(Object, String?) report;
  final Widget child;
  @override
  State<_MountedFleetRow> createState() => _MountedFleetRowState();
}

class _MountedFleetRowState extends State<_MountedFleetRow> {
  @override
  void initState() {
    super.initState();
    widget.report(this, widget.id);
  }

  @override
  void didUpdateWidget(_MountedFleetRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    widget.report(this, widget.id);
  }

  @override
  void dispose() {
    widget.report(this, null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
