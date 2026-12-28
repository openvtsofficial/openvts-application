part of '../live_map_screen.dart';

Future<T?> _historyDialog<T>(BuildContext context, Widget child) {
  final scope = _mapOverlayBinding(context);
  if (scope == null) return Future.value();
  return showDialog<T>(
      context: context,
      builder: (_) => _ScopedMapOverlay(
          owner: scope.$1, container: scope.$2, child: child));
}

class _HistoryActions extends ConsumerStatefulWidget {
  const _HistoryActions(this.timeline, this.request);
  final MapHistoryTimeline timeline;
  final SuperadminVehicleHistoryRequest request;
  @override
  ConsumerState<_HistoryActions> createState() => _HistoryActionsState();
}

class _HistoryActionsState extends ConsumerState<_HistoryActions> {
  bool _busy = false;
  bool get _canSave =>
      ref.read(authControllerProvider).user?.role == UserRole.user &&
      ref.read(currentLiveMapConfigProvider).supportsRoute &&
      widget.timeline.history.validPathPoints.length >= 2;
  bool get _canExportJobs {
    final auth = ref.read(authControllerProvider);
    final user = auth.user;
    if (user == null ||
        !auth.isRealSession ||
        widget.timeline.history.analytics.source['qualification'] == null ||
        !RegExp(r'^\d{8,20}$').hasMatch(widget.request.imei)) {
      return false;
    }
    return user.role == UserRole.team ||
        user.role == UserRole.superadmin ||
        user.role == UserRole.admin ||
        user.access.canReport(user.role, 'r08');
  }

  Future<void> _choose(String action) async {
    if (_busy) return;
    final req = widget.request;
    final timeline = widget.timeline;
    setState(() => _busy = true);
    try {
      if (action == 'jobs' && _canExportJobs) {
        await _historyDialog<void>(context, _HistoryExportJobs(req));
      } else if (action == 'filters') {
        final settings =
            await _historyDialog<(int, int?)>(context, _HistoryOptions(req));
        if (!mounted ||
            settings == null ||
            !identical(timeline, widget.timeline)) {
          return;
        }
        await ref
            .read(liveMapVehicleHistoryControllerProvider.notifier)
            .loadHistory(SuperadminVehicleHistoryRequest(
                vehicle: req.vehicle,
                from: req.from,
                to: req.to,
                stopMinutes: settings.$1,
                overspeedKph: settings.$2));
      } else if (action == 'route' && _canSave) {
        final input = await _historyDialog<(String, String)>(
            context,
            _HistoryRouteForm(
                '${req.vehicleLabel} · ${ref.read(appDateFormatterProvider).formatDate(req.from)}'));
        if (!mounted ||
            input == null ||
            !_canSave ||
            !identical(timeline, widget.timeline)) {
          return;
        }
        final geometry = [
          for (final p in timeline.history.validPathPoints)
            if ((p.latitude != 0 || p.longitude != 0) &&
                LiveMapSceneStore.validPosition(p.latitude!, p.longitude!))
              UserGeoPoint(lat: p.latitude!, lon: p.longitude!)
        ];
        await ref.read(userLandmarkServiceProvider).createRoute(
            CreateUserRouteRequest(
                name: input.$1,
                description: input.$2.isEmpty ? null : input.$2,
                toleranceMeters: 20,
                geodata:
                    UserLineGeoData(coordinates: geometry, toleranceM: 20)));
        if (!mounted) return;
        ref.invalidate(liveMapRoutesProvider);
        ref.invalidate(userRoutesControllerProvider);
        ToastHelper.showSuccess(context.widgetL10n.fleetHistoryRouteSaved,
            context: context);
      } else if (const ['csv', 'json', 'kml'].contains(action)) {
        final bytes = await compute(_encodeHistory, (timeline, req, action));
        if (!mounted || !identical(timeline, widget.timeline)) return;
        final date = DateFormat('yyyy-MM-dd').format(req.from);
        final imei = req.imei.replaceAll(RegExp('[^a-zA-Z0-9_-]'), '');
        await FilePicker.platform.saveFile(
            fileName: 'history-$imei-$date.$action',
            bytes: bytes,
            type: FileType.custom,
            allowedExtensions: [action]);
      }
    } catch (_) {
      if (mounted) {
        ToastHelper.showError(
            action == 'route'
                ? context.widgetL10n.fleetHistorySaveFailed
                : context.widgetL10n.fleetHistoryExportFailed,
            context: context);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_busy) {
      return const SizedBox.square(
          dimension: 48,
          child: Center(
              child: SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2))));
    }
    return PopupMenuButton<String>(
        tooltip: context.widgetL10n.fleetHistoryOptions,
        icon: const Icon(Icons.more_vert_rounded, size: 20),
        onSelected: _choose,
        itemBuilder: (context) => [
              PopupMenuItem(
                  value: 'filters',
                  child: Text(context.widgetL10n.fleetHistoryFilters)),
              if (_canSave)
                PopupMenuItem(
                    value: 'route',
                    child: Text(context.widgetL10n.fleetHistorySaveRoute)),
              for (final ext in ['csv', 'json', 'kml'])
                PopupMenuItem(
                    value: ext,
                    child: Text(
                        '${context.mobileText("Export")} ${ext.toUpperCase()}')),
              if (_canExportJobs)
                PopupMenuItem(
                    value: 'jobs',
                    child: Text(context.widgetL10n.fleetHistoryExports)),
            ]);
  }
}

Uint8List _encodeHistory(
        (MapHistoryTimeline, SuperadminVehicleHistoryRequest, String) input) =>
    mapHistoryExport(input.$1, input.$2, input.$3);

class _HistoryOptions extends StatefulWidget {
  const _HistoryOptions(this.request);
  final SuperadminVehicleHistoryRequest request;
  @override
  State<_HistoryOptions> createState() => _HistoryOptionsState();
}

class _HistoryOptionsState extends State<_HistoryOptions> {
  final _form = GlobalKey<FormState>();
  late int? _minutes = widget.request.stopMinutes;
  late int? _speed = widget.request.overspeedKph ?? 60;
  late bool _enabled = widget.request.overspeedKph != null;
  @override
  Widget build(BuildContext context) {
    Widget number(String title, int? value, int min, int max,
            ValueChanged<int?> change) =>
        TextFormField(
            initialValue: value?.toString(),
            keyboardType: TextInputType.number,
            decoration:
                InputDecoration(labelText: title, hintText: '$min – $max'),
            onChanged: (v) => change(int.tryParse(v)),
            validator: (v) {
              final n = int.tryParse(v ?? '');
              return n == null || n < min || n > max ? '$min – $max' : null;
            });
    return AlertDialog(
        title: Text(context.widgetL10n.fleetHistoryOptions),
        scrollable: true,
        content: Form(
            key: _form,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              number(context.widgetL10n.fleetHistoryMinimum, _minutes,
                  historyStopMinutes, 120, (n) => _minutes = n),
              SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(context.mobileText('Overspeed')),
                  value: _enabled,
                  onChanged: (v) => setState(() => _enabled = v)),
              if (_enabled)
                number(context.widgetL10n.jobSpeed, _speed, 10, 250,
                    (n) => _speed = n)
            ])),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(MaterialLocalizations.of(context).cancelButtonLabel)),
          FilledButton(
              onPressed: () {
                if (_form.currentState!.validate()) {
                  Navigator.pop(context, (_minutes!, _enabled ? _speed : null));
                }
              },
              child: Text(context.mobileText('Apply'))),
        ]);
  }
}

class _HistoryRouteForm extends StatefulWidget {
  const _HistoryRouteForm(this.name);
  final String name;
  @override
  State<_HistoryRouteForm> createState() => _HistoryRouteFormState();
}

class _HistoryRouteFormState extends State<_HistoryRouteForm> {
  late String _name = widget.name;
  String _description = '';
  @override
  Widget build(BuildContext context) => AlertDialog(
          scrollable: true,
          title: Text(context.widgetL10n.fleetHistorySaveRoute),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextFormField(
                initialValue: _name,
                decoration: InputDecoration(
                    labelText: context.mobileText('Route name')),
                onChanged: (value) => setState(() => _name = value.trim())),
            TextFormField(
                decoration: InputDecoration(
                    labelText: context.mobileText('Description')),
                onChanged: (value) => _description = value.trim()),
          ]),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child:
                    Text(MaterialLocalizations.of(context).cancelButtonLabel)),
            FilledButton(
                onPressed: _name.length < 2
                    ? null
                    : () => Navigator.pop(context, (_name, _description)),
                child: Text(context.mobileText('Save')))
          ]);
}
