import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart'
    show compute, defaultTargetPlatform, kIsWeb;
import 'package:flutter/gestures.dart' show DragStartBehavior;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart'
    show
        Clipboard,
        ClipboardData,
        MethodChannel,
        PlatformException,
        MissingPluginException;
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:latlong2/latlong.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/access/workspace_scope_provider.dart';
import '../../../core/api/api_client.dart' show ApiReadCancellation;
import '../../../core/api/api_exception.dart';
import '../../../core/api/transient_failure.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/providers/network_status.dart';
import '../../../core/router/route_paths.dart';
import '../../../core/socket/socket_service.dart';
import '../../../core/utils/date_time_formatter.dart';
import '../../../core/utils/unit_formatter.dart';
import '../../../shared/helpers/mobile_text.dart';
import '../../../shared/helpers/toast_helper.dart';
import '../../../shared/helpers/widget_localizations.dart';
import '../../../shared/models/user_role.dart';
import '../../../shared/models/vehicle_summary.dart';
import '../../../shared/utils/live_map_command_types.dart';
import '../../../shared/utils/live_vehicle_icon.dart';
import '../../../shared/utils/live_vehicle_presentation.dart';
import '../../../shared/widgets/open_vts_button.dart';
import '../../../shared/widgets/open_vts_tile_layer.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../notifications/models/app_notification.dart';
import '../../superadmin/models/superadmin_map_overlay_model.dart';
import '../../superadmin/models/superadmin_vehicle_history_model.dart';
import '../../superadmin/models/superadmin_vehicle_model.dart';
import '../../superadmin/services/superadmin_vehicle_service.dart';
import '../../user/controllers/user_providers.dart'
    show userLandmarkServiceProvider, userRoutesControllerProvider;
import '../../user/models/user_landmark_model.dart'
    show UserGeoPoint, UserLineGeoData, CreateUserRouteRequest;
import '../../user/services/report_share_web.dart'
    if (dart.library.io) '../../user/services/report_share_native.dart';
import '../controllers/live_map_address_provider.dart';
import '../controllers/live_map_controller.dart';
import '../controllers/live_map_motion_provider.dart';
import '../controllers/live_map_providers.dart';
import '../controllers/live_map_scene_store.dart';
import '../models/live_map_fleet.dart';
import '../models/live_map_role_config.dart';
import '../models/live_map_vehicle_target.dart';
import '../models/map_history_export.dart';
import '../models/map_history_timeline.dart';
import '../models/replay_stops.dart';
import '../models/video_replay.dart';
import '../rendering/fleet_marker_layout.dart';
import '../rendering/live_marker_motion.dart';
import 'live_video_screen.dart';

part 'markers/map_markers.dart';
part 'panels/fleet_vehicles_tab.dart';
part 'panels/map_drawers.dart';
part 'panels/map_history.dart';
part 'panels/map_history_actions.dart';
part 'panels/map_history_exports.dart';
part 'panels/vehicle_overview.dart';
part 'panels/vehicle_split_view.dart';
part 'replay/replay_widgets.dart';
part 'widgets/floating_map.dart';
part 'widgets/landmark_layers.dart';
part 'widgets/map_controls.dart';

const DateTimeFormatter _mapFmt = DateTimeFormatter();
const double _mapDrawerMinChildSize = 0.28;
const double _mapDrawerInitialChildSize = 0.42;
const double _mapDrawerMaxChildSize = 0.78;

class LiveMapScreen extends ConsumerStatefulWidget {
  const LiveMapScreen({
    super.key,
    required this.config,
    this.vehicleTarget,
    this.onCreatePoiAt,
    this.onCreateGeofenceAt,
  });

  final LiveMapRoleConfig config;
  final LiveMapVehicleTarget? vehicleTarget;

  /// Optional callback invoked when the user completes a 2-second hold on the
  /// map and selects "Create POI". Only wired up for roles that support it.
  final void Function(LatLng point)? onCreatePoiAt;

  /// Optional callback invoked when the user completes a 2-second hold on the
  /// map and selects "Create Geofence". Only wired up for roles that support it.
  final void Function(LatLng point)? onCreateGeofenceAt;

  @override
  ConsumerState<LiveMapScreen> createState() => _LiveMapScreenState();
}

class _LiveMapScreenState extends ConsumerState<LiveMapScreen> {
  // Android owns the window beyond the lifetime of any one permission
  // snapshot. Keep the window separate from all scoped telemetry providers.
  final _pip = _MapPip();
  (String, LiveMapRoleConfig)? _configSource;
  late LiveMapRoleConfig _scopedConfig;

  @override
  void dispose() {
    _pip.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Recreate map data only when identity/effective access changes. A fresh
    // equivalent permission object every minute must not reset live telemetry.
    final workspaceScope = ref.watch(workspaceDataScopeProvider);
    final auth = ref.read(authControllerProvider);
    final user = auth.user;
    // A temporary access outage must not create a new unverified fleet
    // connection or replace the vehicle counts with misleading zeroes.
    final awaitingAccess = auth.isRealSession &&
        !auth.hasVerifiedAccess &&
        widget.config.socketAuthenticationRequired;
    // Replacing the override creates a new telemetry controller. In PiP it
    // would start inactive and lose the current screen's visibility opt-in.
    final source = (workspaceScope, widget.config);
    if (_configSource != source) {
      _scopedConfig = widget.config.forSession(user);
      _configSource = source;
    }
    final scopedConfig = _scopedConfig;
    final vehicleTarget = widget.vehicleTarget;
    final scope = (workspaceScope, scopedConfig.role, vehicleTarget?.identity);
    final scopedMap = ProviderScope(
      key: ValueKey(scope),
      overrides: [
        currentLiveMapConfigProvider.overrideWithValue(scopedConfig),
        currentLiveMapVehicleTargetProvider.overrideWithValue(vehicleTarget),
      ],
      child: Consumer(
        builder: (context, ref, _) {
          final liveState = ref.watch(liveMapControllerProvider);
          final telemetry = liveState.telemetry;
          final vehicles = telemetry.vehicles;

          return Scaffold(
            backgroundColor: Colors.black,
            body: _LiveMap(
              pip: _pip,
              scope: scope,
              onClose: () => _handleClose(context),
              vehicles: vehicles,
              allCount: telemetry.allCount,
              runningCount: telemetry.runningCount,
              stopCount: telemetry.stopCount,
              inactiveCount: telemetry.inactiveCount,
              onCreatePoiAt:
                  scopedConfig.supportsPoi ? widget.onCreatePoiAt : null,
              onCreateGeofenceAt: scopedConfig.supportsGeofence
                  ? widget.onCreateGeofenceAt
                  : null,
            ),
          );
        },
      ),
    );
    return ListenableBuilder(
      listenable: _pip,
      child: awaitingAccess
          ? _MapAccessRecovery(onClose: () => _handleClose(context))
          : scopedMap,
      builder: (context, child) {
        if (!_pip.active || _pip.scope == scope) return child!;
        // Dispose the old map immediately on access loss. A temporary
        // permission failure must not expose a different fleet in PiP.
        return Material(
          color: const Color(0xFF17202A),
          child: Center(
              child: Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              user?.access.loaded == false
                  ? context.mobileText('Live tracking reconnecting…')
                  : context.mobileText('The selection is no longer available.'),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          )),
        );
      },
    );
  }

  void _handleClose(BuildContext context) {
    if (context.canPop()) {
      context.pop();
      return;
    }

    context.go(widget.config.homeRoute);
  }
}

class _MapAccessRecovery extends ConsumerWidget {
  const _MapAccessRecovery({required this.onClose});
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final checking =
        ref.watch(authControllerProvider.select((auth) => auth.checkingAccess));
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Align(
            alignment: AlignmentDirectional.topEnd,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: _CloseMapButton(onPressed: onClose),
            ),
          ),
          Expanded(
              child: Center(
                  child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.sync_rounded, size: 32),
              const SizedBox(height: 12),
              Text(context.mobileText('Live tracking reconnecting…'),
                  textAlign: TextAlign.center),
              const SizedBox(height: 12),
              if (checking)
                const SizedBox.square(
                    dimension: 24,
                    child: CircularProgressIndicator(strokeWidth: 2))
              else
                TextButton.icon(
                  onPressed: () =>
                      ref.read(authControllerProvider.notifier).refreshAccess(),
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(context.widgetL10n.retry),
                ),
            ]),
          ))),
        ]),
      ),
    );
  }
}

class _CloseMapButton extends StatelessWidget {
  const _CloseMapButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return _MapControlSurface(
      emphasized: true,
      child: SizedBox.square(
        dimension: 48,
        child: IconButton(
          tooltip: context.mobileText('Close map'),
          onPressed: onPressed,
          color: Theme.of(context).colorScheme.onPrimary,
          icon: const Icon(Icons.close_rounded, size: 18),
        ),
      ),
    );
  }
}

class _MapDrawerCloseButton extends StatelessWidget {
  const _MapDrawerCloseButton(
      {required this.onPressed, this.icon = Icons.keyboard_arrow_down_rounded});
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: context.mobileText('Close drawer'),
        onPressed: onPressed,
        style: IconButton.styleFrom(minimumSize: const Size.square(48)),
        icon: Icon(icon, size: 20),
      );
}

class _LiveMap extends ConsumerStatefulWidget {
  const _LiveMap({
    required this.pip,
    required this.scope,
    required this.onClose,
    required this.vehicles,
    required this.allCount,
    required this.runningCount,
    required this.stopCount,
    required this.inactiveCount,
    this.onCreatePoiAt,
    this.onCreateGeofenceAt,
  });

  final _MapPip pip;
  final (String, LiveMapRole, String?) scope;
  final VoidCallback onClose;
  final List<VehicleSummary> vehicles;
  final int allCount;
  final int runningCount;
  final int stopCount;
  final int inactiveCount;
  final void Function(LatLng point)? onCreatePoiAt;
  final void Function(LatLng point)? onCreateGeofenceAt;

  @override
  ConsumerState<_LiveMap> createState() => _LiveMapState();
}

/// Navigator overlays outlive the subtree that opened them. Close these routes
/// when the map's account/target scope is replaced, before they can use its
/// disposed provider container again.
class _MapOverlayOwner {
  final Set<ModalRoute<dynamic>> _routes = {};
  bool isActive = true;
  bool _dismissScheduled = false;

  void register(ModalRoute<dynamic> route) {
    _routes.add(route);
    if (!isActive) _scheduleDismiss();
  }

  void unregister(ModalRoute<dynamic> route) => _routes.remove(route);

  void dispose() {
    isActive = false;
    _scheduleDismiss();
  }

  void _scheduleDismiss() {
    if (_dismissScheduled) return;
    _dismissScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _dismissScheduled = false;
      for (final route in _routes.toList(growable: false)) {
        final navigator = route.navigator;
        if (route.isActive && navigator != null && navigator.mounted) {
          navigator.removeRoute(route);
        }
      }
      _routes.clear();
    });
  }
}

class _ScopedMapOverlay extends StatefulWidget {
  const _ScopedMapOverlay({
    required this.owner,
    required this.container,
    required this.child,
  });

  final _MapOverlayOwner owner;
  final ProviderContainer container;
  final Widget child;

  @override
  State<_ScopedMapOverlay> createState() => _ScopedMapOverlayState();
}

class _ScopedMapOverlayState extends State<_ScopedMapOverlay> {
  ModalRoute<dynamic>? _route;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route == null || route == _route) return;
    if (_route != null) widget.owner.unregister(_route!);
    _route = route;
    widget.owner.register(route);
  }

  @override
  void dispose() {
    if (_route != null) widget.owner.unregister(_route!);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.owner.isActive
      ? UncontrolledProviderScope(
          container: widget.container,
          child: widget.child,
        )
      : const SizedBox.shrink();
}

(_MapOverlayOwner, ProviderContainer)? _mapOverlayBinding(
  BuildContext context,
) {
  if (!context.mounted) return null;
  final owner = context
          .findAncestorStateOfType<_LiveMapState>()
          ?._overlayOwner ??
      context.findAncestorStateOfType<_ScopedMapOverlayState>()?.widget.owner;
  if (owner == null || !owner.isActive) return null;
  return (owner, ProviderScope.containerOf(context, listen: false));
}

class _LiveMapState extends ConsumerState<_LiveMap>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  final MapController _mapController = MapController();
  _MapPip get _pip => widget.pip;
  bool _pipSupported = false, _floating = false, _videoPip = false;
  int? _restoringSelection;
  MapCamera? _overviewBeforePip;
  bool _offline = false;
  final _MapOverlayOwner _overlayOwner = _MapOverlayOwner();
  late final Ticker _vehicleAnimationTicker;
  late final AnimationController _historyCameraAnimationController;
  Animation<LatLng>? _historyCameraCenterAnimation;
  Animation<double>? _historyCameraZoomAnimation;
  SuperadminVehicleHistory? _lastAutoFocusedHistory;
  String? _selectedHistorySegmentId;
  bool _historyOpen = false;
  MapHistoryTimeline? _timeline;
  List<Polyline> _historyRoads = const [];
  List<Polyline> _highlightedRoads = const [];
  final _historySurfaceKey = GlobalKey();
  Timer? _historyResize;
  bool _didFitBounds = false;
  bool _mapReady = false;
  bool _fitScheduled = false;
  bool _followScheduled = false;
  bool _followVehicle = true;
  int _cameraGeneration = 0;
  int? _historyRequestCameraGeneration;
  MapCamera? _savedLiveCamera;
  bool _savedLiveFollow = true;
  MapCamera? _preReplayCamera;
  SuperadminVehicleHistory? _preReplayHistory;
  bool _isDrawerOpen = false;
  final _listSurfaceKey = GlobalKey();
  final _mapHeaderKey = GlobalKey();
  String? _focusedListVehicle;
  Timer? _listResizeTimer;
  VehicleSummary? _selection;
  VehicleSummary? _selectedLiveVehicle;
  String? get _selectedLiveVehicleKey => _selection == null
      ? null
      : _animatedVehicleKey(_selectedLiveVehicle ?? _selection!);
  Timer? _viewportResize;
  bool _replayOpen = false;
  final _cameraKey = GlobalKey<MapCameraWindowsState>();
  bool _cameraOpen = false;
  VideoRouteTimeline? _cameraTimeline;
  VehicleSummary? _replayVehicle;
  ({DateTime from, DateTime to})? _replayInterval;
  bool get _linkedVideo => _replayOpen && _cameraOpen;
  String? _replayVehicleName;
  List<SuperadminReplayPoint> _replayPoints = const <SuperadminReplayPoint>[];
  int _replayIndex = 0;
  bool _replayPlaying = false;
  double _replaySpeed = 1;
  Timer? _replayTimer;
  List<double> _replayCumulativeDistanceKm = const <double>[];
  _ReplayStopLayer? _replayStopLayer;
  List<Polyline> _replayRoads = const [];
  bool _inspectingReplayStop = false;
  final _replayHudKey = GlobalKey();
  final _replayDockKey = GlobalKey();
  bool _isVehicleAnimationTickerActive = false;
  double _currentZoom = 11;
  static const double _minZoom = 0;
  static const double _maxZoom = 24;
  static final _interactions = InteractionOptions(
    flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
    cursorKeyboardRotationOptions: CursorKeyboardRotationOptions.disabled(),
  );
  bool _viewportScheduled = false;
  _MapFilter _selectedFilter = _MapFilter.all;
  _MapLayerOption _selectedMapLayer = _primaryMapLayerOptions.first;
  Map<String, LiveMarkerMotion> _animatedVehicleMotions =
      <String, LiveMarkerMotion>{};
  Set<String> _motionEligibleVehicleKeys = <String>{};
  Set<String> _activeAnimationKeys = <String>{};
  Duration? _lastVehicleAnimationFrame;
  late final ValueNotifier<DateTime> _vehicleMotionFrameNotifier =
      ValueNotifier<DateTime>(DateTime.now());
  _MapVisualSettings _visualSettings = _MapVisualSettings.defaults;

  // --- 2-second hold-to-create state ---------------------------------------
  Timer? _holdTimer;
  LatLng? _holdPoint;
  LatLng? _tempCreationMarker;
  bool _creationMenuOpen = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _vehicleAnimationTicker = createTicker(_handleVehicleAnimationTick);
    _historyCameraAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    )
      ..addListener(_handleHistoryCameraAnimationTick)
      ..addStatusListener(_handleCameraAnimationStatus);
    _loadPersistedMapSettings();
    _syncAnimatedVehicles(widget.vehicles, animateChanges: false);
    _pip.addListener(_exitFloating);
    _videoPip = _pip.video;
    _floating = _pip.active && !_videoPip;
    final selection = _pip.selection;
    if (_pip.active && selection != null) {
      _restoringSelection = selection.id;
      ref
          .read(liveMapControllerProvider.notifier)
          .restoreFleetSelection(selection);
    }
    _pip.supported().then((supported) {
      if (mounted && supported) setState(() => _pipSupported = true);
    });
  }

  Future<void> _floatMap() async {
    if (_floating ||
        _videoPip ||
        _cameraOpen ||
        !_mapReady ||
        _historyOpen ||
        _replayOpen ||
        _isDrawerOpen) {
      return;
    }
    FocusScope.of(context).unfocus();
    if (_selection != null || _isSingleVehicleMap) {
      _recenterVehicle();
    } else if (_didFitBounds) {
      _overviewBeforePip = _mapController.camera;
    }
    await _enterPip();
  }

  Future<bool> _enterPip({bool video = false}) async {
    if (_floating || _videoPip || _pip.active) return false;
    // Paint the selected content before Android captures the transition.
    _setFloating(true, video: video);
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return false;
    if (ModalRoute.of(context)?.isCurrent == false ||
        (video && _cameraKey.currentState?.hasPipTarget != true)) {
      _setFloating(false);
      return false;
    }
    final opened = await _pip.enter(widget.scope,
        ref.read(liveMapControllerProvider.notifier).fleetSelection,
        video: video);
    if (mounted && !opened) {
      _setFloating(false);
      final l = context.widgetL10n;
      ToastHelper.show(context, video ? l.cameraFloatError : l.mapFloatError);
    }
    return opened;
  }

  void _exitFloating() {
    if (mounted) _setFloating(false);
  }

  void _setFloating(bool floating, {bool video = false}) {
    if ((_floating || _videoPip) == floating) return;
    setState(() {
      _floating = floating && !video;
      _videoPip = floating && video;
    });
    ref.read(liveMapControllerProvider.notifier).setScreenVisible(
        TickerMode.valuesOf(context).enabled,
        pictureInPicture: floating);
    if (!floating) {
      final overview = _overviewBeforePip;
      _overviewBeforePip = null;
      if (overview != null) {
        _mapController.move(overview.center, overview.zoom,
            id: 'restore-fleet');
      }
    }
    _scheduleVehicleFollow();
  }

  // Preserve the full chosen fleet area even when the OS resizes a landscape
  // PiP window. Always derive zoom from the original, not the previous resize.
  void _fitFloatingOverview() {
    final overview = _overviewBeforePip;
    if (overview == null || !_floating || !mounted) return;
    final size = _mapController.camera.nonRotatedSize;
    final old = overview.nonRotatedSize;
    final ratio = math.min(size.x / old.x, size.y / old.y);
    if (!ratio.isFinite || ratio <= 0) return;
    final zoom =
        (overview.zoom + math.log(ratio) / math.ln2).clamp(_minZoom, _maxZoom);
    _mapController.move(overview.center, zoom.toDouble(), id: 'floating-fleet');
  }

  void _loadPersistedMapSettings() {
    final cache = ref.read(localCacheProvider);
    final config = ref.read(currentLiveMapConfigProvider);
    var loaded = _MapVisualSettings.fromJsonString(
      cache.getString(config.visualSettingsStorageKey),
    );
    // Roles without overlay support (e.g. Admin) must never end up with
    // overlay flags persisted as `true` — that would trigger guarded
    // provider calls and throw at build time. Clamp to `false` here so the
    // settings drawer never offers, and the build never requests, an
    // unsupported overlay.
    if (!config.supportsGeofence ||
        !config.supportsPoi ||
        !config.supportsRoute) {
      loaded = loaded.copyWith(
        geofence: config.supportsGeofence && loaded.geofence,
        poi: config.supportsPoi && loaded.poi,
        route: config.supportsRoute && loaded.route,
      );
    }
    _visualSettings = loaded;
    _selectedMapLayer =
        _mapLayerOptionById(cache.getString(config.mapLayerStorageKey)) ??
            _primaryMapLayerOptions.first;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final visible = TickerMode.valuesOf(context).enabled;
    final wasOffline = _offline;
    _offline = NetworkStatus.offlineOf(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(liveMapControllerProvider.notifier).setScreenVisible(visible,
            pictureInPicture: _floating || _videoPip);
        if (visible && wasOffline && !_offline) {
          final live = ref.read(liveMapControllerProvider);
          if (!live.isTelemetryConnected) {
            unawaited(ref
                .read(liveMapControllerProvider.notifier)
                .refreshTelemetry());
          }
          final imei = (_replayVehicle ?? _selectedLiveVehicle)?.imei.trim();
          if (imei != null && imei.isNotEmpty) {
            final details = liveMapVehicleDetailsProvider(imei);
            if (ref.exists(details)) {
              final lookup = ref.read(details);
              final error = lookup.error;
              if (!lookup.isLoading &&
                  error != null &&
                  isTransientFailure(error)) {
                ref.invalidate(details);
              }
            }
          }
        }
        if (!visible) {
          _pauseReplayPlayback();
          _cameraKey.currentState?.closeAll();
        }
      }
    });
    _scheduleFitVehicles();
  }

  @override
  void didUpdateWidget(covariant _LiveMap oldWidget) {
    super.didUpdateWidget(oldWidget);

    _scheduleFitVehicles();

    if (widget.vehicles == oldWidget.vehicles) {
      return;
    }

    final previous = _selection == null
        ? oldWidget.vehicles.firstOrNull
        : _selectedLiveVehicle;
    _syncAnimatedVehicles(widget.vehicles, animateChanges: true);

    final restoring = _restoringSelection;
    if (restoring != null) {
      final controller = ref.read(liveMapControllerProvider.notifier);
      if (controller.fleetSelection?.id != restoring) {
        _restoringSelection = null;
      } else {
        final row =
            widget.vehicles.where((v) => v.id == '$restoring').firstOrNull;
        if (row != null) {
          _restoringSelection = null;
          _selection = row;
          _selectedLiveVehicle = row;
          _didFitBounds = true;
          _cameraGeneration++;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && _selection == row) {
              _recenterVehicle(zoomToSelection: true);
            }
          });
        }
      }
    }

    final selected = _selection;
    if (selected != null) {
      _selectedLiveVehicle = _resolveLiveVehicleSummary(
        selectedImei: selected.imei,
        selectedVehicle: selected,
        liveVehicles: widget.vehicles,
      );
    }
    if (_cameraOpen) {
      _cameraKey.currentState?.closeBlocked({
        for (final vehicle in widget.vehicles)
          if (vehicle.licenseBlocked || vehicle.serviceBlocked) vehicle.id,
      });
    }
    final current = _trackingVehicle;
    if (!_followVehicle &&
        !_historyOpen &&
        !_replayOpen &&
        previous != null &&
        current != null &&
        _hasNewTrackedFix(previous, current)) {
      _followVehicle = true;
    }
    _scheduleVehicleFollow();
  }

  // A manual pan lasts until this vehicle reports another GPS fix. Heartbeats,
  // address lookups and changes to other vehicles must leave the camera alone.
  bool _hasNewTrackedFix(VehicleSummary previous, VehicleSummary current) {
    if (!_mapPositionAvailable(previous) ||
        !_mapPositionAvailable(current) ||
        previous.id != current.id) {
      return false;
    }
    final before = previous.locationServerTime;
    final after = current.locationServerTime;
    if (after != null && before != null) return after.isAfter(before);
    return current.latitude != previous.latitude ||
        current.longitude != previous.longitude;
  }

  // --- 2-second hold-to-create logic ---------------------------------------

  bool get _supportsMapCreate =>
      !_historyOpen &&
      (widget.onCreatePoiAt != null || widget.onCreateGeofenceAt != null);

  void _onMapPointerDown(PointerDownEvent event, LatLng point) {
    if (!_supportsMapCreate) return;
    if (_creationMenuOpen) return;
    _cancelHold();
    _holdPoint = point;
    _holdTimer = Timer(const Duration(seconds: 2), () => _onHoldCompleted());
  }

  void _onMapPointerUp(PointerUpEvent event, LatLng point) {
    _cancelHold();
  }

  void _onMapPointerCancel(PointerCancelEvent event, LatLng point) {
    _cancelHold();
  }

  void _cancelHold() {
    _holdTimer?.cancel();
    _holdTimer = null;
    _holdPoint = null;
  }

  void _onHoldCompleted() {
    final point = _holdPoint;
    if (point == null || !mounted) return;
    _holdTimer = null;
    _holdPoint = null;
    setState(() {
      _tempCreationMarker = point;
      _creationMenuOpen = true;
    });
    _showCreationMenu(point);
  }

  Future<void> _showCreationMenu(LatLng point) async {
    final canPoi = widget.onCreatePoiAt != null;
    final canGeofence = widget.onCreateGeofenceAt != null;
    if (!mounted) return;
    final container = ProviderScope.containerOf(context, listen: false);

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return _ScopedMapOverlay(
          owner: _overlayOwner,
          container: container,
          child: _MapCreationMenuSheet(
            point: point,
            canCreatePoi: canPoi,
            canCreateGeofence: canGeofence,
            onCreatePoi: canPoi
                ? () {
                    Navigator.of(ctx).pop();
                    widget.onCreatePoiAt!(point);
                  }
                : null,
            onCreateGeofence: canGeofence
                ? () {
                    Navigator.of(ctx).pop();
                    widget.onCreateGeofenceAt!(point);
                  }
                : null,
          ),
        );
      },
    );

    if (mounted) {
      setState(() {
        _tempCreationMarker = null;
        _creationMenuOpen = false;
      });
    }
  }

  // -------------------------------------------------------------------------

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pip.removeListener(_exitFloating);
    _historyResize?.cancel();
    _viewportResize?.cancel();
    _overlayOwner.dispose();
    _listResizeTimer?.cancel();
    _holdTimer?.cancel();
    _replayTimer?.cancel();
    _historyCameraAnimationController
      ..removeListener(_handleHistoryCameraAnimationTick)
      ..removeStatusListener(_handleCameraAnimationStatus)
      ..dispose();
    _vehicleAnimationTicker.dispose();
    _vehicleMotionFrameNotifier.dispose();
    _mapController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed && mounted) {
      _pauseReplayPlayback();
      _cancelHold();
    }
  }

  List<VehicleSummary> _visibleVehicles() {
    return _visibleVehiclesFor(
      widget.vehicles,
    ).map(effectiveLiveVehicle).toList(growable: false);
  }

  List<VehicleSummary> _visibleVehiclesFor(List<VehicleSummary> vehicles) {
    // A status change must never hide the vehicle being tracked.
    if (_isSingleVehicleMap || _selectedFilter == _MapFilter.all) {
      return vehicles;
    }
    return vehicles.where((vehicle) {
      if (identical(vehicle, _selectedLiveVehicle)) return true;
      return switch (_selectedFilter) {
        _MapFilter.all => true,
        _MapFilter.running =>
          !_isInactiveVehicle(vehicle) && _isRunningVehicle(vehicle),
        _MapFilter.stop =>
          !_isInactiveVehicle(vehicle) && !_isRunningVehicle(vehicle),
        _MapFilter.inactive => _isInactiveVehicle(vehicle),
      };
    }).toList(growable: false);
  }

  List<VehicleSummary> _visibleMapVehicles() {
    return _visibleMapVehiclesFor(widget.vehicles);
  }

  List<VehicleSummary> _visibleMapVehiclesFor(List<VehicleSummary> vehicles) {
    return _visibleVehiclesFor(
      vehicles,
    ).where(hasRenderableFleetLocation).toList(growable: false);
  }

  void _syncAnimatedVehicles(
    List<VehicleSummary> vehicles, {
    required bool animateChanges,
  }) {
    final now = DateTime.now();
    final nextMotions = <String, LiveMarkerMotion>{};
    final seenKeys = <String>{};

    for (final vehicle in vehicles) {
      final key = _animatedVehicleKey(vehicle);
      if (!seenKeys.add(key)) {
        continue;
      }

      final currentMotion = _animatedVehicleMotions[key];
      final shouldAnimate =
          animateChanges && _motionEligibleVehicleKeys.contains(key);
      nextMotions[key] =
          currentMotion?.update(vehicle, now, animate: shouldAnimate) ??
              LiveMarkerMotion.initial(vehicle);
    }

    _animatedVehicleMotions = nextMotions;
    _refreshActiveVehicleAnimations(now);
  }

  void _refreshActiveVehicleAnimations(DateTime now) {
    _activeAnimationKeys = {
      for (final key in _motionEligibleVehicleKeys)
        if (_animatedVehicleMotions[key]?.isAnimatingAt(now) == true) key,
    };
    if (_activeAnimationKeys.isNotEmpty) {
      _startVehicleAnimationTicker();
    } else {
      _stopVehicleAnimationTicker();
    }
  }

  void _handleVehicleAnimationTick(Duration elapsed) {
    if (!mounted) {
      _stopVehicleAnimationTicker();
      return;
    }

    final previousFrame = _lastVehicleAnimationFrame;
    if (previousFrame != null &&
        elapsed - previousFrame < const Duration(milliseconds: 33)) {
      return;
    }
    _lastVehicleAnimationFrame = elapsed;
    final now = DateTime.now();
    // Drive only the vehicle marker layer rebuild via the notifier so static
    // map layers (tiles, geofences, POIs, routes, history, replay) do not
    // rebuild on every animation frame.
    _vehicleMotionFrameNotifier.value = now;
    _followVehicleAt(now);

    _activeAnimationKeys.removeWhere(
      (key) => _animatedVehicleMotions[key]?.isAnimatingAt(now) != true,
    );
    if (_activeAnimationKeys.isEmpty) {
      _stopVehicleAnimationTicker();
    }
  }

  void _startVehicleAnimationTicker() {
    if (_isVehicleAnimationTickerActive) {
      return;
    }

    _vehicleAnimationTicker.start();
    _lastVehicleAnimationFrame = null;
    _isVehicleAnimationTickerActive = true;
  }

  void _stopVehicleAnimationTicker() {
    if (!_isVehicleAnimationTickerActive) {
      return;
    }

    _vehicleAnimationTicker.stop();
    _isVehicleAnimationTickerActive = false;
  }

  void _zoomBy(double step) {
    if (!_mapReady) return;
    final camera = _mapController.camera;
    final zoom = (camera.zoom + step).clamp(_minZoom, _maxZoom).toDouble();
    if (zoom == camera.zoom) return;

    // Changing magnification alone should not pause vehicle follow.
    _mapController.move(camera.center, zoom, id: 'map-zoom-step');
    _rememberCameraChoice(_mapController.camera, follow: _followVehicle);
  }

  void _rememberCameraChoice(MapCamera position, {required bool follow}) {
    _cancelHold();
    _historyCameraAnimationController.stop();
    _cameraGeneration++;
    // Do not overwrite a manual camera change when GPS or history arrives.
    _didFitBounds = true;
    if (_savedLiveCamera == null || _replayOpen) return;
    final historyState = ref.read(liveMapVehicleHistoryControllerProvider);
    if (historyState.isLoading && historyState.history == null) {
      _savedLiveCamera = position;
      _savedLiveFollow = follow;
    }
  }

  void _selectFilter(_MapFilter filter) {
    if (_isSingleVehicleMap || _selectedFilter == filter) {
      return;
    }

    setState(() {
      _selectedFilter = filter;
      _didFitBounds = false;
    });
    ref
        .read(liveMapControllerProvider.notifier)
        .setFleetQuery(status: filter.name);

    _scheduleFitVehicles();
  }

  void _openDrawer() {
    if (!mounted || _isDrawerOpen) {
      return;
    }

    setState(() {
      _isDrawerOpen = true;
    });
  }

  void _closeDrawer() {
    if (!_isDrawerOpen) {
      return;
    }

    FocusScope.of(context).unfocus();
    _listResizeTimer?.cancel();
    _focusedListVehicle = null;
    setState(() {
      _isDrawerOpen = false;
    });
  }

  void _closeVehicleDrawer() {
    if (_selection == null) return;
    FocusScope.of(context).unfocus();
    _historyCameraAnimationController.stop();
    _cameraGeneration++;
    setState(() {
      _selection = null;
      _selectedLiveVehicle = null;
    });
    if (!_isSingleVehicleMap) {
      unawaited(ref
          .read(liveMapControllerProvider.notifier)
          .selectFleetVehicle(null));
    }
  }

  void _openLive(CameraChoice choice) {
    if (_floating ||
        _replayOpen ||
        _selectedLiveVehicle?.id != choice.vehicle.toString() ||
        _selectedLiveVehicle?.licenseBlocked != false ||
        _selectedLiveVehicle?.serviceBlocked != false) {
      return;
    }
    _cameraKey.currentState?.open(choice);
  }

  // Live and replay use the same authorized details lookup even if the user
  // switches tabs before it completes. Team maps do not require command access.
  Widget? _cameraAction(VehicleSummary? vehicle, {required bool replay}) {
    if (vehicle == null ||
        vehicle.licenseBlocked ||
        vehicle.serviceBlocked ||
        vehicle.imei.trim().isEmpty ||
        (int.tryParse(vehicle.id) ?? 0) <= 0 ||
        !ref.read(currentLiveMapConfigProvider).socketAuthenticationRequired ||
        kIsWeb ||
        !{TargetPlatform.android, TargetPlatform.iOS}
            .contains(defaultTargetPlatform)) {
      return null;
    }
    final imei = vehicle.imei.trim();
    final provider = liveMapVehicleDetailsProvider(imei);
    final lookup = ref.watch(provider);
    if (lookup.hasError && !lookup.isLoading) {
      return IconButton(
        key: const ValueKey('map-retry-details'),
        tooltip: context.widgetL10n.retry,
        onPressed: () => ref.invalidate(provider),
        icon: const Icon(Icons.refresh_rounded),
      );
    }
    final details = lookup.asData?.value;
    if (details == null) {
      return const SizedBox.square(
        key: ValueKey('map-loading-details'),
        dimension: 48,
        child: Center(
            child: SizedBox.square(
          dimension: 18,
          child: CircularProgressIndicator(strokeWidth: 2),
        )),
      );
    }
    if (details.imei.trim() != imei ||
        (details.vehicleId.isNotEmpty && details.vehicleId != vehicle.id) ||
        details.cameras.isEmpty) {
      return null;
    }
    return VehicleCameras(
      vehicleId: vehicle.id,
      label: _vehicleDisplayName(vehicle),
      channels: details.cameras,
      iconOnly: true,
      replay: replay,
      onSelected: replay ? _linkRecording : _openLive,
    );
  }

  void _cameraVisibilityChanged(bool open) {
    setState(() {
      _cameraOpen = open;
      if (_replayOpen) {
        _replayTimer?.cancel();
        _replayPlaying = false;
        _cameraTimeline = open
            ? VideoRouteTimeline(_replayPoints.map((p) => p.effectiveTime))
            : null;
      }
    });
  }

  void _linkRecording(CameraChoice choice) {
    if (!_replayOpen || _replayVehicle?.id != choice.vehicle.toString()) return;
    final range = _replayInterval;
    final point = _replayPoints[_replayIndex].effectiveTime;
    if (range == null ||
        point == null ||
        range.to.difference(range.from) < const Duration(seconds: 1)) {
      return;
    }
    final selection = VideoReplay.forMap(range.from, range.to, point,
        speed: _replaySpeed.toInt(), hd: choice.initial.isTeltonika);
    if (!_linkedVideo) _replaySpeed = selection.speed.toDouble();
    _cameraKey.currentState
        ?.open(choice, replay: selection, autoplay: _replayPlaying);
  }

  // GPS-only playback compresses long gaps. When footage is attached, the
  // rendered recording is the clock, including buffering and manual pauses.
  void _syncRecording(VideoReplay selection, bool playing) {
    if (!_linkedVideo) return;
    final index = _cameraTimeline?.indexAt(selection.cursor) ?? _replayIndex;
    final moved = index != _replayIndex;
    if (!moved &&
        _replayPlaying == playing &&
        _replaySpeed == selection.speed) {
      return;
    }
    setState(() {
      _replayIndex = index;
      _replayPlaying = playing;
      _replaySpeed = selection.speed.toDouble();
    });
    if (moved) _focusReplayPointAtIndex(index);
  }

  void _openReplay(VehicleSummary vehicle, List<SuperadminReplayPoint> points,
      ({DateTime from, DateTime to}) interval) {
    // Ignore a request that finishes during the panel's exit animation.
    if (!mounted || _selection?.id != vehicle.id || points.isEmpty) return;
    _cameraKey.currentState?.closeAll();
    _closeVehicleDrawer();
    final cameraGeneration = _cameraGeneration;
    final imei = vehicle.imei.trim();
    _replayTimer?.cancel();
    _saveLiveCamera();
    if (_isSingleVehicleMap && _mapReady) {
      _preReplayCamera = _mapController.camera;
      _preReplayHistory =
          ref.read(liveMapVehicleHistoryControllerProvider).history;
    }
    final cumulativeDistanceKm = _buildReplayCumulativeDistanceKm(points);
    final stopLayer = _buildReplayStops(points, imei);
    final roads = _replayRoadPolylines(points);
    setState(() {
      _isDrawerOpen = false;
      _replayOpen = true;
      _replayInterval = interval;
      _replayVehicle = vehicle;
      _replayVehicleName = _vehicleDisplayName(vehicle);
      _replayPoints = points;
      _replayIndex = 0;
      _replayPlaying = false;
      _replaySpeed = 1;
      _replayCumulativeDistanceKm = cumulativeDistanceKm;
      _replayStopLayer = stopLayer;
      _replayRoads = roads;
    });

    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          cameraGeneration != _cameraGeneration ||
          !_replayOpen ||
          !identical(_replayPoints, points)) {
        return;
      }

      _focusReplayPoints(points);
    });
  }

  _ReplayStopLayer? _buildReplayStops(
      List<SuperadminReplayPoint> points, String imei) {
    final history = ref.read(liveMapVehicleHistoryControllerProvider);
    final request = history.hasHistory ? history.request : null;
    final minutes = request != null && request.imei == imei
        ? request.stopMinutes
        : historyStopMinutes;
    final stops = replayStopLocations(points,
        minimumSeconds: math.max(historyStopMinutes, minutes) * 60);
    if (stops.isEmpty) return null;
    return _ReplayStopLayer(
      stops: stops,
      onTap: (location) => _inspectReplayStop(location, imei),
    );
  }

  Future<void> _inspectReplayStop(
      ReplayStopLocation location, String imei) async {
    if (!mounted || !_replayOpen || _inspectingReplayStop) return;
    final container = ProviderScope.containerOf(context, listen: false);
    _inspectingReplayStop = true;
    _historyCameraAnimationController.stop();
    try {
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        showDragHandle: false,
        constraints: BoxConstraints(
            maxWidth: 540, maxHeight: MediaQuery.sizeOf(context).height * .65),
        backgroundColor: Theme.of(context).colorScheme.surface,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
        builder: (_) => _ScopedMapOverlay(
          owner: _overlayOwner,
          container: container,
          child: _ReplayStopDetails(location: location, imei: imei),
        ),
      );
    } finally {
      _inspectingReplayStop = false;
    }
  }

  void _focusReplayPoints(List<SuperadminReplayPoint> points) {
    final size = _mapController.camera.nonRotatedSize;
    final safe = MediaQuery.paddingOf(context);
    final hud = _replayHudKey.currentContext?.size?.height ?? 0;
    final dock = _replayDockKey.currentContext?.size?.height ?? 0;
    // Keep the pin head (48 dp above its coordinate) below the HUD.
    final padding = EdgeInsets.fromLTRB(
      math.min(size.x * .24, safe.left + 42),
      math.min(size.y * .44, safe.top + hud + 54),
      math.min(size.x * .30, safe.right + 92),
      math.min(size.y * .44, safe.bottom + dock + 30),
    );
    _focusHistoryPoints(_replayPathLatLngs(points),
        singleZoom: 17, maxZoom: 17, padding: padding);
  }

  void _focusReplayPointAtIndex(int index, {bool immediate = false}) {
    if (!mounted ||
        !_replayOpen ||
        _inspectingReplayStop ||
        _replayPoints.isEmpty) {
      return;
    }

    final clampedIndex = index.clamp(0, _replayPoints.length - 1);
    final targetCenter = _replayPointLatLng(_replayPoints[clampedIndex]);
    final targetZoom = _currentZoom;

    if (immediate) {
      try {
        _historyCameraAnimationController.stop();
        _mapController.move(
          targetCenter,
          targetZoom,
          offset: Offset.zero,
          id: 'replay-camera-follow',
        );
      } catch (_) {}
      return;
    }

    _animateMapCameraTo(targetCenter, targetZoom, offset: Offset.zero);
  }

  void _toggleReplayPlayback() {
    if (_linkedVideo) {
      _cameraKey.currentState?.togglePlayback();
      return;
    }
    if (_replayPlaying) {
      _pauseReplayPlayback();
      return;
    }

    if (_replayPoints.length < 2) {
      return;
    }

    setState(() {
      if (_replayIndex >= _replayPoints.length - 1) {
        _replayIndex = 0;
      }
      _replayPlaying = true;
    });
    _focusReplayPointAtIndex(_replayIndex);
    _scheduleReplayTick();
  }

  void _pauseReplayPlayback() {
    _replayTimer?.cancel();
    if (!_replayPlaying) {
      return;
    }

    setState(() {
      _replayPlaying = false;
    });
  }

  void _scheduleReplayTick() {
    _replayTimer?.cancel();
    if (!_replayPlaying || _replayPoints.length < 2) {
      return;
    }

    if (_replayIndex >= _replayPoints.length - 1) {
      setState(() {
        _replayPlaying = false;
      });
      return;
    }

    final currentPoint = _replayPoints[_replayIndex];
    final nextPoint = _replayPoints[_replayIndex + 1];
    final currentMs = _effectiveReplayTimeMs(currentPoint);
    final nextMs = _effectiveReplayTimeMs(nextPoint);
    final deltaMs = currentMs == null || nextMs == null
        ? 2000.0
        : (nextMs - currentMs).abs().toDouble();
    final baseDelay = math.min(500.0, deltaMs / 4);
    final delayMs = math.max(30.0, baseDelay / _replaySpeed).round();

    _replayTimer = Timer(Duration(milliseconds: delayMs), () {
      if (!mounted || !_replayPlaying) {
        return;
      }

      if (_replayIndex >= _replayPoints.length - 1) {
        setState(() {
          _replayPlaying = false;
        });
        return;
      }

      setState(() {
        _replayIndex += 1;
        if (_replayIndex >= _replayPoints.length - 1) {
          _replayPlaying = false;
        }
      });

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_replayOpen || _replayPoints.isEmpty) {
          return;
        }

        _focusReplayPointAtIndex(_replayIndex);
      });

      if (_replayPlaying) {
        _scheduleReplayTick();
      }
    });
  }

  void _seekReplayIndex(int index) {
    if (_replayPoints.isEmpty) {
      return;
    }

    _replayTimer?.cancel();
    setState(() {
      _replayPlaying = false;
      _replayIndex = index.clamp(0, _replayPoints.length - 1);
    });
    final time = _replayPoints[_replayIndex].effectiveTime;
    if (_linkedVideo && time != null) {
      _cameraKey.currentState?.seekToPoint(time);
    }
    _focusReplayPointAtIndex(_replayIndex);
  }

  void _setReplaySpeed(double speed) {
    if (_linkedVideo) {
      _cameraKey.currentState?.changeSpeed(speed.toInt());
      return;
    }
    setState(() {
      _replaySpeed = speed;
    });
    if (_replayPlaying) {
      _scheduleReplayTick();
    }
  }

  void _clearReplay() {
    _cameraKey.currentState?.closeAll();
    _replayTimer?.cancel();
    _historyCameraAnimationController.stop();
    _cameraGeneration++;
    final previousCamera = _preReplayCamera;
    final previousHistory = _preReplayHistory;
    _preReplayCamera = null;
    _preReplayHistory = null;
    setState(() {
      _replayOpen = false;
      _replayVehicle = null;
      _replayInterval = null;
      _replayVehicleName = null;
      _replayPoints = const <SuperadminReplayPoint>[];
      _replayIndex = 0;
      _replayPlaying = false;
      _replaySpeed = 1;
      _replayCumulativeDistanceKm = const <double>[];
      _replayStopLayer = null;
      _replayRoads = const [];
      if (!_isSingleVehicleMap) _didFitBounds = false;
    });
    if (_isSingleVehicleMap) {
      final history = ref.read(liveMapVehicleHistoryControllerProvider).history;
      if (history == null) {
        _restoreLiveCamera();
        _scheduleFitVehicles();
      } else if (previousCamera != null &&
          identical(previousHistory, history)) {
        _mapController.rotate(previousCamera.rotation);
        _mapController.move(
          previousCamera.center,
          previousCamera.zoom,
          id: 'restore-history-camera',
        );
      } else {
        _focusHistoryPoints(
          _historyPathLatLngs(history),
          singleZoom: 17,
          maxZoom: 17,
          padding: const EdgeInsets.all(76),
        );
      }
    } else {
      _scheduleFitVehicles();
    }
  }

  void _focusDirectoryVehicle(VehicleSummary vehicle) {
    if (!_isDrawerOpen || !_mapReady) return;
    if (!_mapPositionAvailable(vehicle)) {
      FocusScope.of(context).unfocus();
      ToastHelper.showInfo(
        vehicle.licenseBlocked || vehicle.serviceBlocked
            ? context.widgetL10n.fleetRestricted
            : context.widgetL10n.mobileVehicleNoLocation,
        context: context,
      );
      return;
    }

    // Keep search, paging and scroll position alive for the next selection.
    FocusScope.of(context).unfocus();
    _listResizeTimer?.cancel();
    _focusedListVehicle = fleetVehicleKey(vehicle);
    final camera = _mapController.camera;
    _rememberCameraChoice(camera, follow: _followVehicle);
    _animateMapCameraTo(
      LatLng(vehicle.latitude, vehicle.longitude),
      _isSingleVehicleMap ? camera.zoom : math.max(camera.zoom, 18.0),
      offset: _listFocusOffset(),
    );
  }

  // Compute the center of the exposed map, including safe areas and the
  // actual height of the list. The camera itself still fills the entire map.
  Offset _listFocusOffset() {
    final map = context.findRenderObject();
    final sheet = _listSurfaceKey.currentContext?.findRenderObject();
    final header = _mapHeaderKey.currentContext?.findRenderObject();
    if (map is! RenderBox ||
        sheet is! RenderBox ||
        header is! RenderBox ||
        !map.hasSize ||
        !sheet.hasSize ||
        !header.hasSize) {
      return Offset.zero;
    }
    final top =
        header.localToGlobal(Offset(0, header.size.height), ancestor: map).dy;
    final bottom = sheet.localToGlobal(Offset.zero, ancestor: map).dy;
    return Offset(0, (math.min(top, bottom) + bottom - map.size.height) / 2);
  }

  @override
  void didChangeMetrics() {
    // A single result can keep its height even while the keyboard hides.
    _scheduleListFocus();
  }

  bool _listResized(SizeChangedLayoutNotification notification) {
    _scheduleListFocus();
    return false;
  }

  void _scheduleListFocus() {
    final key = _focusedListVehicle;
    if (!_isDrawerOpen || key == null) return;
    // Let a drag or the keyboard transition settle before moving the camera.
    _listResizeTimer?.cancel();
    _listResizeTimer = Timer(const Duration(milliseconds: 120), () {
      if (!mounted ||
          !_isDrawerOpen ||
          !_mapReady ||
          key != _focusedListVehicle ||
          _replayOpen) {
        return;
      }
      final rows = ref.read(liveMapControllerProvider).fleet?.directory ??
          widget.vehicles;
      final current =
          rows.where((row) => fleetVehicleKey(row) == key).firstOrNull;
      if (current == null || !_mapPositionAvailable(current)) return;
      final camera = _mapController.camera;
      _animateMapCameraTo(
        LatLng(current.latitude, current.longitude),
        _isSingleVehicleMap ? camera.zoom : math.max(camera.zoom, 18.0),
        offset: _listFocusOffset(),
      );
    });
  }

  void _handleVehicleMarkerTap(VehicleSummary vehicle) {
    if (!_mapReady || _historyOpen || _replayOpen) return;
    _cancelHold();
    final changed = _selectedLiveVehicleKey != _animatedVehicleKey(vehicle);
    setState(() {
      _selection = vehicle;
      _selectedLiveVehicle = vehicle;
      _followVehicle = true;
    });
    _recenterVehicle(zoomToSelection: changed && !_isSingleVehicleMap);
    // The marker is already in the current authorized scene. Enrich it
    // independently so a slow response can never take control of the camera.
    if (changed && !_isSingleVehicleMap) {
      unawaited(ref
          .read(liveMapControllerProvider.notifier)
          .selectFleetVehicle(vehicle));
    }
  }

  VehicleSummary? get _trackingVehicle => _selection != null
      ? _selectedLiveVehicle
      : _isSingleVehicleMap
          ? widget.vehicles.firstOrNull
          : null;

  // Match the exact frame painted by the animated marker. Sampling a new
  // timestamp after layout can move the camera ahead of the vehicle.
  DateTime get _trackingFrame {
    final vehicle = _trackingVehicle;
    return vehicle != null &&
            _activeAnimationKeys.contains(_animatedVehicleKey(vehicle))
        ? _vehicleMotionFrameNotifier.value
        : DateTime.now();
  }

  LatLng? _trackingPoint(DateTime now) {
    final vehicle = _trackingVehicle;
    if (vehicle == null || !hasRenderableFleetLocation(vehicle)) return null;
    return _animatedVehicleMotions[_animatedVehicleKey(vehicle)]
            ?.positionAt(now) ??
        LatLng(vehicle.latitude, vehicle.longitude);
  }

  void _recenterVehicle({bool zoomToSelection = false}) {
    if (!_mapReady) return;
    final point = _trackingPoint(_trackingFrame);
    if (point == null) return;
    final camera = _mapController.camera;
    if (!_followVehicle) setState(() => _followVehicle = true);
    _rememberCameraChoice(camera, follow: true);
    // Fleet overview can span a whole region. Focus at street level once,
    // without undoing a closer zoom or changing it on subsequent packets.
    final zoom = zoomToSelection ? math.max(camera.zoom, 17.0) : camera.zoom;
    if (camera.center != point || camera.zoom != zoom) {
      _animateMapCameraTo(point, zoom);
    }
  }

  Future<void> _openLayerDrawer() {
    final scheme = Theme.of(context).colorScheme;
    return _showMapActionSheet(
      backgroundColor: scheme.surface,
      handleColor: scheme.outlineVariant,
      maxHeightFactor: 0.74,
      child: _MapLayerDrawer(
        initialLayerId: _selectedMapLayer.id,
        onLayerSelected: (layer) {
          if (!mounted) {
            return;
          }

          setState(() {
            _selectedMapLayer = layer;
          });
          unawaited(
            ref.read(localCacheProvider).setString(
                  ref.read(currentLiveMapConfigProvider).mapLayerStorageKey,
                  layer.id,
                ),
          );
        },
      ),
    );
  }

  Future<void> _openSettingsDrawer() {
    final scheme = Theme.of(context).colorScheme;
    return _showMapActionSheet(
      backgroundColor: scheme.surface,
      handleColor: scheme.outlineVariant,
      maxHeightFactor: 0.7,
      child: _MapSettingsDrawer(
        initialSettings: _visualSettings,
        config: ref.read(currentLiveMapConfigProvider),
        onChanged: (settings) {
          if (!mounted) {
            return;
          }

          setState(() {
            _visualSettings = settings;
          });
          _sendFleetViewport();
          unawaited(
            ref.read(localCacheProvider).setString(
                  ref
                      .read(currentLiveMapConfigProvider)
                      .visualSettingsStorageKey,
                  settings.toJsonString(),
                ),
          );
        },
      ),
    );
  }

  Future<void> _showMapActionSheet({
    required Widget child,
    required Color backgroundColor,
    required Color handleColor,
    required double maxHeightFactor,
  }) {
    if (!mounted) return Future<void>.value();
    final container = ProviderScope.containerOf(context, listen: false);
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return _ScopedMapOverlay(
          owner: _overlayOwner,
          container: container,
          child: _MapActionDrawer(
            backgroundColor: backgroundColor,
            handleColor: handleColor,
            maxHeightFactor: maxHeightFactor,
            child: child,
          ),
        );
      },
    );
  }

  EdgeInsets _fleetFitPadding() {
    final size = _mapController.camera.nonRotatedSize;
    final safe = MediaQuery.paddingOf(context);
    final header = _mapHeaderKey.currentContext?.findRenderObject();
    final headerHeight = header is RenderBox && header.hasSize
        ? math.max(64.0, header.size.height)
        : 64.0;
    // Leave space for marker edges outside the filters, side controls
    // and list button. Cap insets for short screens and split view.
    final margin = size.x >= 1100 ? 72.0 : 32.0;
    return EdgeInsets.fromLTRB(
      math.min(size.x * .3, safe.left + margin),
      math.min(size.y * .4, safe.top + headerHeight + margin),
      math.min(size.x * .3, safe.right + 64 + margin),
      math.min(size.y * .35, safe.bottom + 62 + margin),
    );
  }

  void _scheduleFitVehicles() {
    final fleet = ref.read(liveMapControllerProvider).fleet;
    if (!_mapReady ||
        _replayOpen ||
        _historyOpen ||
        ref.read(liveMapVehicleHistoryControllerProvider).isLoading ||
        ref.read(liveMapVehicleHistoryControllerProvider).history != null ||
        _didFitBounds ||
        _fitScheduled ||
        (fleet != null
            ? fleet.bounds == null
            : _visibleMapVehicles().isEmpty)) {
      return;
    }

    _fitScheduled = true;
    final generation = _cameraGeneration;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fitScheduled = false;
      if (!mounted ||
          generation != _cameraGeneration ||
          _replayOpen ||
          _historyOpen ||
          ref.read(liveMapVehicleHistoryControllerProvider).isLoading ||
          ref.read(liveMapVehicleHistoryControllerProvider).history != null) {
        return;
      }
      // A map-v2 scene contains only the current viewport. Only its matching
      // summary describes the whole fleet, including offscreen clusters.
      final fleet = ref.read(liveMapControllerProvider).fleet;
      final fleetBounds = fleet?.bounds;
      final LatLngBounds bounds;
      if (fleet != null) {
        if (fleetBounds == null) return;
        bounds = LatLngBounds(LatLng(fleetBounds[1], fleetBounds[0]),
            LatLng(fleetBounds[3], fleetBounds[2]));
      } else {
        final points = _visibleMapVehicles()
            .map((vehicle) => LatLng(vehicle.latitude, vehicle.longitude))
            .toList(growable: false);
        if (points.isEmpty) return;
        if (points.length == 1) {
          _mapController.move(points.first, _isSingleVehicleMap ? 16 : 13.4);
          _didFitBounds = true;
          return;
        }
        bounds = LatLngBounds.fromPoints(points);
      }

      _mapController.fitCamera(
        CameraFit.bounds(
          bounds: bounds,
          padding: _fleetFitPadding(),
          maxZoom: 14.5,
        ),
      );
      _didFitBounds = true;
    });
  }

  bool get _isSingleVehicleMap =>
      ref.read(currentLiveMapVehicleTargetProvider) != null;

  // Gestures and camera animations can emit multiple positions per frame.
  // The fleet controller only needs the last camera, never intermediate ones.
  void _scheduleFleetViewport() {
    if (_viewportScheduled ||
        ref.read(liveMapControllerProvider).fleet == null) {
      return;
    }
    _viewportScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _viewportScheduled = false;
      if (mounted) _sendFleetViewport();
    });
  }

  void _sendFleetViewport() {
    if (!_mapReady || !mounted) return;
    final camera = _mapController.camera;
    final bounds = camera.visibleBounds;
    final width = bounds.east - bounds.west;
    double wrap(double value) => (value + 180) % 360 - 180;
    ref.read(liveMapControllerProvider.notifier).setViewport(
      [
        width >= 360 ? -180 : wrap(bounds.west),
        bounds.south.clamp(-85.051129, 85.051129),
        width >= 360 ? 180 : wrap(bounds.east),
        bounds.north.clamp(-85.051129, 85.051129)
      ],
      camera.zoom,
      cluster: _visualSettings.cluster,
    );
  }

  bool get _canFollowVehicle =>
      (_isSingleVehicleMap || _selection != null) &&
      _mapReady &&
      _didFitBounds &&
      _followVehicle &&
      !_replayOpen &&
      !_historyOpen &&
      ref.read(liveMapVehicleHistoryControllerProvider).history == null;

  void _scheduleVehicleFollow() {
    if (!_canFollowVehicle || _followScheduled) return;
    _followScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _followScheduled = false;
      if (mounted) _followVehicleAt(_trackingFrame);
    });
  }

  void _followVehicleAt(DateTime now) {
    if (!_canFollowVehicle || _historyCameraAnimationController.isAnimating) {
      return;
    }
    final point = _trackingPoint(now);
    if (point == null) return;
    final camera = _mapController.camera;
    if (camera.center == point) return;
    _mapController.move(point, camera.zoom, id: 'live-vehicle-follow');
  }

  void _saveLiveCamera() {
    if ((!_isSingleVehicleMap && !_historyOpen) ||
        !_mapReady ||
        !_didFitBounds ||
        _savedLiveCamera != null) {
      return;
    }
    _savedLiveCamera = _mapController.camera;
    _savedLiveFollow = _followVehicle;
  }

  void _restoreLiveCamera() {
    final camera = _savedLiveCamera;
    if (!_mapReady || camera == null) return;
    _historyCameraAnimationController.stop();
    _cameraGeneration++;
    _savedLiveCamera = null;
    _followVehicle = _savedLiveFollow;
    _mapController.rotate(camera.rotation);
    _mapController.move(camera.center, camera.zoom, id: 'restore-live-camera');
    _scheduleVehicleFollow();
  }

  void _focusCluster(FleetMarkerGroup cluster) {
    if (!cluster.isCluster) {
      return;
    }

    _closeVehicleDrawer();
    // Coincident depot vehicles cannot be separated by zooming. Expose the
    // full searchable list so each vehicle remains accessible.
    final coincident =
        (cluster.bounds.north - cluster.bounds.south).abs() < 0.000001 &&
            (cluster.bounds.east - cluster.bounds.west).abs() < 0.000001;
    if (_currentZoom >= 18) {
      _openDrawer();
      return;
    }
    _didFitBounds = true;
    _cameraGeneration++;
    final camera = _mapController.camera;
    final maximumZoom = math.min(camera.zoom + 2, 18.0);
    final fit = CameraFit.bounds(
      bounds: cluster.bounds,
      padding: const EdgeInsets.all(82),
      maxZoom: maximumZoom,
    ).fit(camera);
    _animateMapCameraTo(
        coincident ? cluster.center : fit.center,
        coincident
            ? maximumZoom
            : fit.zoom.clamp(math.min(camera.zoom + .75, 18.0), maximumZoom));
  }

  Widget _buildFleetMarkerLayers(
    MapCamera camera,
    List<VehicleSummary> vehicles, {
    required bool replayActive,
  }) {
    // Keep the single marker's animation alive even when the newest fix is
    // outside the viewport. Its interpolated point and follow camera catch up
    // together; culling by the destination would stop that animation early.
    final layout = _isSingleVehicleMap || (_floating && _selection != null)
        ? FleetMarkerLayout(
            groups: [
              for (final vehicle in vehicles)
                FleetMarkerGroup(
                  key: _animatedVehicleKey(vehicle),
                  count: 1,
                  center: LatLng(vehicle.latitude, vehicle.longitude),
                  bounds: LatLngBounds(
                    LatLng(vehicle.latitude, vehicle.longitude),
                    LatLng(vehicle.latitude, vehicle.longitude),
                  ),
                  vehicle: vehicle,
                ),
            ],
            visibleVehicleCount: vehicles.length,
          )
        : ref.read(liveMapControllerProvider).fleet != null
            ? buildServerFleetMarkerLayout(
                vehicles: vehicles,
                clusters: ref.read(liveMapControllerProvider).fleet!.clusters,
                camera: camera,
                selectedVehicleKey: _selectedLiveVehicleKey,
              )
            : buildFleetMarkerLayout(
                vehicles: vehicles,
                camera: camera,
                cluster: _visualSettings.cluster,
                selectedVehicleKey: _selectedLiveVehicleKey,
              );
    final individuals = layout.groups.where((group) => !group.isCluster);
    // Offscreen and clustered vehicles update directly to their latest fix.
    _motionEligibleVehicleKeys = {
      if (_selectedLiveVehicleKey != null) _selectedLiveVehicleKey!,
      ...individuals.map((group) => group.key).take(
            maxFleetAnimatedMarkers - (_selectedLiveVehicleKey == null ? 0 : 1),
          ),
    };
    _refreshActiveVehicleAnimations(DateTime.now());
    final staticGroups = <FleetMarkerGroup>[];
    final animatedGroups = <FleetMarkerGroup>[];
    for (final group in layout.groups) {
      if (_activeAnimationKeys.contains(group.key)) {
        animatedGroups.add(group);
      } else {
        staticGroups.add(group);
      }
    }
    final showAmbientRipple = individuals.length <= 40;
    final frameNow = DateTime.now();
    return Stack(
      children: [
        MarkerLayer(
          key: const ValueKey('fleet-static-markers'),
          markers: [
            for (final group in staticGroups)
              _fleetMarker(
                group,
                frameNow,
                replayActive: replayActive,
                showAmbientRipple: showAmbientRipple,
              ),
          ],
        ),
        if (animatedGroups.isNotEmpty)
          ValueListenableBuilder<DateTime>(
            valueListenable: _vehicleMotionFrameNotifier,
            builder: (context, now, _) => MarkerLayer(
              key: const ValueKey('fleet-animated-markers'),
              markers: [
                for (final group in animatedGroups)
                  _fleetMarker(
                    group,
                    now,
                    replayActive: replayActive,
                    showAmbientRipple: showAmbientRipple,
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Marker _fleetMarker(
    FleetMarkerGroup group,
    DateTime frameNow, {
    required bool replayActive,
    required bool showAmbientRipple,
  }) {
    final vehicle = group.vehicle;
    if (vehicle == null) {
      return Marker(
        key: ValueKey(group.key),
        point: group.center,
        width: 62,
        height: 62,
        child: _VehicleClusterMarker(
          count: group.count,
          onTap: () => _focusCluster(group),
        ),
      );
    }
    final motion = _animatedVehicleMotions[group.key];
    return Marker(
      key: ValueKey(group.key),
      point: motion?.positionAt(frameNow) ?? group.center,
      width: _visualSettings.vehicleLabel ? 124 : 100,
      height: _visualSettings.vehicleLabel ? 110 : 100,
      child: RepaintBoundary(
        child: _VehicleMarker(
          vehicle: vehicle,
          showLabel: !_floating && _visualSettings.vehicleLabel,
          showRipple: !_floating &&
              _visualSettings.ripple &&
              (showAmbientRipple || group.key == _selectedLiveVehicleKey),
          status: _vehicleMarkerStatus(vehicle),
          headingRadians: motion?.bearingAt(frameNow),
          motionProgress: motion?.progressAt(frameNow) ?? 1,
          isInMotion: motion?.isAnimatingAt(frameNow) ?? false,
          onTap: replayActive ? () {} : () => _handleVehicleMarkerTap(vehicle),
        ),
      ),
    );
  }

  void _handleHistoryStateChanged(
    SuperadminVehicleHistoryState? previous,
    SuperadminVehicleHistoryState next,
  ) {
    final history = next.history;
    if (!identical(_timeline?.history, history)) {
      _timeline = history == null ? null : MapHistoryTimeline(history);
      _highlightedRoads = const [];
      _historyRoads = [
        if (history != null)
          for (final leg in historyLegs(history)) ..._historyRoadPolylines(leg)
      ];
    }
    if (next.isLoading && previous?.isLoading != true) {
      _historyRequestCameraGeneration = _cameraGeneration;
      _saveLiveCamera();
    }
    if (_replayOpen) {
      _lastAutoFocusedHistory = history;
      return;
    }

    if (history == null) {
      if (!next.isLoading && _isSingleVehicleMap && !_historyOpen) {
        _restoreLiveCamera();
        _scheduleFitVehicles();
      }
      _lastAutoFocusedHistory = null;
      if (_selectedHistorySegmentId != null && mounted) {
        setState(() {
          _selectedHistorySegmentId = null;
        });
      }
      return;
    }

    if (identical(_lastAutoFocusedHistory, history)) {
      return;
    }

    _lastAutoFocusedHistory = history;
    _saveLiveCamera();
    if (_selectedHistorySegmentId != null && mounted) {
      setState(() {
        _selectedHistorySegmentId = null;
      });
    }

    final generation = _historyRequestCameraGeneration ?? _cameraGeneration;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          generation != _cameraGeneration ||
          !identical(
            ref.read(liveMapVehicleHistoryControllerProvider).history,
            history,
          )) {
        return;
      }

      if (_historyOpen) {
        _focusTimeline();
        return;
      }
      _focusHistoryPoints(
        _historyPathLatLngs(history),
        singleZoom: 17,
        maxZoom: 17,
        padding: const EdgeInsets.all(76),
      );
    });
  }

  void _handleHistoryCameraAnimationTick() {
    final center = _historyCameraCenterAnimation?.value;
    final zoom = _historyCameraZoomAnimation?.value;
    if (center == null || zoom == null) {
      return;
    }

    try {
      _mapController.move(center, zoom, id: 'history-camera-animation');
    } catch (_) {
      _historyCameraAnimationController.stop();
    }
  }

  void _handleCameraAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && mounted) {
      _scheduleVehicleFollow();
    }
  }

  LatLng _applyCameraOffset({
    required MapCamera camera,
    required LatLng center,
    required double zoom,
    required Offset offset,
  }) {
    if (offset == Offset.zero) {
      return center;
    }

    final projectedCenter = camera.project(center, zoom);
    final offsetPoint = math.Point<double>(offset.dx, offset.dy);
    final offsetProjectedCenter = camera.rotatePoint(
      projectedCenter,
      projectedCenter - offsetPoint,
    );

    return camera.unproject(offsetProjectedCenter, zoom);
  }

  void _animateMapCameraTo(
    LatLng center,
    double zoom, {
    Offset offset = Offset.zero,
  }) {
    try {
      final camera = _mapController.camera;
      final targetCenter = _applyCameraOffset(
        camera: camera,
        center: center,
        zoom: zoom,
        offset: offset,
      );
      final curve = _historyCameraAnimationController
          .drive(CurveTween(curve: Curves.easeOutCubic));
      _historyCameraCenterAnimation = LatLngTween(
        begin: camera.center,
        end: targetCenter,
      ).animate(curve);
      _historyCameraZoomAnimation = Tween<double>(
        begin: camera.zoom,
        end: zoom,
      ).animate(curve);
      _historyCameraAnimationController.forward(from: 0);
    } catch (_) {
      try {
        _mapController.move(
          center,
          zoom,
          offset: offset,
          id: 'map-camera-fallback',
        );
      } catch (_) {}
    }
  }

  void _focusHistoryPoints(
    List<LatLng> points, {
    double singleZoom = 17,
    double maxZoom = 17,
    EdgeInsets padding = const EdgeInsets.all(82),
  }) {
    if (points.isEmpty) {
      return;
    }

    if (points.length == 1 || points.every((point) => point == points.first)) {
      _animateMapCameraTo(points.first, singleZoom,
          offset: Offset((padding.left - padding.right) / 2,
              (padding.top - padding.bottom) / 2));
      return;
    }

    final cameraFit = CameraFit.bounds(
      bounds: LatLngBounds.fromPoints(points),
      padding: padding,
      maxZoom: maxZoom,
    );
    try {
      final fittedCamera = cameraFit.fit(_mapController.camera);
      _animateMapCameraTo(fittedCamera.center, fittedCamera.zoom);
    } catch (_) {
      try {
        _mapController.fitCamera(cameraFit);
      } catch (_) {}
    }
  }

  void _showHistory(VehicleSummary vehicle, DateTime day) {
    if (!mounted) return;
    _cameraKey.currentState?.closeAll();
    _closeVehicleDrawer();
    final range = historyDay(day, DateTime.now());
    final options = _historyOpen
        ? ref.read(liveMapVehicleHistoryControllerProvider).request
        : null;
    _historyCameraAnimationController.stop();
    _historyResize?.cancel();
    if (!_historyOpen) {
      _cancelHold();
      setState(() => _historyOpen = true);
      _saveLiveCamera();
    }
    unawaited(ref
        .read(liveMapVehicleHistoryControllerProvider.notifier)
        .loadHistory(SuperadminVehicleHistoryRequest(
            vehicle: vehicle,
            from: range.from,
            to: range.to,
            stopMinutes: options?.stopMinutes ?? historyStopMinutes,
            overspeedKph: options?.overspeedKph)));
  }

  void _clearHistory() {
    _historyResize?.cancel();
    _historyCameraAnimationController.stop();
    setState(() => _historyOpen = false);
    ref.read(liveMapVehicleHistoryControllerProvider.notifier).clearHistory();
    _restoreLiveCamera();
    _scheduleFitVehicles();
  }

  EdgeInsets _historyPadding() {
    final map = context.findRenderObject();
    final sheet = _historySurfaceKey.currentContext?.findRenderObject();
    if (map is! RenderBox ||
        sheet is! RenderBox ||
        !map.hasSize ||
        !sheet.hasSize) {
      return const EdgeInsets.all(76);
    }
    final bottom = sheet.localToGlobal(Offset.zero, ancestor: map).dy;
    final top = math.min(bottom * .42, MediaQuery.paddingOf(context).top + 72);
    final margin = math.min(60.0, (bottom - top) * .24);
    return EdgeInsets.fromLTRB(38, top + margin, map.size.width < 270 ? 24 : 38,
        map.size.height - bottom + margin);
  }

  void _focusTimeline() {
    final timeline = _timeline;
    if (!_historyOpen || timeline == null) return;
    final row = timeline.byId[_selectedHistorySegmentId];
    _focusHistoryPoints(timeline.focus(row), padding: _historyPadding());
  }

  bool _historyResized(SizeChangedLayoutNotification notification) {
    _historyResize?.cancel();
    final generation = _cameraGeneration;
    _historyResize = Timer(const Duration(milliseconds: 140), () {
      if (mounted && generation == _cameraGeneration) _focusTimeline();
    });
    return false;
  }

  void _selectHistoryTarget(String id) {
    setState(() => _selectedHistorySegmentId =
        _selectedHistorySegmentId == id ? null : id);
    final selected = _timeline?.byId[_selectedHistorySegmentId];
    _highlightedRoads = [
      if (selected != null && selected.running)
        for (final leg in historyLegs(_timeline!.history, selected))
          ..._historyRoadPolylines(leg, selected: true),
    ];
    if (_historyOpen) {
      _focusTimeline();
    } else {
      final timeline = _timeline;
      if (timeline != null) {
        _focusHistoryPoints(
            timeline.focus(timeline.byId[_selectedHistorySegmentId]));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<SuperadminVehicleHistoryState>(
      liveMapVehicleHistoryControllerProvider,
      _handleHistoryStateChanged,
    );
    final vehicleTarget = ref.watch(currentLiveMapVehicleTargetProvider);

    final historyState = ref.watch(liveMapVehicleHistoryControllerProvider);
    final history = historyState.history;
    // The fleet layer derives viewport groups inside FlutterMap, where camera
    // changes rebuild that layer independently of drawers and static overlays.
    final visibleMapVehicles = _floating && _selection != null
        ? <VehicleSummary>[
            if (_selectedLiveVehicle case final vehicle?
                when hasRenderableFleetLocation(vehicle))
              vehicle,
          ]
        : _visibleMapVehicles();
    final replayActive = _replayOpen && _replayPoints.isNotEmpty;
    // Resolve the video action only for a successfully loaded route.
    final replayVehicle = _replayVehicle;
    final replayRoadPolylines =
        replayActive ? _replayRoads : const <Polyline>[];
    final replayVisitedRoadPolylines = replayActive
        ? _replayRoadPolylines(_replayPoints, through: _replayIndex)
        : const <Polyline>[];
    final replayStartPoint = replayActive ? _replayPoints.first : null;
    final replayEndPoint = replayActive ? _replayPoints.last : null;
    final replayCurrentPoint = replayActive
        ? _replayPoints[_replayIndex.clamp(0, _replayPoints.length - 1)]
        : null;
    final replayCumulativeTripDistanceKm =
        replayActive && _replayCumulativeDistanceKm.isNotEmpty
            ? _replayCumulativeDistanceKm[_replayIndex.clamp(
                0,
                _replayCumulativeDistanceKm.length - 1,
              )]
            : null;
    final replayTripDistanceKm = replayCurrentPoint == null
        ? null
        : _replayTripDistanceKm(
            point: replayCurrentPoint,
            cumulativeDistanceKm: replayCumulativeTripDistanceKm,
          );
    final timeline = replayActive ? null : _timeline;
    final selectedEntry = timeline?.byId[_selectedHistorySegmentId];
    final historyRoadPolylines =
        timeline == null ? const <Polyline>[] : _historyRoads;
    final selectedHistoryRoadPolylines =
        timeline == null ? const <Polyline>[] : _highlightedRoads;
    final speedLines = <Polyline>[
      if (timeline != null && historyState.request?.overspeedKph != null)
        for (final s in timeline.history.overspeedSegments)
          if (s.startIndex != null &&
              s.startIndex! >= 0 &&
              s.endIndex != null &&
              s.endIndex! > s.startIndex!)
            for (final leg in historyLegs(
                timeline.history,
                MapHistoryEntry(s.id, 'Overspeed', s.startTime,
                    first: s.startIndex, last: s.endIndex)))
              Polyline(
                  points: leg,
                  strokeWidth: 5,
                  color: Theme.of(context).colorScheme.error),
    ];
    final liveState = ref.watch(liveMapControllerProvider);
    final missingTarget = liveState.errorMessage ==
        'This vehicle is unavailable or no longer assigned to your account.';
    final targetUnavailable = vehicleTarget != null &&
        !liveState.isInitialLoading &&
        widget.vehicles.isEmpty;
    final targetHasNoLocation = vehicleTarget != null &&
        widget.vehicles.isNotEmpty &&
        !widget.vehicles.any(hasRenderableFleetLocation);
    final targetVehicle =
        vehicleTarget == null ? null : widget.vehicles.firstOrNull;
    final missingLocationMessage = targetVehicle?.licenseBlocked == true
        ? context.mobileText('Tracking unavailable: license blocked')
        : targetVehicle?.serviceBlocked == true
            ? context.mobileText('Tracking unavailable: service blocked')
            : targetVehicle?.imei.trim().isEmpty == true
                ? context.mobileText('No tracking device assigned')
                : context.mobileText('This vehicle has no valid location yet.');
    final center = visibleMapVehicles.isEmpty
        ? const LatLng(28.6139, 77.2090)
        : LatLng(
            visibleMapVehicles.first.latitude,
            visibleMapVehicles.first.longitude,
          );

    final map = Stack(
      children: [
        Positioned.fill(
          child: ColoredBox(
            color: const Color(0xFFF2F2F2),
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: center,
                initialZoom: _currentZoom,
                minZoom: _minZoom,
                maxZoom: _maxZoom,
                interactionOptions: _interactions,
                onMapReady: () {
                  _mapReady = true;
                  _scheduleFitVehicles();
                  _sendFleetViewport();
                },
                onTap: _selection == null
                    ? null
                    : (_, __) => _closeVehicleDrawer(),
                onPointerDown: _supportsMapCreate ? _onMapPointerDown : null,
                onPointerUp: _supportsMapCreate ? _onMapPointerUp : null,
                onPointerCancel:
                    _supportsMapCreate ? _onMapPointerCancel : null,
                onMapEvent: (event) {
                  if (event is MapEventNonRotatedSizeChange && _floating) {
                    _fitFloatingOverview();
                  }
                  if (event is MapEventNonRotatedSizeChange &&
                      liveState.fleet != null) {
                    // A resize changes the visible bounds without a camera move.
                    _viewportResize?.cancel();
                    _viewportResize = Timer(
                        const Duration(milliseconds: 160), _sendFleetViewport);
                  }
                },
                onPositionChanged: (position, hasGesture) {
                  _scheduleFleetViewport();
                  final pauseFollow = hasGesture &&
                      (_isSingleVehicleMap || _selection != null) &&
                      _followVehicle;
                  if (hasGesture) {
                    _rememberCameraChoice(position, follow: false);
                  }

                  // Marker layers listen to MapCamera directly. Only rebuild
                  // the controls when follow or a zoom limit changes.
                  final limitsChanged = (_currentZoom < _maxZoom) !=
                          (position.zoom < _maxZoom) ||
                      (_currentZoom > _minZoom) != (position.zoom > _minZoom);
                  _currentZoom = position.zoom;
                  if (pauseFollow || limitsChanged) {
                    setState(() {
                      if (pauseFollow) _followVehicle = false;
                    });
                  }
                },
              ),
              children: [
                OpenVtsTileLayer(
                    key: ValueKey<String>(_selectedMapLayer.id),
                    showRetry: !_floating,
                    urlTemplate: _selectedMapLayer.url,
                    subdomains: _selectedMapLayer.subdomains),
                if (_visualSettings.route ||
                    _visualSettings.poi ||
                    _visualSettings.geofence)
                  _LandmarkLayers(settings: _visualSettings),
                if (_tempCreationMarker != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: _tempCreationMarker!,
                        width: 36,
                        height: 48,
                        alignment: Alignment.topCenter,
                        child: const _CreationPinMarker(),
                      ),
                    ],
                  ),
                if (!_historyOpen)
                  Builder(
                    builder: (context) => _buildFleetMarkerLayers(
                      MapCamera.of(context),
                      visibleMapVehicles,
                      replayActive: replayActive,
                    ),
                  ),
                if (replayRoadPolylines.isNotEmpty)
                  PolylineLayer(polylines: replayRoadPolylines),
                if (replayVisitedRoadPolylines.isNotEmpty)
                  PolylineLayer(polylines: replayVisitedRoadPolylines),
                if (replayStartPoint != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: _replayPointLatLng(replayStartPoint),
                        width: 42,
                        height: 42,
                        child: const _ReplayEndpointMarker(isStart: true),
                      ),
                    ],
                  ),
                if (replayEndPoint != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: _replayPointLatLng(replayEndPoint),
                        width: 42,
                        height: 42,
                        child: const _ReplayEndpointMarker(isStart: false),
                      ),
                    ],
                  ),
                if (replayCurrentPoint != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: _replayPointLatLng(replayCurrentPoint),
                        width: 48,
                        height: 48,
                        child: _ReplayMovingMarker(
                          courseDegrees: replayCurrentPoint.course,
                        ),
                      ),
                    ],
                  ),
                // Paint and hit-test pins above the moving vehicle and endpoints.
                if (replayActive && _replayStopLayer != null) _replayStopLayer!,
                if (historyRoadPolylines.isNotEmpty)
                  PolylineLayer(polylines: historyRoadPolylines),
                if (selectedHistoryRoadPolylines.isNotEmpty)
                  PolylineLayer(polylines: selectedHistoryRoadPolylines),
                if (speedLines.isNotEmpty) PolylineLayer(polylines: speedLines),
                if (timeline != null)
                  _HistoryEndpoints(timeline, _selectedHistorySegmentId,
                      _selectHistoryTarget),
                if (timeline != null && timeline.pins.isNotEmpty)
                  _ReplayStopLayer(
                      stops: timeline.pins,
                      history: true,
                      selectedNumber: selectedEntry?.number,
                      onTap: (pin) => _selectHistoryTarget(
                          timeline.byNumber[pin.first.number]!.id)),
              ],
            ),
          ),
        ),
        if (_floating)
          Positioned(
            left: 6,
            right: 6,
            bottom: 6,
            child: Center(
                child: _FloatingMapStatus(
              vehicle: _trackingVehicle,
              focused: _isSingleVehicleMap || _selection != null,
              connected: liveState.isTelemetryConnected,
              count: widget.allCount,
            )),
          ),
        if (!_floating && !replayActive && !_historyOpen && _selection == null)
          Positioned.fill(
            child: SafeArea(
              child: Align(
                alignment: Alignment.topLeft,
                child: Container(
                  key: _mapHeaderKey,
                  // Keep the vehicle at map centre tappable at large text sizes.
                  constraints: BoxConstraints(
                      maxWidth: 440,
                      maxHeight: vehicleTarget == null
                          ? double.infinity
                          : math.max(
                              48.0,
                              MediaQuery.sizeOf(context).height * .5 -
                                  MediaQuery.paddingOf(context).top -
                                  32)),
                  padding: const EdgeInsets.only(top: 12, left: 12, right: 72),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [
                        vehicleTarget != null
                            ? _SingleVehicleTrackingStatus(
                                vehicle: widget.vehicles.firstOrNull,
                                isConnected: liveState.isTelemetryConnected,
                              )
                            : _MapTelemetryFilters(
                                selectedFilter: _selectedFilter,
                                allCount: widget.allCount,
                                runningCount: widget.runningCount,
                                stopCount: widget.stopCount,
                                inactiveCount: widget.inactiveCount,
                                onSelected: _selectFilter,
                              ),
                        if (liveState.isInitialLoading)
                          _MapOverlayStatusPanel(
                            items: [
                              _MapOverlayStatusItem(
                                message: vehicleTarget == null
                                    ? context.mobileText('Loading vehicles…')
                                    : context.mobileText('Loading vehicle…'),
                                kind: _MapOverlayStatusKind.loading,
                              ),
                            ],
                          )
                        else if (targetUnavailable)
                          _VehicleDetailsNotice(
                            message: missingTarget
                                ? context.mobileText(
                                    'This vehicle is unavailable or no longer assigned to your account.')
                                : context.mobileText(
                                    'Unable to load this vehicle. Retry.'),
                            icon: Icons.location_off_outlined,
                            onRetry: () => ref
                                .read(liveMapControllerProvider.notifier)
                                .refreshTelemetry(),
                          )
                        else if (targetHasNoLocation)
                          _VehicleDetailsNotice(
                            message: missingLocationMessage,
                            icon: Icons.location_off_outlined,
                            onRetry: () => ref
                                .read(liveMapControllerProvider.notifier)
                                .refreshTelemetry(),
                          )
                        else if (liveState.errorMessage != null ||
                            !liveState.isTelemetryConnected)
                          _VehicleDetailsNotice(
                            message: liveState.telemetry.vehicles.isEmpty &&
                                    liveState.errorMessage != null
                                ? context.mobileText(
                                    'Unable to load vehicles. Retry.',
                                  )
                                : context.mobileText(
                                    'Live tracking reconnecting…',
                                  ),
                            icon: Icons.sync_rounded,
                            onRetry: () => ref
                                .read(liveMapControllerProvider.notifier)
                                .refreshTelemetry(),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        if (replayActive && replayCurrentPoint != null)
          Positioned.fill(
            child: IgnorePointer(
              child: SafeArea(
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    key: _replayHudKey,
                    padding: const EdgeInsets.only(left: 12, top: 12),
                    child: _ReplayInfoHud(
                      vehicleName: _replayVehicleTitle(_replayVehicleName),
                      point: replayCurrentPoint,
                      tripDistanceKm: replayTripDistanceKm,
                      engineHours: _replayEngineHours(replayCurrentPoint),
                    ),
                  ),
                ),
              ),
            ),
          ),
        if (!_floating && (!_isDrawerOpen || replayActive))
          Positioned.fill(
            child: SafeArea(
              bottom: _selection == null,
              child: _MapSideActionButtons(
                replayActive: replayActive,
                historyActive: _historyOpen,
                onFloat: _pipSupported &&
                        !_cameraOpen &&
                        !_historyOpen &&
                        history == null &&
                        !replayActive
                    ? _floatMap
                    : null,
                onRecenterTap: !_historyOpen &&
                        history == null &&
                        !replayActive &&
                        vehicleTarget != null &&
                        _trackingVehicle != null &&
                        _mapPositionAvailable(_trackingVehicle!)
                    ? _recenterVehicle
                    : null,
                following: _followVehicle,
                split: _selection != null,
                onZoomIn: _currentZoom < _maxZoom ? () => _zoomBy(1) : null,
                onZoomOut: _currentZoom > _minZoom ? () => _zoomBy(-1) : null,
                onLayerTap: _openLayerDrawer,
                onSettingsTap: _openSettingsDrawer,
              ),
            ),
          ),
        // Keep the close control under the list barrier too. A first tap
        // anywhere outside the list dismisses it without leaving the map.
        if (!_floating && _selection == null)
          Positioned.fill(
            child: SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 16, right: 16),
                  child: _CloseMapButton(
                      onPressed: _historyOpen ? _clearHistory : widget.onClose),
                ),
              ),
            ),
          ),
        if (_isDrawerOpen && !replayActive)
          Positioned.fill(
            child: ModalBarrier(
              key: const ValueKey('map-list-backdrop'),
              dismissible: true,
              semanticsLabel: context.mobileText('Close drawer'),
              onDismiss: _closeDrawer,
            ),
          ),
        if (_historyOpen && historyState.request != null)
          Positioned.fill(
              child: PopScope(
                  canPop: false,
                  onPopInvokedWithResult: (popped, _) {
                    if (!popped) _clearHistory();
                  },
                  child: NotificationListener<SizeChangedLayoutNotification>(
                      onNotification: _historyResized,
                      child: _MapHistoryPanel(
                          surfaceKey: _historySurfaceKey,
                          state: historyState,
                          timeline: timeline,
                          selected: _selectedHistorySegmentId,
                          onSelect: _selectHistoryTarget,
                          onDate: (day) =>
                              _showHistory(historyState.request!.vehicle, day),
                          onClear: _clearHistory)))),
        if (!_floating && !replayActive && !_historyOpen)
          Positioned.fill(
            child: NotificationListener<SizeChangedLayoutNotification>(
                onNotification: _listResized,
                child: _PersistentMapBottomDrawer(
                  surfaceKey: _listSurfaceKey,
                  isOpen: _isDrawerOpen,
                  vehicles: _isDrawerOpen
                      ? (liveState.fleet?.directory ?? _visibleVehicles())
                      : const [],
                  onClose: _closeDrawer,
                  onVehicleSelected: _focusDirectoryVehicle,
                )),
          ),
        if (!_floating &&
            !_isDrawerOpen &&
            _selection == null &&
            !replayActive &&
            !_historyOpen &&
            (vehicleTarget == null || targetVehicle != null))
          Positioned.fill(
            child: SafeArea(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: _BottomDrawerButton(
                    single: vehicleTarget != null,
                    onTap: targetVehicle == null
                        ? _openDrawer
                        : () => _handleVehicleMarkerTap(targetVehicle),
                  ),
                ),
              ),
            ),
          ),
        if (replayActive)
          Positioned.fill(
            child: _ReplayControlDrawer(
              surfaceKey: _replayDockKey,
              points: _replayPoints,
              index: _replayIndex,
              isPlaying: _replayPlaying,
              speed: _replaySpeed,
              onSeek: _seekReplayIndex,
              onSkipStart: () => _seekReplayIndex(0),
              onTogglePlayback: _toggleReplayPlayback,
              onSkipEnd: () => _seekReplayIndex(_replayPoints.length - 1),
              onSpeedChanged: _setReplaySpeed,
              linked: _linkedVideo,
              camera: replayCurrentPoint?.effectiveTime == null
                  ? null
                  : _cameraAction(replayVehicle, replay: true),
              onClear: _clearReplay,
            ),
          ),
      ],
    );

    final selected = _selection;
    final live = _selectedLiveVehicle;
    final vehicle = live == null ? null : effectiveLiveVehicle(live);
    final selectionStatus = switch (liveState.fleet) {
      _ when vehicle != null => FleetSelectionStatus.ready,
      final fleet? => fleet.selectionStatus,
      _ when liveState.isInitialLoading => FleetSelectionStatus.loading,
      _ when missingTarget || vehicleTarget == null =>
        FleetSelectionStatus.unavailable,
      _ => FleetSelectionStatus.failed,
    };
    final split = _VehicleSplitView(
      map: map,
      cameraOpen: _cameraOpen,
      floating: _floating,
      onClose: _closeVehicleDrawer,
      resetExtent: replayActive || _historyOpen || _isDrawerOpen,
      panel: selected == null
          ? null
          : (
              title: _floating
                  ? const SizedBox.shrink()
                  : vehicle != null
                      ? _MapVehicleTitle(vehicle)
                      : selectionStatus == FleetSelectionStatus.loading
                          ? Text(context.mobileText('Loading vehicle…'),
                              maxLines: 1, overflow: TextOverflow.ellipsis)
                          : const SizedBox.shrink(),
              camera: _floating ? null : _cameraAction(vehicle, replay: false),
              body: (camera) => _VehicleBottomDrawer(
                    key: ValueKey(
                        selected.id.isEmpty ? selected.imei : selected.id),
                    selectedImei: selected.imei.trim(),
                    floating: _floating,
                    vehicle: vehicle,
                    selectionStatus: selectionStatus,
                    onRetry: () => ref
                        .read(liveMapControllerProvider.notifier)
                        .retrySelectedVehicle(),
                    onHistoryRequested: _showHistory,
                    onReplayReady: _openReplay,
                    camera: camera,
                  ),
            ),
    );
    return MapCameraWindows(
      key: _cameraKey,
      videoPip: _videoPip,
      onEnterPip: _pipSupported ? () => _enterPip(video: true) : null,
      onVisibilityChanged: _cameraVisibilityChanged,
      onProgress: _syncRecording,
      child: split,
    );
  }
}

typedef _ReplayReady = void Function(
    VehicleSummary vehicle,
    List<SuperadminReplayPoint> points,
    ({DateTime from, DateTime to}) interval);

class _VehicleBottomDrawer extends StatefulWidget {
  const _VehicleBottomDrawer({
    super.key,
    required this.selectedImei,
    required this.floating,
    required this.vehicle,
    required this.selectionStatus,
    required this.onRetry,
    required this.onHistoryRequested,
    required this.onReplayReady,
    required this.camera,
  });

  final String selectedImei;
  final bool floating;
  final VehicleSummary? vehicle;
  final FleetSelectionStatus selectionStatus;
  final VoidCallback onRetry;
  final void Function(VehicleSummary, DateTime) onHistoryRequested;
  final _ReplayReady onReplayReady;
  final Widget? camera;

  @override
  State<_VehicleBottomDrawer> createState() => _VehicleBottomDrawerState();
}

class _VehicleBottomDrawerState extends State<_VehicleBottomDrawer>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _detailsScroll = ScrollController();
  var _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 7, vsync: this);
    _tabController.addListener(_handleTabChanged);
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChanged);
    _tabController.dispose();
    _detailsScroll.dispose();
    super.dispose();
  }

  void _handleTabChanged() {
    final nextIndex = _tabController.index;
    if (_selectedTabIndex == nextIndex) {
      return;
    }

    setState(() {
      _selectedTabIndex = nextIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.floating) return const SizedBox.shrink();
    final liveVehicle = widget.vehicle;
    if (liveVehicle == null &&
        widget.selectionStatus != FleetSelectionStatus.loading) {
      final retry = widget.selectionStatus == FleetSelectionStatus.failed;
      return SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: _VehicleDetailsNotice(
          message: retry
              ? context.mobileText('Unable to load this vehicle. Retry.')
              : widget.selectionStatus == FleetSelectionStatus.unavailable
                  ? context.mobileText(
                      'This vehicle is unavailable or no longer assigned to your account.')
                  : context.mobileText('The selection is no longer available.'),
          icon: retry ? Icons.sync_rounded : Icons.location_off_outlined,
          onRetry: retry ? widget.onRetry : null,
        ),
      );
    }
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          labelColor: scheme.onSurface,
          unselectedLabelColor: scheme.onSurfaceVariant,
          indicatorColor: scheme.onSurface,
          indicatorSize: TabBarIndicatorSize.label,
          dividerColor: scheme.outlineVariant,
          labelPadding: EdgeInsets.zero,
          labelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
          tabs: [
            for (final label in [
              context.mobileText('Details'),
              context.mobileText('Logs'),
              context.widgetL10n.mapReplayLabel,
              context.mobileText('History'),
              context.widgetL10n.mapEventsLabel,
              context.mobileText('Sensors'),
              context.mobileText('Commands'),
            ])
              ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 48),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal:
                          MediaQuery.sizeOf(context).width < 380 ? 7 : 10),
                  child: Tab(height: 48, text: label),
                ),
              ),
          ],
        ),
        // Keep the tab selection, never the previous vehicle's live content
        // or command controls, while the new session checks access.
        if (liveVehicle == null)
          const LinearProgressIndicator(minHeight: 2)
        else
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _VehicleDetailsTab(
                  vehicle: liveVehicle,
                  camera: widget.camera,
                  scrollController: _detailsScroll,
                ),
                _VehicleLogsTab(
                  vehicle: liveVehicle,
                  isActive: _selectedTabIndex == 1,
                ),
                _VehicleReplaySetupTab(
                  vehicle: liveVehicle,
                  isActive: _selectedTabIndex == 2,
                  onReady: widget.onReplayReady,
                ),
                _HistorySetup(onDate: (day) {
                  if (!mounted) return;
                  widget.onHistoryRequested(liveVehicle, day);
                }),
                _VehicleEventsTab(
                  vehicle: liveVehicle,
                  isActive: _selectedTabIndex == 4,
                ),
                _VehicleSensorsTab(
                  vehicle: liveVehicle,
                  isActive: _selectedTabIndex == 5,
                ),
                _VehicleCommandsTab(
                  vehicle: liveVehicle,
                  fallbackImei: widget.selectedImei,
                  isActive: _selectedTabIndex == 6,
                ),
              ],
            ),
          ),
      ],
    );
  }
}

VehicleSummary? _resolveLiveVehicleSummary({
  required String selectedImei,
  required VehicleSummary selectedVehicle,
  required List<VehicleSummary> liveVehicles,
}) {
  final selectedId = selectedVehicle.id.trim();
  if (selectedId.isNotEmpty) {
    for (final vehicle in liveVehicles) {
      if (vehicle.id.trim() == selectedId) {
        return vehicle;
      }
    }
    return null;
  }

  final selectedImeiText = selectedImei.trim().isNotEmpty
      ? selectedImei.trim()
      : selectedVehicle.imei.trim();
  if (selectedImeiText.isNotEmpty) {
    for (final vehicle in liveVehicles) {
      if (vehicle.imei.trim() == selectedImeiText) {
        return vehicle;
      }
    }
  }

  return null;
}

class _VehicleLogsTab extends ConsumerStatefulWidget {
  const _VehicleLogsTab({required this.vehicle, required this.isActive});

  final VehicleSummary vehicle;
  final bool isActive;

  @override
  ConsumerState<_VehicleLogsTab> createState() => _VehicleLogsTabState();
}

class _VehicleLogsTabState extends ConsumerState<_VehicleLogsTab> {
  static const int _pageSize = 100;
  static const int _maxRows = 500;

  final _scrollController = ScrollController();
  var _apiLogs = const <SuperadminVehicleLog>[];
  var _liveLogs = const <SuperadminVehicleLog>[];
  String? _nextCursor;
  bool _loadingInitial = false;
  bool _loadingOlder = false;
  bool _socketConnected = false;
  String? _errorMessage;
  String? _socketErrorMessage;
  SocketConnection? _socketConnection;
  String? _socketImei;
  int _requestGeneration = 0;
  int _socketGeneration = 0;

  String get _imei => widget.vehicle.imei.trim();

  List<SuperadminVehicleLog> get _visibleLogs {
    return mergeSuperadminVehicleLogs(
      current: _apiLogs,
      incoming: _liveLogs,
      imei: _imei,
      cap: _maxRows,
      incomingFirst: true,
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.isActive) {
        _activate();
      }
    });
  }

  @override
  void didUpdateWidget(covariant _VehicleLogsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldImei = oldWidget.vehicle.imei.trim();
    final currentImei = _imei;

    if (oldImei != currentImei) {
      _resetForVehicle();
    }

    if (widget.isActive && (!oldWidget.isActive || oldImei != currentImei)) {
      _activate();
    } else if (!widget.isActive && oldWidget.isActive) {
      _disconnectSocket();
    }
  }

  @override
  void dispose() {
    _requestGeneration += 1;
    _disconnectSocket(updateState: false);
    _scrollController.dispose();
    super.dispose();
  }

  void _resetForVehicle() {
    _requestGeneration += 1;
    _disconnectSocket(updateState: false);
    setState(() {
      _apiLogs = const <SuperadminVehicleLog>[];
      _liveLogs = const <SuperadminVehicleLog>[];
      _nextCursor = null;
      _loadingInitial = false;
      _loadingOlder = false;
      _errorMessage = null;
      _socketErrorMessage = null;
      _socketConnected = false;
    });
  }

  void _activate() {
    final imei = _imei;
    if (imei.isEmpty) {
      return;
    }

    if (_apiLogs.isEmpty && !_loadingInitial) {
      unawaited(_loadInitialLogs());
    }
    unawaited(_ensureSocketConnection());
  }

  Future<void> _loadInitialLogs() async {
    final imei = _imei;
    if (imei.isEmpty || _loadingInitial) {
      return;
    }

    final generation = ++_requestGeneration;
    setState(() {
      _loadingInitial = true;
      _errorMessage = null;
    });

    try {
      final page = await ref
          .read(liveMapVehicleControllerProvider)
          .getVehicleLogsByImei(imei, limit: _pageSize);
      if (!mounted || generation != _requestGeneration || _imei != imei) {
        return;
      }

      setState(() {
        _apiLogs = mergeSuperadminVehicleLogs(
          current: const <SuperadminVehicleLog>[],
          incoming: page.items,
          imei: imei,
          cap: _maxRows,
        );
        _nextCursor = page.nextCursor;
        _loadingInitial = false;
      });
    } catch (error) {
      if (!mounted || generation != _requestGeneration) {
        return;
      }

      setState(() {
        _loadingInitial = false;
        _errorMessage = _formatVehicleLogError(error);
      });
    }
  }

  Future<void> _loadOlderLogs() async {
    final imei = _imei;
    final cursor = _nextCursor?.trim() ?? '';
    if (imei.isEmpty || cursor.isEmpty || _loadingOlder) {
      return;
    }

    final generation = _requestGeneration;
    setState(() {
      _loadingOlder = true;
      _errorMessage = null;
    });

    try {
      final page = await ref
          .read(liveMapVehicleControllerProvider)
          .getVehicleLogsByImei(imei, limit: _pageSize, beforeId: cursor);
      if (!mounted || generation != _requestGeneration || _imei != imei) {
        return;
      }

      setState(() {
        _apiLogs = mergeSuperadminVehicleLogs(
          current: _apiLogs,
          incoming: page.items,
          imei: imei,
          cap: _maxRows,
          incomingFirst: false,
        );
        _nextCursor = page.nextCursor;
        _loadingOlder = false;
      });
    } catch (error) {
      if (!mounted || generation != _requestGeneration) {
        return;
      }

      setState(() {
        _loadingOlder = false;
        _errorMessage = _formatVehicleLogError(error);
      });
    }
  }

  Future<void> _ensureSocketConnection() async {
    final imei = _imei;
    if (imei.isEmpty || !widget.isActive) {
      return;
    }
    if (_socketConnection != null && _socketImei == imei) {
      return;
    }

    _disconnectSocket(updateState: false);
    final generation = ++_socketGeneration;

    try {
      final connection =
          await ref.read(liveMapSocketControllerProvider).connectTelemetry();
      if (!mounted ||
          generation != _socketGeneration ||
          !widget.isActive ||
          _imei != imei) {
        connection.disconnect();
        return;
      }

      _socketConnection = connection;
      _socketImei = imei;
      connection.onConnect(() => _handleSocketConnected(imei));
      connection.onDisconnect((_) => _handleSocketDisconnected(imei));
      connection.onError((error) => _handleSocketError(imei, error));
      connection.on('telemetry:update', _handleTelemetryUpdate);
      connection.on('telemetry:snapshot', _handleTelemetrySnapshot);
      connection.on(
        'telemetry:error',
        (error) => _handleSocketError(imei, error),
      );

      if (connection.isConnected) {
        _handleSocketConnected(imei);
      }
    } catch (error) {
      if (!mounted || generation != _socketGeneration) {
        return;
      }

      setState(() {
        _socketConnected = false;
        _socketErrorMessage = _formatVehicleLogError(error);
      });
    }
  }

  void _disconnectSocket({bool updateState = true}) {
    _socketGeneration += 1;
    final connection = _socketConnection;
    _socketConnection = null;
    _socketImei = null;
    connection?.disconnect();

    if (updateState && mounted) {
      setState(() {
        _socketConnected = false;
      });
    } else {
      _socketConnected = false;
    }
  }

  void _handleSocketConnected(String imei) {
    if (!mounted || _socketImei != imei || _imei != imei) {
      return;
    }

    _socketConnection?.emit('telemetry:subscribe', <String, dynamic>{
      'imeis': <String>[imei],
    });
    setState(() {
      _socketConnected = true;
      _socketErrorMessage = null;
    });
  }

  void _handleSocketDisconnected(String imei) {
    if (!mounted || _socketImei != imei) {
      return;
    }

    setState(() {
      _socketConnected = false;
    });
  }

  void _handleSocketError(String imei, dynamic error) {
    if (!mounted || _socketImei != imei) {
      return;
    }

    setState(() {
      _socketErrorMessage = _formatVehicleLogError(error);
    });
  }

  void _handleTelemetryUpdate(dynamic data) {
    final log = ref
        .read(liveMapVehicleControllerProvider)
        .parseTelemetryLogPayload(data);
    if (log == null) {
      return;
    }

    _appendLiveLogs(<SuperadminVehicleLog>[log]);
  }

  void _handleTelemetrySnapshot(dynamic data) {
    final logs = ref
        .read(liveMapVehicleControllerProvider)
        .parseTelemetryLogListPayload(data);
    _appendLiveLogs(logs);
  }

  void _appendLiveLogs(Iterable<SuperadminVehicleLog> logs) {
    final imei = _imei;
    if (imei.isEmpty) {
      return;
    }

    final accepted =
        logs.where((log) => log.imei.trim() == imei).toList(growable: false);
    if (accepted.isEmpty || !mounted) {
      return;
    }

    setState(() {
      _liveLogs = mergeSuperadminVehicleLogs(
        current: _liveLogs,
        incoming: accepted,
        imei: imei,
        cap: _maxRows,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final imei = _imei;
    if (imei.isEmpty) {
      return _VehicleDrawerPlaceholderTab(
        icon: Icons.receipt_long_rounded,
        title: context.mobileText('Logs unavailable'),
        message: context.mobileText(
          'Vehicle IMEI is required to load telemetry logs.',
        ),
      );
    }

    final logs = _visibleLogs;
    return _VehicleActivityList(
      controller: _scrollController,
      connected: _socketConnected,
      countLabel: context.mobileText('{value1} rows', {
        'value1': logs.length.toString(),
      }),
      loading: _loadingInitial,
      loadingOlder: _loadingOlder,
      loadOlder: _nextCursor == null ? null : () => unawaited(_loadOlderLogs()),
      error: _errorMessage ?? _socketErrorMessage,
      retry: _errorMessage == null ? null : () => unawaited(_loadInitialLogs()),
      emptyState: _DrawerEmptyState(
        icon: Icons.receipt_long_rounded,
        title: context.mobileText('No logs yet'),
        message: context.mobileText(
          'Database and live telemetry logs will appear here.',
        ),
      ),
      itemCount: logs.length,
      itemBuilder: (context, index) => _VehicleLogListRow(
        log: logs[index],
        onTap: () => _showVehicleLogDetails(context, logs[index]),
      ),
    );
  }
}

// The drawer can be shorter than its toolbar. Keep the status, notices and
// lazy rows in one scrollable so even the smallest tab has no fixed chrome.
class _VehicleActivityList extends StatelessWidget {
  const _VehicleActivityList({
    required this.controller,
    required this.connected,
    required this.countLabel,
    required this.loading,
    required this.loadingOlder,
    required this.loadOlder,
    required this.error,
    required this.retry,
    required this.emptyState,
    required this.itemCount,
    required this.itemBuilder,
  });

  final ScrollController controller;
  final bool connected;
  final String countLabel;
  final bool loading;
  final bool loadingOlder;
  final VoidCallback? loadOlder;
  final String? error;
  final VoidCallback? retry;
  final Widget emptyState;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final statusColor =
        connected ? const Color(0xFF20B15A) : scheme.onSurfaceVariant;
    return CustomScrollView(
      controller: controller,
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.circle, size: 7, color: statusColor),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        connected ? 'Live' : 'Connecting',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: statusColor,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  countLabel,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                _VehicleOlderButton(
                    loading: loadingOlder, onPressed: loadOlder),
              ],
            ),
          ),
        ),
        if (error != null)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 6),
              child: _VehicleDetailsNotice(
                message: error!,
                icon: Icons.error_outline_rounded,
                onRetry: retry,
              ),
            ),
          ),
        if (itemCount == 0)
          SliverFillRemaining(
            hasScrollBody: false,
            child: loading
                ? const Center(
                    child: SizedBox.square(
                      dimension: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.4),
                    ),
                  )
                : emptyState,
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(10, 0, 10, 14),
            sliver: SliverList.separated(
              itemCount: itemCount,
              itemBuilder: itemBuilder,
              separatorBuilder: (_, __) => const SizedBox(height: 6),
            ),
          ),
      ],
    );
  }
}

class _VehicleOlderButton extends StatelessWidget {
  const _VehicleOlderButton({required this.loading, required this.onPressed});

  final bool loading;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: loading ? null : onPressed,
      icon: loading
          ? const SizedBox.square(
              dimension: 12,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.keyboard_double_arrow_down_rounded),
      label: Text(
        loading ? context.mobileText('Loading') : context.mobileText('Older'),
      ),
      style: TextButton.styleFrom(
        visualDensity: VisualDensity.compact,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        textStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
      ),
    );
  }
}

class _VehicleLogListRow extends ConsumerWidget {
  const _VehicleLogListRow({required this.log, required this.onTap});

  final SuperadminVehicleLog log;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final unitFormatter = ref.watch(unitFormatterProvider);
    final dateFormatter = ref.watch(appDateFormatterProvider);
    final ignition = log.ignition ?? log.acc;
    return Material(
      color: scheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          child: Wrap(
            spacing: 8,
            runSpacing: 6,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        _formatVehicleLogTime(log.displayTime, dateFormatter),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          color: scheme.onSurface,
                        ),
                      ),
                      Text(
                        log.packetType.isEmpty ? 'packet' : log.packetType,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    _formatVehicleLogLatLng(log),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  _VehicleLogPill(
                    label: _formatVehicleLogSpeed(
                      log.speedKph,
                      unitFormatter: unitFormatter,
                    ),
                  ),
                  _VehicleLogPill(
                    label: _formatVehicleLogBool(
                      ignition,
                      trueLabel: 'IGN On',
                      falseLabel: 'IGN Off',
                    ),
                    isPositive: ignition,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VehicleLogPill extends StatelessWidget {
  const _VehicleLogPill({required this.label, this.isPositive});

  final String label;
  final bool? isPositive;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = isPositive == true
        ? const Color(0xFF20B15A)
        : isPositive == false
            ? const Color(0xFFB42318)
            : scheme.onSurface;
    return Container(
      constraints: const BoxConstraints(minWidth: 48),
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w900,
          color: color,
        ),
      ),
    );
  }
}

void _showVehicleLogDetails(BuildContext context, SuperadminVehicleLog log) {
  final binding = _mapOverlayBinding(context);
  if (binding == null) return;
  showDialog<void>(
    context: context,
    builder: (context) => _ScopedMapOverlay(
      owner: binding.$1,
      container: binding.$2,
      child: _VehicleLogDetailsDialog(log: log),
    ),
  );
}

class _VehicleLogDetailsDialog extends StatefulWidget {
  const _VehicleLogDetailsDialog({required this.log});

  final SuperadminVehicleLog log;

  @override
  State<_VehicleLogDetailsDialog> createState() =>
      _VehicleLogDetailsDialogState();
}

enum _LogField { packet, attributes }

class _VehicleLogDetailsDialogState extends State<_VehicleLogDetailsDialog> {
  // The pinned shortcut and the section buttons copy exactly the same text,
  // including the part outside the code block's scroll viewport.
  late final _values = <_LogField, String>{
    if (widget.log.rawPacket.trim().isNotEmpty)
      _LogField.packet: widget.log.rawPacket,
    if (widget.log.attributes != null)
      _LogField.attributes: widget.log.attributes is String
          ? widget.log.attributes as String
          : _formatVehicleLogJson(widget.log.attributes),
  }..removeWhere((_, value) => value.trim().isEmpty);

  _LogField? _copied;
  bool _failed = false;
  Timer? _reset;

  @override
  void dispose() {
    _reset?.cancel();
    super.dispose();
  }

  Future<void> _copy(_LogField field) async {
    var failed = false;
    try {
      await Clipboard.setData(ClipboardData(text: _values[field]!));
    } on PlatformException {
      failed = true;
    } on MissingPluginException {
      failed = true;
    }
    if (!mounted) return;
    _reset?.cancel();
    setState(() {
      _copied = failed ? null : field;
      _failed = failed;
    });
    _reset = Timer(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _copied = null;
          _failed = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final labels = {
      _LogField.packet: context.mobileText('Raw packet'),
      _LogField.attributes: context.mobileText('Attributes'),
    };
    final copy = context.mobileText('Copy');
    final copyIcon = Icon(
        _copied == null ? Icons.copy_rounded : Icons.check_rounded,
        size: 19);
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      backgroundColor: scheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520, maxHeight: 620),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 6, 6, 4),
              child: Row(
                children: [
                  Expanded(
                    child: Semantics(
                      liveRegion: true,
                      child: Text(
                        _failed
                            ? '$copy · ${context.mobileText('Failed')}'
                            : _copied == null
                                ? context.mobileText('Telemetry log')
                                : '${labels[_copied]} · ${context.mobileText('Copied')}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: _failed ? scheme.error : scheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  if (_values.length > 1)
                    PopupMenuButton<_LogField>(
                      key: const ValueKey('log-copy-menu'),
                      tooltip: copy,
                      icon: copyIcon,
                      onSelected: _copy,
                      itemBuilder: (_) => [
                        for (final field in _values.keys)
                          PopupMenuItem(
                              value: field, child: Text(labels[field]!)),
                      ],
                    )
                  else if (_values.isNotEmpty)
                    IconButton(
                      key: const ValueKey('log-copy-single'),
                      tooltip: '$copy ${labels[_values.keys.single]}',
                      icon: copyIcon,
                      onPressed: () => _copy(_values.keys.single),
                    ),
                  IconButton(
                    tooltip: context.widgetL10n.close,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                children: [
                  _VehicleLogDetailGrid(log: widget.log),
                  for (final field in _values.keys)
                    _VehicleLogCodeBlock(
                      title: labels[field]!,
                      value: _values[field]!,
                      trailing: IconButton(
                        key: ValueKey('log-copy-${field.name}'),
                        tooltip: '$copy ${labels[field]}',
                        icon: Icon(
                            _copied == field
                                ? Icons.check_rounded
                                : Icons.copy_rounded,
                            size: 18),
                        onPressed: () => _copy(field),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: OpenVtsButton(
                label: context.mobileText('Close'),
                onPressed: () => Navigator.of(context).pop(),
                height: 40,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VehicleLogDetailGrid extends ConsumerWidget {
  const _VehicleLogDetailGrid({required this.log});

  final SuperadminVehicleLog log;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final unitFormatter = ref.watch(unitFormatterProvider);
    final dateFormatter = ref.watch(appDateFormatterProvider);
    final rows = <({String label, String value})>[
      (
        label: context.mobileText('Source'),
        value: log.source == SuperadminVehicleLogSource.live
            ? 'Socket'
            : 'Database',
      ),
      (label: 'IMEI', value: log.imei.isEmpty ? '--' : log.imei),
      (
        label: context.mobileText('Server time'),
        value: _formatVehicleLogDateTime(log.serverTime, dateFormatter),
      ),
      (
        label: context.mobileText('Device time'),
        value: _formatVehicleLogDateTime(log.deviceTime, dateFormatter),
      ),
      (
        label: context.mobileText('Packet type'),
        value: log.packetType.isEmpty ? '--' : log.packetType,
      ),
      (
        label: context.mobileText('Protocol'),
        value: log.protocol.isEmpty ? '--' : log.protocol,
      ),
      (
        label: context.mobileText('Speed'),
        value: _formatVehicleLogSpeed(
          log.speedKph,
          unitFormatter: unitFormatter,
        ),
      ),
      (
        label: context.mobileText('Ignition'),
        value: _formatVehicleLogBool(log.ignition),
      ),
      (label: 'ACC', value: _formatVehicleLogBool(log.acc)),
      (
        label: context.mobileText('Latitude'),
        value: _formatVehicleLogCoordinate(log.latitude),
      ),
      (
        label: context.mobileText('Longitude'),
        value: _formatVehicleLogCoordinate(log.longitude),
      ),
      (
        label: context.mobileText('Altitude'),
        value: log.altitude == null
            ? '--'
            : '${_formatVehicleMetricNumber(log.altitude!, 0)} m',
      ),
      (
        label: context.mobileText('Satellites'),
        value: log.satellites?.toString() ?? '--',
      ),
      (
        label: context.mobileText('Valid'),
        value: _formatVehicleLogBool(
          log.valid,
          trueLabel: 'Yes',
          falseLabel: 'No',
        ),
      ),
      (
        label: context.mobileText('Course'),
        value: log.course == null
            ? '--'
            : '${_formatVehicleMetricNumber(log.course!, 0)} deg',
      ),
      (
        label: context.mobileText('Distance'),
        value: _formatVehicleMetricDistance(
          null,
          fallback: log.distance,
          fractionDigits: 3,
          unitFormatter: unitFormatter,
        ),
      ),
      (
        label: context.mobileText('Odometer'),
        value: _formatVehicleMetricDistance(
          null,
          fallback: log.odometer,
          fractionDigits: 1,
          unitFormatter: unitFormatter,
        ),
      ),
      (
        label: context.mobileText('Engine hours'),
        value: _formatVehicleEngineHoursValue(log.engineHours),
      ),
      (
        label: context.mobileText('Total engine hours'),
        value: _formatVehicleEngineHoursValue(log.totalEngineHours),
      ),
      (
        label: context.mobileText('Created'),
        value: _formatVehicleLogDateTime(log.createdAt, dateFormatter),
      ),
    ];

    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        children: [
          for (var index = 0; index < rows.length; index++)
            _VehicleLogDetailRow(
              label: rows[index].label,
              value: rows[index].value,
              showDivider: index != rows.length - 1,
            ),
        ],
      ),
    );
  }
}

class _VehicleLogDetailRow extends StatelessWidget {
  const _VehicleLogDetailRow({
    required this.label,
    required this.value,
    required this.showDivider,
  });

  final String label;
  final String value;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: showDivider
            ? Border(bottom: BorderSide(color: scheme.outlineVariant))
            : null,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 120,
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: SelectableText(
                value,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: scheme.onSurface,
                  height: 1.25,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VehicleLogCodeBlock extends StatelessWidget {
  const _VehicleLogCodeBlock(
      {required this.title, required this.value, this.trailing});
  final Widget? trailing;

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final heading = Text(title,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w900,
          color: scheme.onSurface,
        ));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (trailing != null)
          Row(children: [Expanded(child: heading), trailing!])
        else ...[heading, const SizedBox(height: 6)],
        Container(
          width: double.infinity,
          constraints: const BoxConstraints(maxHeight: 180),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF0F0F0F),
            borderRadius: BorderRadius.circular(12),
          ),
          child: SingleChildScrollView(
            child: SelectableText(
              value,
              style: const TextStyle(
                fontSize: 10,
                height: 1.35,
                color: Colors.white,
                fontFamily: 'monospace',
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _VehicleEventsTab extends ConsumerStatefulWidget {
  const _VehicleEventsTab({required this.vehicle, required this.isActive});

  final VehicleSummary vehicle;
  final bool isActive;

  @override
  ConsumerState<_VehicleEventsTab> createState() => _VehicleEventsTabState();
}

class _VehicleEventsTabState extends ConsumerState<_VehicleEventsTab> {
  static const int _pageSize = 50;
  static const int _maxRows = 300;

  final _scrollController = ScrollController();
  var _apiEvents = const <AppNotification>[];
  var _liveEvents = const <AppNotification>[];
  String? _nextCursor;
  bool _loadingInitial = false;
  bool _loadingOlder = false;
  bool _socketConnected = false;
  String? _errorMessage;
  String? _socketErrorMessage;
  SocketConnection? _socketConnection;
  String? _socketImei;
  int _requestGeneration = 0;
  int _socketGeneration = 0;

  String get _imei => widget.vehicle.imei.trim();

  List<AppNotification> get _visibleEvents {
    return mergeSuperadminVehicleEvents(
      current: _apiEvents,
      incoming: _liveEvents,
      imei: _imei,
      cap: _maxRows,
      incomingFirst: true,
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.isActive) {
        _activate();
      }
    });
  }

  @override
  void didUpdateWidget(covariant _VehicleEventsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldImei = oldWidget.vehicle.imei.trim();
    final currentImei = _imei;

    if (oldImei != currentImei) {
      _resetForVehicle();
    }

    if (widget.isActive && (!oldWidget.isActive || oldImei != currentImei)) {
      _activate();
    } else if (!widget.isActive && oldWidget.isActive) {
      _disconnectSocket();
    }
  }

  @override
  void dispose() {
    _requestGeneration += 1;
    _disconnectSocket(updateState: false);
    _scrollController.dispose();
    super.dispose();
  }

  void _resetForVehicle() {
    _requestGeneration += 1;
    _disconnectSocket(updateState: false);
    setState(() {
      _apiEvents = const <AppNotification>[];
      _liveEvents = const <AppNotification>[];
      _nextCursor = null;
      _loadingInitial = false;
      _loadingOlder = false;
      _errorMessage = null;
      _socketErrorMessage = null;
      _socketConnected = false;
    });
  }

  void _activate() {
    final imei = _imei;
    if (imei.isEmpty) {
      return;
    }

    if (_apiEvents.isEmpty && !_loadingInitial) {
      unawaited(_loadInitialEvents());
    }
    unawaited(_ensureSocketConnection());
  }

  Future<void> _loadInitialEvents() async {
    final imei = _imei;
    if (imei.isEmpty || _loadingInitial) {
      return;
    }

    final generation = ++_requestGeneration;
    setState(() {
      _loadingInitial = true;
      _errorMessage = null;
    });

    try {
      final page = await ref
          .read(liveMapVehicleControllerProvider)
          .getVehicleEventsByImei(imei, limit: _pageSize);
      if (!mounted || generation != _requestGeneration || _imei != imei) {
        return;
      }

      setState(() {
        _apiEvents = mergeSuperadminVehicleEvents(
          current: const <AppNotification>[],
          incoming: page.items,
          imei: imei,
          cap: _maxRows,
        );
        _nextCursor = page.nextCursor;
        _loadingInitial = false;
      });
    } catch (error) {
      if (!mounted || generation != _requestGeneration) {
        return;
      }

      setState(() {
        _loadingInitial = false;
        _errorMessage = _formatVehicleLogError(error);
      });
    }
  }

  Future<void> _loadOlderEvents() async {
    final imei = _imei;
    final cursor = _nextCursor?.trim() ?? '';
    if (imei.isEmpty || cursor.isEmpty || _loadingOlder) {
      return;
    }

    final generation = _requestGeneration;
    setState(() {
      _loadingOlder = true;
      _errorMessage = null;
    });

    try {
      final page = await ref
          .read(liveMapVehicleControllerProvider)
          .getVehicleEventsByImei(imei, limit: _pageSize, beforeId: cursor);
      if (!mounted || generation != _requestGeneration || _imei != imei) {
        return;
      }

      setState(() {
        _apiEvents = mergeSuperadminVehicleEvents(
          current: _apiEvents,
          incoming: page.items,
          imei: imei,
          cap: _maxRows,
          incomingFirst: false,
        );
        _nextCursor = page.nextCursor;
        _loadingOlder = false;
      });
    } catch (error) {
      if (!mounted || generation != _requestGeneration) {
        return;
      }

      setState(() {
        _loadingOlder = false;
        _errorMessage = _formatVehicleLogError(error);
      });
    }
  }

  Future<void> _ensureSocketConnection() async {
    final imei = _imei;
    if (imei.isEmpty || !widget.isActive) {
      return;
    }
    if (_socketConnection != null && _socketImei == imei) {
      return;
    }

    _disconnectSocket(updateState: false);
    final generation = ++_socketGeneration;

    try {
      final connection = await ref
          .read(liveMapSocketControllerProvider)
          .connectNotifications();
      if (!mounted ||
          generation != _socketGeneration ||
          !widget.isActive ||
          _imei != imei) {
        connection.disconnect();
        return;
      }

      _socketConnection = connection;
      _socketImei = imei;
      connection.onConnect(() => _handleSocketConnected(imei));
      connection.onDisconnect((_) => _handleSocketDisconnected(imei));
      connection.onError((error) => _handleSocketError(imei, error));
      connection.on('notif:new', _handleNotificationNew);

      if (connection.isConnected) {
        _handleSocketConnected(imei);
      }
    } catch (error) {
      if (!mounted || generation != _socketGeneration) {
        return;
      }

      setState(() {
        _socketConnected = false;
        _socketErrorMessage = _formatVehicleLogError(error);
      });
    }
  }

  void _disconnectSocket({bool updateState = true}) {
    _socketGeneration += 1;
    final connection = _socketConnection;
    _socketConnection = null;
    _socketImei = null;
    connection?.disconnect();

    if (updateState && mounted) {
      setState(() {
        _socketConnected = false;
      });
    } else {
      _socketConnected = false;
    }
  }

  void _handleSocketConnected(String imei) {
    if (!mounted || _socketImei != imei || _imei != imei) {
      return;
    }

    _socketConnection?.emit('notif:subscribe', <String, dynamic>{
      'imeis': <String>[imei],
    });
    setState(() {
      _socketConnected = true;
      _socketErrorMessage = null;
    });
  }

  void _handleSocketDisconnected(String imei) {
    if (!mounted || _socketImei != imei) {
      return;
    }

    setState(() {
      _socketConnected = false;
    });
  }

  void _handleSocketError(String imei, dynamic error) {
    if (!mounted || _socketImei != imei) {
      return;
    }

    setState(() {
      _socketErrorMessage = _formatVehicleLogError(error);
    });
  }

  void _handleNotificationNew(dynamic data) {
    final imei = _imei;
    if (imei.isEmpty) {
      return;
    }

    final event = ref
        .read(liveMapVehicleControllerProvider)
        .parseVehicleEventPayload(data, imei: imei);
    if (event == null || (event.vehicleImei?.trim() ?? '') != imei) {
      return;
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _liveEvents = mergeSuperadminVehicleEvents(
        current: _liveEvents,
        incoming: <AppNotification>[event],
        imei: imei,
        cap: _maxRows,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final imei = _imei;
    if (imei.isEmpty) {
      return _VehicleDrawerPlaceholderTab(
        icon: Icons.event_note_rounded,
        title: context.mobileText('Events unavailable'),
        message: context.mobileText('Vehicle IMEI is required to load events.'),
      );
    }

    final events = _visibleEvents;
    return _VehicleActivityList(
      controller: _scrollController,
      connected: _socketConnected,
      countLabel: context.mobileText('{value1} events', {
        'value1': events.length.toString(),
      }),
      loading: _loadingInitial,
      loadingOlder: _loadingOlder,
      loadOlder:
          _nextCursor == null ? null : () => unawaited(_loadOlderEvents()),
      error: _errorMessage ?? _socketErrorMessage,
      retry:
          _errorMessage == null ? null : () => unawaited(_loadInitialEvents()),
      emptyState: _DrawerEmptyState(
        icon: Icons.event_note_rounded,
        title: context.mobileText('No events yet'),
        message: context.mobileText(
          'Vehicle events will appear here.',
        ),
      ),
      itemCount: events.length,
      itemBuilder: (context, index) => _VehicleEventListRow(
        event: events[index],
        onTap: () => _showVehicleEventDetails(context, events[index]),
      ),
    );
  }
}

_AlertVisuals _resolveAlertVisuals(AppNotification alert) {
  final key = [
    alert.severity,
    alert.category,
    alert.title,
  ].whereType<String>().join(' ').toLowerCase();

  if (key.contains('critical') ||
      key.contains('warning') ||
      key.contains('overspeed') ||
      key.contains('alarm')) {
    return const _AlertVisuals(
      icon: Icons.warning_amber_rounded,
      iconColor: Color(0xFFDA8A00),
      dotColor: Color(0xFFF2A11B),
      backgroundColor: Color(0xFFFFF4E3),
    );
  }

  return const _AlertVisuals(
    icon: Icons.info_outline_rounded,
    iconColor: Color(0xFF4B84FF),
    dotColor: Color(0xFF4B84FF),
    backgroundColor: Color(0xFFEAF1FF),
  );
}

class _AlertVisuals {
  const _AlertVisuals({
    required this.icon,
    required this.iconColor,
    required this.dotColor,
    required this.backgroundColor,
  });

  final IconData icon;
  final Color iconColor;
  final Color dotColor;
  final Color backgroundColor;
}

class _VehicleEventListRow extends ConsumerWidget {
  const _VehicleEventListRow({required this.event, required this.onTap});

  final AppNotification event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formatter = ref.watch(appDateFormatterProvider);
    final visuals = _resolveAlertVisuals(event);
    final title = _vehicleEventTitle(event);
    final severity = _vehicleEventSeverity(event);
    final scheme = Theme.of(context).colorScheme;

    return Material(
      color: scheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: visuals.backgroundColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(visuals.icon, size: 16, color: visuals.iconColor),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                              color: scheme.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            _formatVehicleEventTime(event.createdAt, formatter),
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: scheme.onSurfaceVariant.withValues(
                                alpha: 0.7,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Flexible(
                          child: _VehicleEventSeverityPill(
                            label: severity,
                            color: visuals.dotColor,
                          ),
                        ),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            event.message.trim().isEmpty
                                ? context.mobileText('OpenVTS event')
                                : event.message.trim(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VehicleEventSeverityPill extends StatelessWidget {
  const _VehicleEventSeverityPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      constraints: const BoxConstraints(minWidth: 52),
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w900,
          color: color,
        ),
      ),
    );
  }
}

void _showVehicleEventDetails(BuildContext context, AppNotification event) {
  final binding = _mapOverlayBinding(context);
  if (binding == null) return;
  showDialog<void>(
    context: context,
    builder: (context) => _ScopedMapOverlay(
      owner: binding.$1,
      container: binding.$2,
      child: _VehicleEventDetailsDialog(event: event),
    ),
  );
}

class _VehicleEventDetailsDialog extends StatelessWidget {
  const _VehicleEventDetailsDialog({required this.event});

  final AppNotification event;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final metadataText =
        event.metadata.isEmpty ? null : _formatVehicleLogJson(event.metadata);
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      backgroundColor: scheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520, maxHeight: 620),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      context.mobileText('Vehicle event'),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: scheme.onSurface,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    visualDensity: VisualDensity.compact,
                    splashRadius: 18,
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                children: [
                  _VehicleEventDetailGrid(event: event),
                  if (metadataText != null) ...[
                    const SizedBox(height: 12),
                    _VehicleLogCodeBlock(
                      title: context.mobileText('Metadata'),
                      value: metadataText,
                    ),
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: OpenVtsButton(
                label: context.mobileText('Close'),
                onPressed: () => Navigator.of(context).pop(),
                height: 40,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VehicleEventDetailGrid extends ConsumerWidget {
  const _VehicleEventDetailGrid({required this.event});

  final AppNotification event;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dateFormatter = ref.watch(appDateFormatterProvider);
    final rows = <({String label, String value})>[
      (label: context.mobileText('Title'), value: event.title.trim()),
      (
        label: context.mobileText('Category'),
        value: event.category?.trim() ?? '--',
      ),
      (
        label: context.mobileText('Severity'),
        value: event.severity?.trim() ?? '--',
      ),
      (label: context.mobileText('Message'), value: event.message.trim()),
      (label: 'IMEI', value: event.vehicleImei?.trim() ?? '--'),
      (
        label: context.mobileText('Context'),
        value: event.contextLabel?.trim() ?? '--',
      ),
      (
        label: context.mobileText('Created'),
        value: _formatVehicleEventDateTime(event.createdAt, dateFormatter),
      ),
      (label: context.mobileText('Read'), value: event.isRead ? 'Yes' : 'No'),
      (label: 'ID', value: event.id > 0 ? event.id.toString() : '--'),
      (
        label: context.mobileText('Event ID'),
        value: event.eventId == null ? '--' : event.eventId.toString(),
      ),
      (
        label: context.mobileText('Log ID'),
        value: event.logId == null ? '--' : event.logId.toString(),
      ),
      (
        label: context.mobileText('Dedupe'),
        value: event.dedupeKey?.trim().isEmpty ?? true
            ? event.dedupeIdentity
            : event.dedupeKey!.trim(),
      ),
    ];

    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black.withValues(alpha: 0.06)),
      ),
      child: Column(
        children: [
          for (var index = 0; index < rows.length; index++)
            _VehicleLogDetailRow(
              label: rows[index].label,
              value: rows[index].value.isEmpty ? '--' : rows[index].value,
              showDivider: index != rows.length - 1,
            ),
        ],
      ),
    );
  }
}

class _VehicleSensorsTab extends ConsumerStatefulWidget {
  const _VehicleSensorsTab({required this.vehicle, required this.isActive});

  final VehicleSummary vehicle;
  final bool isActive;

  @override
  ConsumerState<_VehicleSensorsTab> createState() => _VehicleSensorsTabState();
}

class _VehicleSensorsTabState extends ConsumerState<_VehicleSensorsTab> {
  final _scrollController = ScrollController();
  var _sensors = const <SuperadminVehicleSensor>[];
  SuperadminVehicleSensorTelemetryMeta? _telemetryMeta;
  int _totalCount = 0;
  bool _truncated = false;
  bool _loading = false;
  bool _hasLoaded = false;
  String? _errorMessage;
  int _requestGeneration = 0;

  String get _imei => widget.vehicle.imei.trim();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.isActive) {
        _activate();
      }
    });
  }

  @override
  void didUpdateWidget(covariant _VehicleSensorsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldImei = oldWidget.vehicle.imei.trim();
    final currentImei = _imei;

    if (oldImei != currentImei) {
      _resetForVehicle();
    }

    if (widget.isActive && (!oldWidget.isActive || oldImei != currentImei)) {
      _activate();
    } else if (widget.isActive && _sensors.isNotEmpty) {
      _applyLiveTelemetryValues();
    }
  }

  @override
  void dispose() {
    _requestGeneration += 1;
    _scrollController.dispose();
    super.dispose();
  }

  void _resetForVehicle() {
    _requestGeneration += 1;
    setState(() {
      _sensors = const <SuperadminVehicleSensor>[];
      _telemetryMeta = null;
      _totalCount = 0;
      _truncated = false;
      _loading = false;
      _hasLoaded = false;
      _errorMessage = null;
    });
  }

  void _activate() {
    if (_imei.isEmpty || _loading) {
      return;
    }

    if (!_hasLoaded) {
      unawaited(_loadSensors());
      return;
    }

    _applyLiveTelemetryValues();
  }

  Future<void> _loadSensors() async {
    final imei = _imei;
    if (imei.isEmpty || _loading) {
      return;
    }

    final generation = ++_requestGeneration;
    setState(() {
      _loading = true;
      _errorMessage = null;
    });

    try {
      final page = await ref
          .read(liveMapVehicleControllerProvider)
          .getVehicleSensorsByImei(imei);
      if (!mounted || generation != _requestGeneration || _imei != imei) {
        return;
      }

      final sensors = updateSuperadminVehicleSensorsWithTelemetry(
        sensors: page.items,
        telemetry: _vehicleSensorTelemetryValues(widget.vehicle),
        updatedAt: _vehicleSensorTelemetryUpdatedAt(widget.vehicle),
      );

      setState(() {
        _sensors = sensors;
        _telemetryMeta = page.telemetryMeta;
        _totalCount = page.totalCount;
        _truncated = page.truncated;
        _loading = false;
        _hasLoaded = true;
      });
    } catch (error) {
      if (!mounted || generation != _requestGeneration) {
        return;
      }

      setState(() {
        _loading = false;
        _hasLoaded = true;
        _errorMessage = _formatVehicleLogError(error);
      });
    }
  }

  void _applyLiveTelemetryValues() {
    if (_sensors.isEmpty) {
      return;
    }

    final updatedSensors = updateSuperadminVehicleSensorsWithTelemetry(
      sensors: _sensors,
      telemetry: _vehicleSensorTelemetryValues(widget.vehicle),
      updatedAt: _vehicleSensorTelemetryUpdatedAt(widget.vehicle),
    );
    if (identical(updatedSensors, _sensors) || !mounted) {
      return;
    }

    setState(() {
      _sensors = updatedSensors;
    });
  }

  @override
  Widget build(BuildContext context) {
    final imei = _imei;
    if (imei.isEmpty) {
      return _VehicleDrawerPlaceholderTab(
        icon: Icons.sensors_rounded,
        title: context.mobileText('Sensors unavailable'),
        message: context.mobileText(
          'Vehicle IMEI is required to load sensors.',
        ),
      );
    }

    if (_loading && _sensors.isEmpty) {
      return const Center(
        child: SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(strokeWidth: 2.4),
        ),
      );
    }

    if (_errorMessage != null && _sensors.isEmpty) {
      return SingleChildScrollView(
        primary: false,
        padding: const EdgeInsets.all(12),
        child: _VehicleDetailsNotice(
          message: _errorMessage!,
          icon: Icons.error_outline_rounded,
          onRetry: () {
            setState(() {
              _hasLoaded = false;
            });
            unawaited(_loadSensors());
          },
        ),
      );
    }

    if (_hasLoaded && _sensors.isEmpty) {
      final vehicleId = widget.vehicle.id.trim();
      final role = ref.read(currentLiveMapConfigProvider).role;
      final session = ref.read(authControllerProvider).user;
      final sessionRole = session?.role;
      final detailsPath = int.tryParse(vehicleId) == null ||
              sessionRole == null ||
              session?.access.canFeature(sessionRole, 'vehicles') != true
          ? null
          : switch ((role, sessionRole)) {
              (LiveMapRole.admin, UserRole.admin) =>
                RoutePaths.adminVehicleDetailsPath(vehicleId),
              (LiveMapRole.user, UserRole.user) =>
                RoutePaths.userVehicleDetailsPath(vehicleId),
              _ => null,
            };
      return _VehicleDrawerPlaceholderTab(
        icon: Icons.sensors_rounded,
        title: context.mobileText('No sensors configured for this vehicle.'),
        message: '',
        actionLabel:
            detailsPath == null ? null : context.mobileText('Configure Sensor'),
        onAction: detailsPath == null
            ? null
            : () => context.push('$detailsPath?tab=sensors'),
      );
    }

    final countLabel = _truncated && _totalCount > _sensors.length
        ? '${_sensors.length}/$_totalCount sensors'
        : '${_sensors.length} sensors';
    final telemetryTime = _telemetryMeta?.serverTime ??
        _vehicleSensorTelemetryUpdatedAt(widget.vehicle);

    final scheme = Theme.of(context).colorScheme;
    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  context.mobileText('Sensors'),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    color: scheme.onSurface,
                  ),
                ),
                Text(
                  countLabel,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                if (_loading)
                  const SizedBox.square(
                    dimension: 14,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                else if (telemetryTime != null)
                  Text(
                    _formatVehicleSensorUpdatedAt(
                      telemetryTime,
                      ref.watch(appDateFormatterProvider),
                    ),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (_errorMessage != null)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 6),
              child: _VehicleDetailsNotice(
                message: _errorMessage!,
                icon: Icons.error_outline_rounded,
              ),
            ),
          ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(10, 0, 10, 14),
          sliver: SliverList.separated(
            itemCount: _sensors.length,
            separatorBuilder: (_, __) => const SizedBox(height: 6),
            itemBuilder: (context, index) =>
                _VehicleSensorCard(sensor: _sensors[index]),
          ),
        ),
      ],
    );
  }
}

class _VehicleSensorCard extends ConsumerWidget {
  const _VehicleSensorCard({required this.sensor});

  final SuperadminVehicleSensor sensor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final formatter = ref.watch(appDateFormatterProvider);
    final source = sensor.sourceExpression;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sensor.displayName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          color: scheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        sensor.displayType,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _VehicleSensorStatusPill(label: sensor.displayStatus),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 4,
              crossAxisAlignment: WrapCrossAlignment.end,
              children: [
                Text(
                  sensor.displayValue,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    color: scheme.onSurface,
                  ),
                ),
                if (sensor.unit?.trim().isNotEmpty ?? false)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Text(
                      sensor.unit!.trim(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
              ],
            ),
            if (source != null || sensor.lastUpdated != null) ...[
              const SizedBox(height: 8),
              if (source != null)
                Text(
                  source,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              if (sensor.lastUpdated != null) ...[
                if (source != null) const SizedBox(height: 3),
                Text(
                  _formatVehicleSensorUpdatedAt(sensor.lastUpdated!, formatter),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurfaceVariant.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _VehicleSensorStatusPill extends StatelessWidget {
  const _VehicleSensorStatusPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      constraints: const BoxConstraints(minWidth: 46, maxWidth: 90),
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w900,
          color: scheme.onSurface,
        ),
      ),
    );
  }
}

class _VehicleCommandsTab extends ConsumerStatefulWidget {
  const _VehicleCommandsTab({
    required this.vehicle,
    required this.fallbackImei,
    required this.isActive,
  });

  final VehicleSummary vehicle;
  final String fallbackImei;
  final bool isActive;

  @override
  ConsumerState<_VehicleCommandsTab> createState() =>
      _VehicleCommandsTabState();
}

class _VehicleCommandsTabState extends ConsumerState<_VehicleCommandsTab> {
  static const int _historyLimit = 50;
  static const int _maxHistoryRows = 120;
  static const int _maxPayloadLength = 500;
  static const Duration _pollFastInterval = Duration(seconds: 2);
  static const Duration _pollPreSentInterval = Duration(seconds: 5);
  static const Duration _pollPostSentInterval = Duration(seconds: 8);
  static const Duration _pollFastCutoff = Duration(seconds: 6);
  static const Duration _activeCommandHistoryRefreshInterval = Duration(
    seconds: 6,
  );
  static const Duration _pollTimeout = Duration(seconds: 90);

  final _commandController = TextEditingController();
  final _historyScrollController = ScrollController();

  var _commandChoices = const <LiveMapCommandTypeChoice>[];
  var _systemVariables = const <SuperadminSystemVariable>[];
  var _apiHistory = const <SuperadminVehicleCommandEntry>[];
  var _localHistory = const <SuperadminVehicleCommandEntry>[];
  String? _selectedCommandKey;
  String? _nextCursorId;
  bool _catalogLoaded = false;
  bool _historyLoaded = false;
  bool _loadingCatalog = false;
  bool _loadingHistory = false;
  bool _loadingOlder = false;
  bool _sending = false;
  bool _commandsUnavailable = false;
  String? _catalogError;
  String? _historyError;
  String? _sendMessage;
  String? _sendError;
  String? _pollingCmdId;
  String? _pollingStatus;
  bool _pollFrontendTimedOut = false;
  bool _pollSentObserved = false;
  bool _pendingCommandHistoryRefresh = false;
  DateTime? _pollStartedAt;
  DateTime? _lastActiveCommandHistoryRefreshAt;
  Timer? _pollTimer;
  Timer? _activeCommandHistoryRefreshTimer;
  int _catalogRequestGeneration = 0;
  int _historyRequestGeneration = 0;
  int _pollGeneration = 0;

  String get _imei => _commandImeiFor(widget.vehicle, widget.fallbackImei);

  LiveMapRoleConfig get _roleConfig => ref.read(currentLiveMapConfigProvider);

  bool get _isBulkVehicleIdMode =>
      _roleConfig.commandSendMode == LiveMapCommandSendMode.bulkByVehicleId;

  /// User-role bulk-send flow requires a numeric backend vehicleId. When the
  /// selected vehicle's id is missing or non-numeric we disable the send
  /// button and surface the spec-mandated message.
  String? get _vehicleIdRequirementMessage {
    if (!_isBulkVehicleIdMode) return null;
    final id = widget.vehicle.id.trim();
    if (id.isEmpty || int.tryParse(id) == null) {
      return 'Vehicle ID is required to send commands.';
    }
    return null;
  }

  String get _localRequestedByRole => _roleConfig.role.name.toUpperCase();

  String get _localCommandSource => 'flutter.${_roleConfig.role.name}.map';

  bool get _canSend {
    final text = _commandController.text.trim();
    if (text.isEmpty ||
        text.length > _maxPayloadLength ||
        _extractCommandVariables(text).isNotEmpty ||
        _sending) {
      return false;
    }
    if (_selectedCommandKey == null ||
        !_commandChoices.any((choice) =>
            choice.key == _selectedCommandKey && choice.command != null)) {
      return false;
    }
    if (_isBulkVehicleIdMode) {
      return _vehicleIdRequirementMessage == null;
    }
    return _imei.isNotEmpty;
  }

  List<SuperadminVehicleCommandEntry> get _visibleHistory {
    final rows = <SuperadminVehicleCommandEntry>[];
    final seen = <String>{};

    void addRow(SuperadminVehicleCommandEntry row) {
      final key = row.identity;
      if (seen.add(key)) {
        rows.add(row);
      }
    }

    for (final row in _localHistory) {
      addRow(row);
    }
    for (final row in _apiHistory) {
      addRow(row);
    }

    rows.sort((left, right) {
      final leftMs = left.displayTime?.toUtc().millisecondsSinceEpoch ?? 0;
      final rightMs = right.displayTime?.toUtc().millisecondsSinceEpoch ?? 0;
      final timeComparison = rightMs.compareTo(leftMs);
      if (timeComparison != 0) {
        return timeComparison;
      }

      return right.identity.compareTo(left.identity);
    });

    if (rows.length <= _maxHistoryRows) {
      return rows;
    }

    return rows.take(_maxHistoryRows).toList(growable: false);
  }

  @override
  void initState() {
    super.initState();
    _commandController.addListener(_handleCommandTextChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.isActive) {
        _activate();
      }
    });
  }

  @override
  void didUpdateWidget(covariant _VehicleCommandsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldImei = _commandImeiFor(oldWidget.vehicle, oldWidget.fallbackImei);
    final currentImei = _imei;
    final oldDeviceTypeId = oldWidget.vehicle.deviceTypeId;
    final currentDeviceTypeId = widget.vehicle.deviceTypeId;
    final commandTargetChanged =
        oldImei != currentImei || oldDeviceTypeId != currentDeviceTypeId;

    if (commandTargetChanged) {
      _resetForVehicle();
    }

    if (widget.isActive && (!oldWidget.isActive || commandTargetChanged)) {
      _activate();
    } else if (!widget.isActive && oldWidget.isActive) {
      _stopPolling(updateState: true);
      _pendingCommandHistoryRefresh = false;
    }
  }

  @override
  void dispose() {
    _catalogRequestGeneration += 1;
    _historyRequestGeneration += 1;
    _stopPolling(updateState: false);
    _commandController.removeListener(_handleCommandTextChanged);
    _commandController.dispose();
    _historyScrollController.dispose();
    super.dispose();
  }

  void _handleCommandTextChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _resetForVehicle() {
    _catalogRequestGeneration += 1;
    _historyRequestGeneration += 1;
    _stopPolling(updateState: false);
    _commandController.clear();
    setState(() {
      _commandChoices = const <LiveMapCommandTypeChoice>[];
      _systemVariables = const <SuperadminSystemVariable>[];
      _apiHistory = const <SuperadminVehicleCommandEntry>[];
      _localHistory = const <SuperadminVehicleCommandEntry>[];
      _selectedCommandKey = null;
      _nextCursorId = null;
      _catalogLoaded = false;
      _historyLoaded = false;
      _loadingCatalog = false;
      _loadingHistory = false;
      _loadingOlder = false;
      _sending = false;
      _catalogError = null;
      _historyError = null;
      _sendMessage = null;
      _sendError = null;
      _pollingCmdId = null;
      _pollingStatus = null;
      _pollFrontendTimedOut = false;
      _pendingCommandHistoryRefresh = false;
    });
  }

  void _activate() {
    final imei = _imei;
    if (imei.isNotEmpty && !_historyLoaded && !_loadingHistory) {
      unawaited(_loadHistory(refresh: true));
    }
    if (!_catalogLoaded && !_loadingCatalog) {
      unawaited(_loadCatalog());
    }
  }

  Future<void> _loadCatalog() async {
    if (_loadingCatalog) {
      return;
    }

    final generation = ++_catalogRequestGeneration;
    setState(() {
      _loadingCatalog = true;
      _catalogError = null;
    });

    try {
      final service = ref.read(liveMapVehicleControllerProvider);

      // Resolve the device type ID before issuing the catalogue request.
      //
      // Priority:
      //   1. widget.vehicle.deviceTypeId — set when the telemetry row carries
      //      device metadata (superadmin role; always preferred).
      //   2. liveMapVehicleDetailsProvider — fetched (or served from cache)
      //      asynchronously; carries the full device record including
      //      vehicle.device.type.id even when the telemetry stream omits it.
      final imei = _imei;
      int? resolvedDeviceTypeId = widget.vehicle.deviceTypeId;
      if (resolvedDeviceTypeId == null && imei.isNotEmpty) {
        // Try the sync cache first to avoid a round trip when the Details tab
        // has already loaded this vehicle.
        resolvedDeviceTypeId = ref
            .read(liveMapVehicleDetailsProvider(imei))
            .asData
            ?.value
            .deviceTypeId;

        // Cache miss — await the full fetch.
        if (resolvedDeviceTypeId == null) {
          final details = await ref.read(
            liveMapVehicleDetailsProvider(imei).future,
          );
          resolvedDeviceTypeId = details.deviceTypeId;
        }
      }

      if (!mounted || generation != _catalogRequestGeneration) {
        return;
      }

      if (resolvedDeviceTypeId == null) {
        setState(() {
          _commandChoices = const <LiveMapCommandTypeChoice>[];
          _selectedCommandKey = null;
          _loadingCatalog = false;
          _catalogLoaded = true;
          _catalogError =
              'Device model is unavailable. Commands cannot be selected.';
        });
        return;
      }

      final commands = await service.getCustomCommands(
        deviceTypeId: resolvedDeviceTypeId,
        activeOnly: true,
      );
      var variables = const <SuperadminSystemVariable>[];
      try {
        variables = await service.getSystemVariables();
      } catch (_) {
        variables = const <SuperadminSystemVariable>[];
      }
      if (!mounted || generation != _catalogRequestGeneration) {
        return;
      }

      final choices = liveMapCommandTypeChoices(
        commands,
        selectedDeviceTypeId: resolvedDeviceTypeId,
      );

      // Validate any previous selection — the new catalogue may have a
      // different set of stableKeys after a vehicle or device-type change.
      final previousKey = _selectedCommandKey;
      final previousStillValid = previousKey != null &&
          choices.any(
              (choice) => choice.key == previousKey && choice.command != null);

      setState(() {
        _commandChoices = choices;
        _systemVariables = variables;
        _loadingCatalog = false;
        _catalogLoaded = true;
        _catalogError = null;
        if (!previousStillValid) {
          _selectedCommandKey = null;
          _commandController.clear();
        }
      });
    } catch (error) {
      if (!mounted || generation != _catalogRequestGeneration) {
        return;
      }

      // Graceful disable when the role's command endpoints aren't deployed
      // (or the user lacks permission). The drawer keeps working; the
      // commands tab simply shows a friendly disabled notice with no retry.
      final isUnavailable = _isCommandsUnavailableError(error);
      setState(() {
        _loadingCatalog = false;
        _catalogLoaded = true;
        _commandsUnavailable = isUnavailable;
        _catalogError = isUnavailable
            ? 'Commands are not available for this account.'
            : _formatVehicleLogError(error);
      });
    }
  }

  static bool _isCommandsUnavailableError(Object error) {
    if (error is ApiException) {
      final code = error.statusCode;
      return code == 404 || code == 403;
    }
    if (error is StateError) {
      return true;
    }
    return false;
  }

  Future<void> _loadHistory({bool refresh = false}) async {
    final imei = _imei;
    final bulkMode = _isBulkVehicleIdMode;
    final vehicleId = widget.vehicle.id.trim();
    if (_loadingHistory) {
      return;
    }
    if (bulkMode) {
      if (vehicleId.isEmpty || int.tryParse(vehicleId) == null) {
        return;
      }
    } else if (imei.isEmpty) {
      return;
    }

    final generation = ++_historyRequestGeneration;
    setState(() {
      _loadingHistory = true;
      _historyError = null;
      if (refresh) {
        _nextCursorId = null;
      }
    });

    try {
      final service = ref.read(liveMapVehicleControllerProvider);
      final page = bulkMode
          ? await service.getCommandHistoryByVehicleId(
              vehicleId: vehicleId,
              limit: _historyLimit,
            )
          : await service.getCommandHistoryByImei(
              imei: imei,
              limit: _historyLimit,
            );
      if (!mounted ||
          generation != _historyRequestGeneration ||
          (!bulkMode && _imei != imei)) {
        return;
      }

      setState(() {
        _apiHistory = page.items;
        _nextCursorId = page.nextCursorId;
        _loadingHistory = false;
        _historyLoaded = true;
      });
      _drainPendingCommandHistoryRefresh();
    } catch (error) {
      if (!mounted || generation != _historyRequestGeneration) {
        return;
      }

      setState(() {
        _loadingHistory = false;
        _historyLoaded = true;
        _historyError = _formatVehicleLogError(error);
      });
      _drainPendingCommandHistoryRefresh();
    }
  }

  void _requestCommandHistoryRefresh({bool force = false}) {
    if (!mounted || !widget.isActive || _pollingCmdId == null) {
      return;
    }

    final now = DateTime.now();
    final lastRefresh = _lastActiveCommandHistoryRefreshAt;
    if (!force &&
        lastRefresh != null &&
        now.difference(lastRefresh) < _pollFastCutoff) {
      return;
    }

    _lastActiveCommandHistoryRefreshAt = now;
    if (_loadingHistory) {
      _pendingCommandHistoryRefresh = true;
      return;
    }

    unawaited(_loadHistory(refresh: true));
  }

  void _drainPendingCommandHistoryRefresh() {
    if (!_pendingCommandHistoryRefresh || !mounted || !widget.isActive) {
      return;
    }

    _pendingCommandHistoryRefresh = false;
    unawaited(_loadHistory(refresh: true));
  }

  Future<void> _loadOlderHistory() async {
    final imei = _imei;
    final bulkMode = _isBulkVehicleIdMode;
    final vehicleId = widget.vehicle.id.trim();
    final cursor = _nextCursorId?.trim() ?? '';
    if (cursor.isEmpty || _loadingOlder) {
      return;
    }
    if (bulkMode) {
      if (vehicleId.isEmpty || int.tryParse(vehicleId) == null) {
        return;
      }
    } else if (imei.isEmpty) {
      return;
    }

    final generation = _historyRequestGeneration;
    setState(() {
      _loadingOlder = true;
      _historyError = null;
    });

    try {
      final service = ref.read(liveMapVehicleControllerProvider);
      final page = bulkMode
          ? await service.getCommandHistoryByVehicleId(
              vehicleId: vehicleId,
              limit: _historyLimit,
              cursorId: cursor,
            )
          : await service.getCommandHistoryByImei(
              imei: imei,
              limit: _historyLimit,
              cursorId: cursor,
            );
      if (!mounted ||
          generation != _historyRequestGeneration ||
          (!bulkMode && _imei != imei)) {
        return;
      }

      setState(() {
        _apiHistory = _mergeVehicleCommandLists(
          current: _apiHistory,
          incoming: page.items,
        );
        _nextCursorId = page.nextCursorId;
        _loadingOlder = false;
      });
    } catch (error) {
      if (!mounted || generation != _historyRequestGeneration) {
        return;
      }

      setState(() {
        _loadingOlder = false;
        _historyError = _formatVehicleLogError(error);
      });
    }
  }

  void _selectCommand(LiveMapCommandTypeChoice choice) {
    final command = choice.command;
    final resolved = command == null
        ? ''
        : _resolveCommandTemplate(
            command.command,
            _commandDefaultValues(widget.vehicle, _systemVariables),
          );
    setState(() {
      _selectedCommandKey = choice.key;
      _commandController.text = resolved;
      _commandController.selection = TextSelection.collapsed(
        offset: _commandController.text.length,
      );
      _sendError = choice.isConflicted
          ? 'Multiple enabled commands are mapped to this device model and command type. Ask a superadmin to keep one active mapping.'
          : null;
    });
  }

  Future<void> _sendCommand() async {
    final imei = _imei;
    final command = _commandController.text.trim();
    final bulkMode = _isBulkVehicleIdMode;
    if (command.isEmpty || _sending) {
      return;
    }
    if (bulkMode) {
      final reason = _vehicleIdRequirementMessage;
      if (reason != null) {
        setState(() {
          _sendError = reason;
        });
        return;
      }
    } else if (imei.isEmpty) {
      return;
    }
    if (command.length > _maxPayloadLength) {
      setState(() {
        _sendError = 'Command must be $_maxPayloadLength characters or less.';
      });
      return;
    }

    final vehicleId = widget.vehicle.id.trim();
    final requestedAt = DateTime.now().toUtc();
    setState(() {
      _sending = true;
      _sendError = null;
      _sendMessage = null;
      _pollFrontendTimedOut = false;
    });

    try {
      final service = ref.read(liveMapVehicleControllerProvider);
      final response = bulkMode
          ? await service.sendBulkCommandForUserVehicles(
              vehicleIds: <String>[vehicleId],
              command: command,
            )
          : await service.sendCommandByImei(imei: imei, command: command);
      if (!mounted || (!bulkMode && _imei != imei)) {
        return;
      }

      final localRow = SuperadminVehicleCommandEntry(
        id: 'local-${requestedAt.microsecondsSinceEpoch}',
        cmdId: response.cmdId ?? '',
        imei: imei,
        command: command,
        status: response.localStatus,
        requestedByRole: _localRequestedByRole,
        source: _localCommandSource,
        queueId: response.queueId,
        connectedAtSend: response.connected,
        requestedAt: requestedAt,
        queuedAt: response.wasQueued ? requestedAt : null,
        sentAt: response.connected == true ? requestedAt : null,
      );

      setState(() {
        _sending = false;
        final queueId = response.queueId?.trim() ?? '';
        _sendMessage = response.wasQueued
            ? queueId.isEmpty
                ? 'Queued until device reconnects'
                : 'Queued until device reconnects ($queueId)'
            : 'Sent to device, waiting for response';
        _localHistory = _upsertVehicleCommandEntry(_localHistory, localRow);
      });

      final cmdId = response.cmdId?.trim() ?? '';
      if (cmdId.isNotEmpty) {
        _startPolling(cmdId);
        _requestCommandHistoryRefresh(force: true);
      } else {
        unawaited(_loadHistory(refresh: true));
      }
    } catch (error) {
      if (!mounted) {
        return;
      }

      final localRow = SuperadminVehicleCommandEntry(
        id: 'local-error-${requestedAt.microsecondsSinceEpoch}',
        cmdId: '',
        imei: imei,
        command: command,
        status: 'ERROR',
        requestedByRole: _localRequestedByRole,
        source: _localCommandSource,
        requestedAt: requestedAt,
        errorMessage: _formatVehicleLogError(error),
      );

      setState(() {
        _sending = false;
        _sendError = _formatVehicleLogError(error);
        _localHistory = _upsertVehicleCommandEntry(_localHistory, localRow);
      });
    }
  }

  void _startPolling(String cmdId) {
    _stopPolling(updateState: false);
    _pollGeneration += 1;
    _pollStartedAt = DateTime.now();
    _lastActiveCommandHistoryRefreshAt = _pollStartedAt;
    _pollSentObserved = false;
    _pendingCommandHistoryRefresh = false;
    setState(() {
      _pollingCmdId = cmdId;
      _pollingStatus = null;
      _pollFrontendTimedOut = false;
    });
    _schedulePoll(cmdId, _pollGeneration, _pollFastInterval);
    _startActiveCommandHistoryRefreshTimer();
  }

  void _schedulePoll(String cmdId, int generation, Duration delay) {
    _pollTimer?.cancel();
    _pollTimer = Timer(delay, () {
      unawaited(_pollCommandStatus(cmdId, generation));
    });
  }

  void _startActiveCommandHistoryRefreshTimer() {
    _activeCommandHistoryRefreshTimer?.cancel();
    _activeCommandHistoryRefreshTimer = Timer.periodic(
      _activeCommandHistoryRefreshInterval,
      (_) {
        if (!mounted || !widget.isActive || _pollingCmdId == null) {
          _activeCommandHistoryRefreshTimer?.cancel();
          _activeCommandHistoryRefreshTimer = null;
          return;
        }

        _requestCommandHistoryRefresh(force: true);
      },
    );
  }

  Future<void> _pollCommandStatus(String cmdId, int generation) async {
    if (!mounted || generation != _pollGeneration) {
      return;
    }

    final startedAt = _pollStartedAt;
    if (startedAt == null ||
        DateTime.now().difference(startedAt) > _pollTimeout) {
      _stopPolling(updateState: true, timedOut: true);
      return;
    }

    try {
      final status = await ref
          .read(liveMapVehicleControllerProvider)
          .getCommandStatus(cmdId);
      if (!mounted || generation != _pollGeneration) {
        return;
      }

      if (status != null) {
        final upperStatus = status.status.trim().toUpperCase();
        final sentObservedNow = upperStatus == 'SENT' && !_pollSentObserved;
        final deliveredObservedNow =
            upperStatus == 'DELIVERED' && !_pollSentObserved;

        _applyPolledStatus(cmdId, status);

        if (sentObservedNow || deliveredObservedNow) {
          _pollSentObserved = true;
        }
        if (sentObservedNow) {
          _requestCommandHistoryRefresh(force: true);
        }

        if (_isTerminalVehicleCommandStatus(upperStatus)) {
          _requestCommandHistoryRefresh(force: true);
          _stopPolling(updateState: true);
          return;
        }
      }
    } catch (_) {
      if (!mounted || generation != _pollGeneration) {
        return;
      }
    }

    final elapsed = DateTime.now().difference(startedAt);
    final nextDelay = _pollSentObserved
        ? _pollPostSentInterval
        : elapsed < _pollFastCutoff
            ? _pollFastInterval
            : _pollPreSentInterval;
    _schedulePoll(cmdId, generation, nextDelay);
  }

  void _applyPolledStatus(String cmdId, SuperadminVehicleCommandEntry status) {
    final normalizedCmdId = cmdId.trim();

    List<SuperadminVehicleCommandEntry> updateRows(
      List<SuperadminVehicleCommandEntry> rows,
    ) {
      var changed = false;
      final updated = rows.map((row) {
        if (row.cmdId.trim() != normalizedCmdId) {
          return row;
        }

        changed = true;
        return _mergeVehicleCommandEntry(row, status);
      }).toList(growable: false);

      if (changed) {
        return updated;
      }

      return rows;
    }

    final latestMessage = _vehicleCommandLatestStatusMessage(status);
    final isFailure = _isFailedVehicleCommandStatus(status.status);

    setState(() {
      _pollingStatus = status.status;
      _pollFrontendTimedOut = false;
      _sendError = isFailure ? latestMessage : null;
      _sendMessage = isFailure ? null : latestMessage;
      _localHistory = updateRows(_localHistory);
      _apiHistory = updateRows(_apiHistory);
    });
  }

  void _stopPolling({bool updateState = true, bool timedOut = false}) {
    _pollGeneration += 1;
    _pollTimer?.cancel();
    _pollTimer = null;
    _activeCommandHistoryRefreshTimer?.cancel();
    _activeCommandHistoryRefreshTimer = null;
    _pollStartedAt = null;
    _pollSentObserved = false;

    if (updateState && mounted) {
      setState(() {
        _pollingCmdId = null;
        _pollFrontendTimedOut = timedOut;
        if (timedOut) {
          _sendError = null;
          _sendMessage =
              'Still waiting for device response. History will update when backend receives it.';
        }
      });
    } else {
      _pollingCmdId = null;
      _pollFrontendTimedOut = timedOut;
    }
  }

  void _showDetails(SuperadminVehicleCommandEntry entry) {
    final binding = _mapOverlayBinding(context);
    if (binding == null) return;
    final cmdId = entry.cmdId.trim();
    final detailFuture = cmdId.isEmpty
        ? null
        : ref.read(liveMapVehicleControllerProvider).getCommandDetail(cmdId);
    showDialog<void>(
      context: context,
      builder: (context) => _ScopedMapOverlay(
        owner: binding.$1,
        container: binding.$2,
        child: _VehicleCommandDetailsDialog(
          entry: entry,
          detailFuture: detailFuture,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final imei = _imei;
    final history = _visibleHistory;
    final selectedChoice = _selectedCommandKey == null
        ? null
        : _commandChoices.cast<LiveMapCommandTypeChoice?>().firstWhere(
              (choice) => choice?.key == _selectedCommandKey,
              orElse: () => null,
            );
    final selectedCommand = selectedChoice?.command;
    final payloadLength = _commandController.text.trim().length;

    // The composer must share the history's viewport: short map drawers and
    // the keyboard can leave less room than the form's natural height.
    return CustomScrollView(
      controller: _historyScrollController,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
                child: _VehicleCommandTargetCard(
                    vehicle: widget.vehicle, imei: imei),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 6),
                child: _VehicleCommandComposerCard(
                  commands: _commandChoices,
                  selectedCommandKey: _selectedCommandKey,
                  selectedCommand: selectedCommand,
                  loading: _loadingCatalog,
                  sending: _sending,
                  canSend: _canSend,
                  payloadLength: payloadLength,
                  maxPayloadLength: _maxPayloadLength,
                  controller: _commandController,
                  onCommandChanged: (stableKey) {
                    final choice = _commandChoices
                        .cast<LiveMapCommandTypeChoice?>()
                        .firstWhere(
                          (item) => item?.key == stableKey,
                          orElse: () => null,
                        );
                    if (choice != null) _selectCommand(choice);
                  },
                  onSend: _sendCommand,
                ),
              ),
              if (_catalogError != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 6),
                  child: _VehicleDetailsNotice(
                    message: _catalogError!,
                    icon: _commandsUnavailable
                        ? Icons.lock_outline_rounded
                        : Icons.error_outline_rounded,
                    onRetry: _commandsUnavailable
                        ? null
                        : () => unawaited(_loadCatalog()),
                  ),
                ),
              if (_vehicleIdRequirementMessage != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 6),
                  child: _VehicleCommandLatestStatusCard(
                    message: _vehicleIdRequirementMessage!,
                    isError: true,
                  ),
                ),
              if (_sendError != null || _sendMessage != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 6),
                  child: _VehicleCommandLatestStatusCard(
                    message: _sendError ?? _sendMessage!,
                    isError: _sendError != null,
                  ),
                ),
              if (_pollingCmdId != null ||
                  _pollingStatus != null ||
                  _pollFrontendTimedOut)
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 6),
                  child: _VehicleCommandPollStrip(
                    status: _pollingStatus,
                    isPolling: _pollingCmdId != null,
                    timedOut: _pollFrontendTimedOut,
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 6),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      context.mobileText('History'),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        color: scheme.onSurface,
                      ),
                    ),
                    Text(
                      context.mobileText("{value1} rows", {
                        'value1': history.length.toString(),
                      }),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    IconButton(
                      tooltip: context.mobileText('Refresh history'),
                      onPressed: _loadingHistory
                          ? null
                          : () => unawaited(_loadHistory(refresh: true)),
                      visualDensity: VisualDensity.compact,
                      iconSize: 18,
                      color: scheme.onSurface,
                      icon: _loadingHistory
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.refresh_rounded),
                    ),
                    _VehicleOlderButton(
                      loading: _loadingOlder,
                      onPressed: _nextCursorId == null
                          ? null
                          : () => unawaited(_loadOlderHistory()),
                    ),
                  ],
                ),
              ),
              if (_historyError != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 6),
                  child: _VehicleDetailsNotice(
                    message: _historyError!,
                    icon: Icons.error_outline_rounded,
                    onRetry: () => unawaited(_loadHistory(refresh: true)),
                  ),
                ),
            ],
          ),
        ),
        if (_loadingHistory && history.isEmpty)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2.4),
                ),
              ),
            ),
          )
        else if (history.isEmpty)
          SliverToBoxAdapter(
            child: _DrawerEmptyState(
              icon: Icons.terminal_rounded,
              title: context.mobileText('No commands yet'),
              message: context.mobileText(
                'Sent commands and device responses appear here.',
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(10, 0, 10, 14),
            sliver: SliverList.builder(
              itemCount: history.length,
              itemBuilder: (context, index) {
                final row = history[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: _VehicleCommandHistoryRow(
                    entry: row,
                    onTap: () => _showDetails(row),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _VehicleCommandTargetCard extends StatelessWidget {
  const _VehicleCommandTargetCard({required this.vehicle, required this.imei});

  final VehicleSummary vehicle;
  final String imei;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hint = _vehicleCommandConnectionHint(vehicle);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: scheme.surface,
                shape: BoxShape.circle,
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Icon(
                Icons.terminal_rounded,
                size: 16,
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _vehicleDisplayName(vehicle),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    imei.isEmpty
                        ? context.mobileText('IMEI unavailable')
                        : 'IMEI $imei',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            _VehicleCommandConnectionChip(label: hint),
          ],
        ),
      ),
    );
  }
}

class _VehicleCommandConnectionChip extends StatelessWidget {
  const _VehicleCommandConnectionChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      constraints: const BoxConstraints(maxWidth: 112),
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w900,
          color: scheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _VehicleCommandComposerCard extends StatelessWidget {
  const _VehicleCommandComposerCard({
    required this.commands,
    required this.selectedCommandKey,
    required this.selectedCommand,
    required this.loading,
    required this.sending,
    required this.canSend,
    required this.payloadLength,
    required this.maxPayloadLength,
    required this.controller,
    required this.onCommandChanged,
    required this.onSend,
  });

  final List<LiveMapCommandTypeChoice> commands;
  final String? selectedCommandKey;
  final SuperadminCustomCommand? selectedCommand;
  final bool loading;
  final bool sending;
  final bool canSend;
  final int payloadLength;
  final int maxPayloadLength;
  final TextEditingController controller;
  final ValueChanged<String> onCommandChanged;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                    child: Text(
                  context.mobileText('Command Type'),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    color: scheme.onSurface,
                  ),
                )),
                if (loading)
                  const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              key: ValueKey(selectedCommandKey),
              initialValue: selectedCommandKey,
              isExpanded: true,
              itemHeight: null,
              menuMaxHeight: 360,
              selectedItemBuilder: (context) {
                return commands.map((command) {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      command.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: scheme.onSurface,
                      ),
                    ),
                  );
                }).toList(growable: false);
              },
              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: scheme.surface,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 9,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: scheme.outlineVariant),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: scheme.outlineVariant),
                ),
              ),
              hint: Text(
                loading
                    ? context.mobileText('Loading commands…')
                    : commands.isEmpty
                        ? context.mobileText('No compatible commands')
                        : context.mobileText('Select command'),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: scheme.onSurfaceVariant,
                ),
              ),
              items: commands.map((command) {
                return DropdownMenuItem<String>(
                  value: command.key,
                  child: Text(
                    command.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: scheme.onSurface,
                    ),
                  ),
                );
              }).toList(growable: false),
              onChanged: commands.isEmpty
                  ? null
                  : (value) {
                      if (value != null) {
                        onCommandChanged(value);
                      }
                    },
            ),
            if (selectedCommand?.displaySubtitle.trim().isNotEmpty ??
                false) ...[
              const SizedBox(height: 5),
              Text(
                selectedCommand!.displaySubtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              minLines: 2,
              maxLines: 3,
              maxLength: maxPayloadLength,
              style: TextStyle(
                fontSize: 12,
                height: 1.25,
                fontFamily: 'monospace',
                fontWeight: FontWeight.w700,
                color: scheme.onSurface,
              ),
              decoration: InputDecoration(
                counterText: '',
                hintText: context.mobileText('Enter command text'),
                hintStyle: TextStyle(
                  fontSize: 12,
                  color: scheme.onSurfaceVariant,
                ),
                filled: true,
                fillColor: scheme.surface,
                contentPadding: const EdgeInsets.all(10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: scheme.outlineVariant),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: scheme.outlineVariant),
                ),
              ),
            ),
            if (_extractCommandVariables(controller.text).isNotEmpty) ...[
              const SizedBox(height: 5),
              Text(
                context
                    .mobileText('Replace command placeholders before sending'),
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFFB54708),
                ),
              ),
            ],
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                    child: Text(
                  '$payloadLength/$maxPayloadLength',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: payloadLength > maxPayloadLength
                        ? const Color(0xFFB42318)
                        : scheme.onSurfaceVariant,
                  ),
                )),
                SizedBox(
                  width: 112,
                  child: OpenVtsButton(
                    label: context.mobileText('Send'),
                    onPressed: canSend ? onSend : null,
                    isLoading: sending,
                    trailingIcon: Icons.send_rounded,
                    height: 38,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _VehicleCommandLatestStatusCard extends StatelessWidget {
  const _VehicleCommandLatestStatusCard({
    required this.message,
    required this.isError,
  });

  final String message;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          children: [
            Icon(
              isError ? Icons.error_outline_rounded : Icons.schedule_rounded,
              size: 15,
              color: scheme.onSurfaceVariant,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                isError ? context.mobileText('Failed') : message,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: scheme.onSurface,
                ),
              ),
            ),
            if (isError && message.trim().isNotEmpty) ...[
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  message.trim(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _VehicleCommandPollStrip extends StatelessWidget {
  const _VehicleCommandPollStrip({
    required this.status,
    required this.isPolling,
    required this.timedOut,
  });

  final String? status;
  final bool isPolling;
  final bool timedOut;

  @override
  Widget build(BuildContext context) {
    final label = timedOut
        ? 'Still waiting for device response. History will update when backend receives it.'
        : status == null
            ? 'Checking command status...'
            : _vehicleCommandStatusLabel(status!);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black.withValues(alpha: 0.06)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          children: [
            if (isPolling && !timedOut)
              const SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else
              Icon(
                timedOut ? Icons.schedule_rounded : Icons.check_rounded,
                size: 15,
                color: Colors.black.withValues(alpha: 0.48),
              ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: Colors.black.withValues(alpha: 0.58),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VehicleCommandHistoryRow extends ConsumerWidget {
  const _VehicleCommandHistoryRow({required this.entry, required this.onTap});

  final SuperadminVehicleCommandEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final formatter = ref.watch(appDateFormatterProvider);
    return Material(
      color: scheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _VehicleCommandStatusPill(status: entry.status),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            _formatVehicleLogTime(entry.displayTime, formatter),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: scheme.onSurfaceVariant.withValues(
                                alpha: 0.7,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      entry.command.trim().isEmpty ? '--' : entry.command,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        fontFamily: 'monospace',
                        color: scheme.onSurface,
                      ),
                    ),
                    if (entry.hasDeviceResponse ||
                        (entry.errorMessage?.trim().isNotEmpty ?? false)) ...[
                      const SizedBox(height: 5),
                      Text(
                        entry.errorMessage?.trim().isNotEmpty ?? false
                            ? entry.errorMessage!.trim()
                            : (entry.responseRaw ?? entry.responseHex ?? ''),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: scheme.onSurfaceVariant.withValues(
                            alpha: 0.75,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: scheme.onSurfaceVariant.withValues(alpha: 0.6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VehicleCommandStatusPill extends StatelessWidget {
  const _VehicleCommandStatusPill({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      constraints: const BoxConstraints(maxWidth: 170),
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Text(
        _vehicleCommandStatusLabel(status),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w900,
          color: scheme.onSurface,
        ),
      ),
    );
  }
}

class _VehicleCommandDetailsDialog extends StatelessWidget {
  const _VehicleCommandDetailsDialog({
    required this.entry,
    required this.detailFuture,
  });

  final SuperadminVehicleCommandEntry entry;
  final Future<SuperadminVehicleCommandEntry?>? detailFuture;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      backgroundColor: scheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520, maxHeight: 640),
        child: FutureBuilder<SuperadminVehicleCommandEntry?>(
          future: detailFuture,
          builder: (context, snapshot) {
            final detail = snapshot.data == null
                ? entry
                : _mergeVehicleCommandEntry(entry, snapshot.data!);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 8, 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.mobileText('Command details'),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                      if (snapshot.connectionState == ConnectionState.waiting)
                        const Padding(
                          padding: EdgeInsets.only(right: 6),
                          child: SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        visualDensity: VisualDensity.compact,
                        splashRadius: 18,
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                    children: [
                      _VehicleCommandDetailGrid(entry: detail),
                      const SizedBox(height: 12),
                      _VehicleLogCodeBlock(
                        title: context.mobileText('Command'),
                        value: detail.command.trim().isEmpty
                            ? '--'
                            : detail.command.trim(),
                      ),
                      if (detail.responseRaw?.trim().isNotEmpty ?? false) ...[
                        const SizedBox(height: 12),
                        _VehicleLogCodeBlock(
                          title: context.mobileText('Device response'),
                          value: detail.responseRaw!.trim(),
                        ),
                      ],
                      if (detail.responseHex?.trim().isNotEmpty ?? false) ...[
                        const SizedBox(height: 12),
                        _VehicleLogCodeBlock(
                          title: context.mobileText('Response hex'),
                          value: detail.responseHex!.trim(),
                        ),
                      ],
                      if (detail.errorMessage?.trim().isNotEmpty ?? false) ...[
                        const SizedBox(height: 12),
                        _VehicleLogCodeBlock(
                          title: context.mobileText('Error'),
                          value: detail.errorMessage!.trim(),
                        ),
                      ],
                      if (detail.metadata.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        _VehicleLogCodeBlock(
                          title: context.mobileText('Metadata'),
                          value: _formatVehicleLogJson(detail.metadata),
                        ),
                      ],
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                  child: OpenVtsButton(
                    label: context.mobileText('Close'),
                    onPressed: () => Navigator.of(context).pop(),
                    height: 40,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _VehicleCommandDetailGrid extends ConsumerWidget {
  const _VehicleCommandDetailGrid({required this.entry});

  final SuperadminVehicleCommandEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dateFormatter = ref.watch(appDateFormatterProvider);
    final rows = <({String label, String value})>[
      (
        label: context.mobileText('Status'),
        value: _vehicleCommandStatusLabel(entry.status),
      ),
      (label: 'IMEI', value: entry.imei.trim().isEmpty ? '--' : entry.imei),
      (
        label: context.mobileText('cmdId'),
        value: entry.cmdId.trim().isEmpty ? '--' : entry.cmdId,
      ),
      (
        label: context.mobileText('queueId'),
        value: entry.queueId?.trim().isEmpty ?? true
            ? '--'
            : entry.queueId!.trim(),
      ),
      (
        label: context.mobileText('Role'),
        value: entry.requestedByRole?.trim().isEmpty ?? true
            ? '--'
            : entry.requestedByRole!.trim(),
      ),
      (
        label: context.mobileText('Transport'),
        value: entry.transport?.trim().isEmpty ?? true
            ? '--'
            : entry.transport!.trim(),
      ),
      (
        label: context.mobileText('Source'),
        value:
            entry.source?.trim().isEmpty ?? true ? '--' : entry.source!.trim(),
      ),
      (
        label: context.mobileText('Connected'),
        value: _formatVehicleLogBool(
          entry.connectedAtSend,
          trueLabel: 'Yes',
          falseLabel: 'No',
        ),
      ),
      (
        label: context.mobileText('Requested'),
        value: _formatVehicleLogDateTime(entry.requestedAt, dateFormatter),
      ),
      (
        label: context.mobileText('Queued'),
        value: _formatVehicleLogDateTime(entry.queuedAt, dateFormatter),
      ),
      (
        label: context.mobileText('Sent'),
        value: _formatVehicleLogDateTime(entry.sentAt, dateFormatter),
      ),
      (
        label: context.mobileText('Responded'),
        value: _formatVehicleLogDateTime(entry.respondedAt, dateFormatter),
      ),
      (
        label: context.mobileText('Failed'),
        value: _formatVehicleLogDateTime(entry.failedAt, dateFormatter),
      ),
      (
        label: context.mobileText('Timed out'),
        value: _formatVehicleLogDateTime(entry.timeoutAt, dateFormatter),
      ),
      (
        label: context.mobileText('Created'),
        value: _formatVehicleLogDateTime(entry.createdAt, dateFormatter),
      ),
    ];

    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black.withValues(alpha: 0.06)),
      ),
      child: Column(
        children: [
          for (var index = 0; index < rows.length; index++)
            _VehicleLogDetailRow(
              label: rows[index].label,
              value: rows[index].value,
              showDivider: index != rows.length - 1,
            ),
        ],
      ),
    );
  }
}

class _VehicleReplaySetupTab extends ConsumerStatefulWidget {
  const _VehicleReplaySetupTab({
    required this.vehicle,
    required this.isActive,
    required this.onReady,
  });

  final VehicleSummary vehicle;
  final bool isActive;
  final _ReplayReady onReady;

  @override
  ConsumerState<_VehicleReplaySetupTab> createState() =>
      _VehicleReplaySetupTabState();
}

class _VehicleReplaySetupTabState
    extends ConsumerState<_VehicleReplaySetupTab> {
  DateTime? _selected;
  CancelToken? _pending;
  String? _message;

  @override
  void didUpdateWidget(_VehicleReplaySetupTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.isActive || oldWidget.vehicle.imei != widget.vehicle.imei) {
      _cancelPending();
      _selected = null;
      _message = null;
    }
  }

  @override
  void dispose() {
    _cancelPending();
    super.dispose();
  }

  void _cancelPending() {
    _pending?.cancel('Replay selection closed or changed');
    _pending = null;
  }

  void _openingCalendar() {
    if (_pending == null) return;
    setState(() {
      _cancelPending();
      _selected = null;
    });
  }

  Future<void> _selectDay(DateTime day) async {
    if (!widget.isActive ||
        (_pending != null && DateUtils.isSameDay(_selected, day))) {
      return;
    }
    final imei = widget.vehicle.imei.trim();
    final range = historyDay(day, DateTime.now());
    if (imei.isEmpty || !range.from.isBefore(range.to)) {
      setState(() => _message = imei.isEmpty
          ? context.mobileText('IMEI unavailable')
          : context.mobileText('No data available'));
      return;
    }

    _cancelPending();
    final token = CancelToken();
    setState(() {
      _pending = token;
      _selected = range.from;
      _message = null;
    });
    // The sheet owns the request. A late response cannot open the player
    // over another day, a different tab or a newly selected vehicle.
    final route = ModalRoute.of(context);
    bool current() =>
        widget.isActive &&
        !token.isCancelled &&
        identical(_pending, token) &&
        route?.isCurrent == true &&
        widget.vehicle.imei.trim() == imei;
    late final SuperadminVehicleReplay replay;
    try {
      replay = await ref
          .read(liveMapVehicleControllerProvider)
          .getVehicleReplayByImei(
            imei: imei,
            from: range.from,
            to: range.to,
            maxPoints: 5000,
            cancelToken: token,
          );
    } catch (_) {
      if (!mounted || !current()) return;
      setState(() {
        _pending = null;
        _message = context.mobileText('Unable to load history');
      });
      return;
    }

    if (!mounted || !current()) return;
    if (replay.points.isEmpty) {
      setState(() {
        _pending = null;
        _message = context.mobileText('No data available');
      });
      return;
    }
    _pending = null;
    widget.onReady(widget.vehicle, replay.points, range);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final status = _pending != null ? context.mobileText('Loading…') : _message;
    return PopScope(
      onPopInvokedWithResult: (popped, _) {
        if (popped) _cancelPending();
      },
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 10, bottom: 8),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _MapDayPicker(
            forReplay: true,
            selected: _selected,
            onDate: _selectDay,
            onOpenCalendar: _openingCalendar,
          ),
          if (status != null)
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 6, 16, 0),
              child: Semantics(
                liveRegion: true,
                child: Row(spacing: 8, children: [
                  if (_pending != null)
                    const SizedBox.square(
                        dimension: 14,
                        child: CircularProgressIndicator(strokeWidth: 1.6))
                  else
                    Icon(Icons.info_outline_rounded,
                        size: 16, color: theme.colorScheme.onSurfaceVariant),
                  Expanded(
                      child: Text(
                    _selected == null
                        ? status
                        : '${ref.watch(appDateFormatterProvider).formatDate(_selected)} · $status',
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  )),
                ]),
              ),
            ),
        ]),
      ),
    );
  }
}

class _VehicleDetailsTab extends ConsumerWidget {
  const _VehicleDetailsTab(
      {required this.vehicle, required this.camera, this.scrollController});

  final VehicleSummary vehicle;
  final Widget? camera;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imei = vehicle.imei.trim();
    if (imei.isEmpty) {
      return _VehicleDetailsContent(
        vehicle: vehicle,
        camera: camera,
        scrollController: scrollController,
        notice: _VehicleDetailsNotice(
          message: context.mobileText(
            'IMEI is unavailable for this vehicle. Showing the live map summary only.',
          ),
          icon: Icons.info_outline_rounded,
        ),
      );
    }

    final detailsAsync = ref.watch(liveMapVehicleDetailsProvider(imei));

    return _VehicleDetailsContent(
      vehicle: vehicle,
      camera: camera,
      scrollController: scrollController,
      details: detailsAsync.asData?.value,
      notice: detailsAsync.hasError
          ? _VehicleDetailsNotice(
              message: context.mobileText(
                'Failed to load full vehicle details.',
              ),
              icon: Icons.error_outline_rounded,
              onRetry: () {
                ref.invalidate(liveMapVehicleDetailsProvider(imei));
              },
            )
          : null,
    );
  }
}

class _VehicleDetailsNotice extends StatelessWidget {
  const _VehicleDetailsNotice({
    required this.message,
    this.icon = Icons.info_outline_rounded,
    this.onRetry,
  });

  final String message;
  final IconData icon;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
        child: Row(
          children: [
            Icon(icon, size: 13, color: scheme.onSurfaceVariant),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                message,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  color: scheme.onSurfaceVariant,
                  height: 1.35,
                ),
              ),
            ),
            if (onRetry != null)
              TextButton(
                onPressed: onRetry,
                style: TextButton.styleFrom(
                  foregroundColor: scheme.onSurface,
                  minimumSize: Size.zero,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  context.mobileText('Retry'),
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _VehicleDrawerPlaceholderTab extends StatelessWidget {
  const _VehicleDrawerPlaceholderTab({
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        primary: false,
        child: _DrawerEmptyState(
          icon: icon,
          title: title,
          message: message,
          actionLabel: actionLabel,
          onAction: onAction,
        ),
      ),
    );
  }
}

class _VehiclesTab extends StatefulWidget {
  const _VehiclesTab({
    required this.vehicles,
    required this.onVehicleSelected,
    required this.searchController,
    required this.scrollController,
  });

  final List<VehicleSummary> vehicles;
  final ValueChanged<VehicleSummary> onVehicleSelected;
  final TextEditingController searchController;
  final ScrollController scrollController;

  @override
  State<_VehiclesTab> createState() => _VehiclesTabState();
}

class _VehiclesTabState extends State<_VehiclesTab> {
  Map<String, VehicleSummary> _vehiclesByKey = {};
  List<String> _orderedKeys = [];
  List<String> _filteredKeys = [];
  String? _query;

  TextEditingController get searchController => widget.searchController;
  ScrollController get scrollController => widget.scrollController;
  ValueChanged<VehicleSummary> get onVehicleSelected =>
      widget.onVehicleSelected;

  @override
  void initState() {
    super.initState();
    _updateDirectory();
  }

  @override
  void didUpdateWidget(covariant _VehiclesTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(widget.vehicles, oldWidget.vehicles)) _updateDirectory();
  }

  void _updateDirectory() {
    final next = {
      for (final vehicle in widget.vehicles) fleetVehicleKey(vehicle): vehicle
    };
    var metadataChanged = next.length != _vehiclesByKey.length;
    if (!metadataChanged) {
      for (final entry in next.entries) {
        final previous = _vehiclesByKey[entry.key];
        if (previous == null ||
            previous.name != entry.value.name ||
            previous.plateNumber != entry.value.plateNumber ||
            previous.imei != entry.value.imei) {
          metadataChanged = true;
          break;
        }
      }
    }
    _vehiclesByKey = next;
    if (metadataChanged) {
      _orderedKeys = next.keys.toList()
        ..sort((a, b) => _compareVehicleListOrder(next[a]!, next[b]!));
      _query = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = widget.vehicles;
    if (vehicles.isEmpty) {
      return _DrawerScrollFill(
        scrollController: scrollController,
        child: _DrawerEmptyState(
          icon: Icons.directions_car_outlined,
          title: context.mobileText('No vehicles'),
          message: context.mobileText(
            'No vehicles are visible on the map right now.',
          ),
        ),
      );
    }

    final query = searchController.text.trim().toLowerCase();
    if (_query != query) {
      _query = query;
      _filteredKeys = _orderedKeys
          .where((key) => _matchesSearch(_vehiclesByKey[key]!, query))
          .toList(growable: false);
    }

    final scheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Expanded(
          child: _filteredKeys.isEmpty
              ? _DrawerScrollFill(
                  scrollController: scrollController,
                  child: _DrawerEmptyState(
                    icon: Icons.search_off_rounded,
                    title: context.mobileText('No vehicles found'),
                    message: context.mobileText(
                      'Try another name or plate number.',
                    ),
                  ),
                )
              : ListView.separated(
                  controller: scrollController,
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: ClampingScrollPhysics(),
                  ),
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  itemCount: _filteredKeys.length,
                  separatorBuilder: (_, __) =>
                      Divider(height: 1, color: scheme.outlineVariant),
                  itemBuilder: (context, index) {
                    final key = _filteredKeys[index];
                    final vehicle = _vehiclesByKey[key]!;
                    return _VehicleListTile(
                      key: ValueKey(key),
                      vehicle: vehicle,
                      onTap: () => onVehicleSelected(vehicle),
                    );
                  },
                ),
        ),
      ],
    );
  }

  bool _matchesSearch(VehicleSummary vehicle, String query) {
    if (query.isEmpty) {
      return true;
    }

    return _vehicleDisplayName(vehicle).toLowerCase().contains(query) ||
        vehicle.plateNumber.toLowerCase().contains(query) ||
        vehicle.imei.toLowerCase().contains(query);
  }
}

List<LatLng> _historyPathLatLngs(SuperadminVehicleHistory? history) {
  if (history == null) {
    return const <LatLng>[];
  }

  return _historyLatLngsFromPoints(history.validPathPoints);
}

List<Polyline> _historyRoadPolylines(
  List<LatLng> points, {
  bool selected = false,
}) {
  if (points.length < 2) {
    return const <Polyline>[];
  }

  if (selected) {
    return <Polyline>[
      Polyline(
        points: points,
        strokeWidth: 12.5,
        color: const Color(0xFFD9D9D9).withValues(alpha: 0.70),
      ),
      Polyline(
        points: points,
        strokeWidth: 7.5,
        color: const Color(0xFF0F0F0F).withValues(alpha: 0.90),
      ),
      Polyline(
        points: points,
        strokeWidth: 1.2,
        color: const Color(0xFFFFFFFF).withValues(alpha: 0.88),
        pattern: StrokePattern.dashed(segments: const <double>[8, 8]),
      ),
    ];
  }

  return <Polyline>[
    Polyline(
      points: points,
      strokeWidth: 12,
      color: const Color(0xFFD9D9D9).withValues(alpha: 0.50),
    ),
    Polyline(
      points: points,
      strokeWidth: 7,
      color: const Color(0xFF666666).withValues(alpha: 0.58),
    ),
    Polyline(
      points: points,
      strokeWidth: 1.1,
      color: const Color(0xFFF2F2F2).withValues(alpha: 0.72),
      pattern: StrokePattern.dashed(segments: const <double>[8, 9]),
    ),
  ];
}

List<LatLng> _historyLatLngsFromPoints(
  List<SuperadminVehicleHistoryPoint> points,
) {
  return points.map(_historyPointLatLng).toList(growable: false);
}

LatLng _historyPointLatLng(SuperadminVehicleHistoryPoint point) {
  return LatLng(point.latitude!, point.longitude!);
}

List<LatLng> _replayPathLatLngs(List<SuperadminReplayPoint> points) {
  return points.map(_replayPointLatLng).toList(growable: false);
}

// A wake-up fix can close a stop without proving the path across a GPS gap.
List<Polyline> _replayRoadPolylines(List<SuperadminReplayPoint> points,
    {int? through}) {
  final end =
      through == null ? points.length : math.min(points.length, through + 1);
  if (end < 2) return const [];
  final roads = <Polyline>[];
  int start = 0;
  for (var i = 1; i <= end; i++) {
    if (i < end && !points[i].breakBefore) continue;
    if (i - start > 1) {
      final leg = points
          .getRange(start, i)
          .map(_replayPointLatLng)
          .toList(growable: false);
      roads.addAll(_historyRoadPolylines(leg, selected: through != null));
    }
    start = i;
  }
  return roads;
}

LatLng _replayPointLatLng(SuperadminReplayPoint point) {
  return LatLng(point.latitude, point.longitude);
}

List<double> _buildReplayCumulativeDistanceKm(
  List<SuperadminReplayPoint> points,
) {
  if (points.isEmpty) {
    return const <double>[];
  }

  final distances = <double>[0];
  var totalKm = 0.0;
  for (var index = 1; index < points.length; index++) {
    final previous = points[index - 1];
    final current = points[index];
    final stepMeters = _coordinateDistanceMeters(
      fromLatitude: previous.latitude,
      fromLongitude: previous.longitude,
      toLatitude: current.latitude,
      toLongitude: current.longitude,
    );

    if (stepMeters < 1.5) {
      distances.add(totalKm);
      continue;
    }

    final previousSpeed = previous.speedKph ?? 0;
    final currentSpeed = current.speedKph ?? 0;
    if (previousSpeed < 5 && currentSpeed < 5 && stepMeters < 25) {
      distances.add(totalKm);
      continue;
    }

    final previousTime = previous.effectiveTime;
    final currentTime = current.effectiveTime;
    if (previousTime != null && currentTime != null) {
      final seconds =
          currentTime.difference(previousTime).inMilliseconds.abs() / 1000;
      if (seconds > 0) {
        final impliedKph = (stepMeters / seconds) * 3.6;
        if (impliedKph > 220) {
          distances.add(totalKm);
          continue;
        }
      }
    }

    totalKm += stepMeters / 1000;
    distances.add(totalKm);
  }

  return distances;
}

int? _effectiveReplayTimeMs(SuperadminReplayPoint point) {
  return point.effectiveTime?.millisecondsSinceEpoch;
}

double? _replayEngineHours(SuperadminReplayPoint point) {
  return point.totalengineHours ?? point.engineHours;
}

double? _replayTripDistanceKm({
  required SuperadminReplayPoint point,
  required double? cumulativeDistanceKm,
}) {
  if (cumulativeDistanceKm != null) {
    return cumulativeDistanceKm;
  }

  return _normalizeReplayBackendDistance(point.distance);
}

double? _normalizeReplayBackendDistance(double? value) {
  if (value == null) {
    return null;
  }

  if (value.abs() > 500) {
    return value / 1000;
  }

  return value;
}

String? _replayVehicleTitle(String? name) {
  final normalizedName = name?.trim() ?? '';
  return normalizedName.isEmpty ? null : normalizedName;
}

String _formatReplayControlTime(DateTime? value) {
  if (value == null) {
    return '--';
  }

  return _mapFmt.formatTime(value.toLocal());
}

String _formatReplayDistanceKm(double? value) {
  if (value == null) {
    return '--';
  }

  return '${_formatReplayNumber(value, value.abs() >= 100 ? 1 : 2)} km';
}

String _formatReplayStopDuration(Duration duration) {
  final totalSeconds = duration.inSeconds.abs();
  final hours = totalSeconds ~/ 3600;
  final minutes = (totalSeconds % 3600) ~/ 60;
  final seconds = totalSeconds % 60;

  return [
    if (hours > 0) '${hours}h',
    if (minutes > 0) '${minutes}m',
    if (seconds > 0 || totalSeconds == 0) '${seconds}s',
  ].join(' ');
}

String _formatReplayOdometer(double? value) {
  if (value == null) {
    return '--';
  }

  return '${_formatReplayNumber(value, 1)} km';
}

String _formatReplayHours(double? value) {
  if (value == null) {
    return '--';
  }

  final absValue = value.abs();
  if (absValue < 1) {
    final minutes = (absValue * 60).round();
    return '${value.isNegative ? '-' : ''}${minutes}m';
  }

  if (absValue < 100) {
    final totalMinutes = (absValue * 60).round();
    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;
    final prefix = value.isNegative ? '-' : '';
    return minutes == 0 ? '$prefix${hours}h' : '$prefix${hours}h ${minutes}m';
  }

  return '${_formatReplayNumber(value, 1)} h';
}

String _formatReplayNumber(double value, int fractionDigits) {
  if (!value.isFinite) {
    return '--';
  }

  return value.toStringAsFixed(fractionDigits);
}

TextStyle _replayControlMetaStyle({
  required ColorScheme scheme,
  FontWeight weight = FontWeight.w700,
  Color? color,
}) {
  return TextStyle(
    fontSize: 10,
    fontWeight: weight,
    color: color ?? scheme.onSurfaceVariant,
  );
}

class _ReplaySpeedOption {
  const _ReplaySpeedOption({required this.label, required this.value});

  final String label;
  final double value;
}

const _replaySpeedOptions = <_ReplaySpeedOption>[
  _ReplaySpeedOption(label: 'Slower', value: 1),
  _ReplaySpeedOption(label: 'Slow', value: 2),
  _ReplaySpeedOption(label: 'Normal', value: 4),
  _ReplaySpeedOption(label: 'Fast', value: 8),
  _ReplaySpeedOption(label: 'Faster', value: 16),
];

String _replaySpeedLabel(BuildContext context, double speed) {
  for (final option in _replaySpeedOptions) {
    if (option.value == speed) {
      return '${context.mobileText(option.label)} ${option.value.toInt()}x';
    }
  }

  return '${speed.toInt()}x';
}

class _DrawerScrollFill extends StatelessWidget {
  const _DrawerScrollFill({
    required this.scrollController,
    required this.child,
  });

  final ScrollController scrollController;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      controller: scrollController,
      physics: const AlwaysScrollableScrollPhysics(
        parent: ClampingScrollPhysics(),
      ),
      slivers: [SliverFillRemaining(hasScrollBody: false, child: child)],
    );
  }
}

class _DrawerEmptyState extends StatelessWidget {
  const _DrawerEmptyState({
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: scheme.onSurfaceVariant),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: scheme.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: scheme.onSurfaceVariant,
                height: 1.3,
              ),
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: onAction,
                icon: const Icon(Icons.tune_rounded, size: 16),
                label: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MapOverlayStatusPanel extends StatelessWidget {
  const _MapOverlayStatusPanel({required this.items});

  final List<_MapOverlayStatusItem> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items
          .map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: switch (item.kind) {
                    _MapOverlayStatusKind.loading => Colors.white.withValues(
                        alpha: 0.94,
                      ),
                    _MapOverlayStatusKind.empty => const Color(
                        0xFF0F0F0F,
                      ).withValues(alpha: 0.78),
                    _MapOverlayStatusKind.error => const Color(
                        0xFFB42318,
                      ).withValues(alpha: 0.92),
                  },
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.14),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (item.kind == _MapOverlayStatusKind.loading)
                        const SizedBox(
                          width: 13,
                          height: 13,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      else
                        Icon(
                          item.kind == _MapOverlayStatusKind.error
                              ? Icons.error_outline_rounded
                              : Icons.info_outline_rounded,
                          size: 14,
                          color: Colors.white.withValues(alpha: 0.96),
                        ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          item.message,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: item.kind == _MapOverlayStatusKind.loading
                                ? const Color(0xFF0F0F0F)
                                : Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
          .toList(growable: false),
    );
  }
}

enum _MapOverlayStatusKind { loading, empty, error }

class _MapOverlayStatusItem {
  const _MapOverlayStatusItem({required this.message, required this.kind});

  final String message;
  final _MapOverlayStatusKind kind;
}

class _PoiMarker extends StatelessWidget {
  const _PoiMarker({required this.poi});

  final SuperadminMapPoi poi;

  @override
  Widget build(BuildContext context) {
    final tooltip = poi.category == null || poi.category!.trim().isEmpty
        ? poi.name
        : '${poi.name} • ${poi.category}';

    return Tooltip(
      message: tooltip,
      child: Center(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: const Color(0xFFF97316),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const SizedBox(
            width: 24,
            height: 24,
            child: Center(
              child: Icon(Icons.place_rounded, size: 14, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}

class _VehicleClusterMarker extends StatelessWidget {
  const _VehicleClusterMarker({required this.count, required this.onTap});

  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: context.mobileText("{value1} vehicles", {
        'value1': (count).toString(),
      }),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F0F0F).withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                  ),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F0F0F),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2.5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.18),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: SizedBox(
                    width: 34,
                    height: 34,
                    child: Center(
                      child: Text(
                        '$count',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum _VehicleMarkerStatus { running, stopped, inactive }

class _VehicleMarker extends StatelessWidget {
  const _VehicleMarker({
    required this.vehicle,
    required this.showLabel,
    required this.showRipple,
    required this.status,
    required this.headingRadians,
    required this.motionProgress,
    required this.isInMotion,
    required this.onTap,
  });

  final VehicleSummary vehicle;
  final bool showLabel;
  final bool showRipple;
  final _VehicleMarkerStatus status;
  final double? headingRadians;
  final double motionProgress;
  final bool isInMotion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final markerColor = _vehicleMarkerColor(status);
    final rippleColor = _vehicleRippleColor(status);
    final showStatusRipple = showRipple && _vehicleMarkerShowsRipple(status);
    final showMotionTrail =
        isInMotion && status == _VehicleMarkerStatus.running;
    final motionPulse =
        showMotionTrail ? math.sin(motionProgress * math.pi) : 0.0;
    final assetPath = liveVehicleIconAsset(
      vehicle.vehicleTypeSlug,
      switch (status) {
        _VehicleMarkerStatus.running => LiveVehicleStatus.running,
        _VehicleMarkerStatus.stopped => LiveVehicleStatus.stop,
        _VehicleMarkerStatus.inactive => LiveVehicleStatus.inactive,
      },
    );
    final trailColor = _vehicleMarkerColor(_VehicleMarkerStatus.running);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            if (showStatusRipple)
              IgnorePointer(
                child: SizedBox(
                  width: 96,
                  height: 96,
                  child: _VehicleRipple(color: rippleColor),
                ),
              ),
            if (showMotionTrail)
              IgnorePointer(
                child: _VehicleMotionTrail(
                  headingRadians: headingRadians ?? 0,
                  color: trailColor,
                  intensity: 0.4 + (motionPulse * 0.6),
                ),
              ),
            IgnorePointer(
              child: Transform.rotate(
                angle: headingRadians ?? 0,
                child: Transform.scale(
                  scale: 1 + (motionPulse * 0.035),
                  child: Image.asset(
                    assetPath,
                    width: 36,
                    height: 55,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                    gaplessPlayback: true,
                    errorBuilder: (context, error, stackTrace) {
                      final scheme = Theme.of(context).colorScheme;
                      return DecoratedBox(
                        decoration: BoxDecoration(
                          color: markerColor,
                          shape: BoxShape.circle,
                          border: Border.all(color: scheme.surface, width: 2.4),
                        ),
                        child: SizedBox(
                          width: 34,
                          height: 34,
                          child: Center(
                            child: Icon(
                              Icons.directions_car_filled_rounded,
                              size: 18,
                              color: scheme.surface,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            if (showLabel)
              Positioned(
                top: 54,
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 112),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.94),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.black.withValues(alpha: 0.08),
                    ),
                  ),
                  child: Text(
                    _vehicleDisplayName(vehicle),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF0F0F0F),
                      height: 1,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _VehicleMotionTrail extends StatelessWidget {
  const _VehicleMotionTrail({
    required this.headingRadians,
    required this.color,
    required this.intensity,
  });

  final double headingRadians;
  final Color color;
  final double intensity;

  @override
  Widget build(BuildContext context) {
    final clampedIntensity = intensity.clamp(0.0, 1.0);

    return Transform.rotate(
      angle: headingRadians,
      child: Transform.translate(
        offset: Offset(0, 18 + (4 * (1 - clampedIntensity))),
        child: Opacity(
          opacity: 0.12 + (clampedIntensity * 0.16),
          child: Container(
            width: 12,
            height: 32,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  color.withValues(alpha: 0.34),
                  color.withValues(alpha: 0.14),
                  color.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _VehicleRipple extends StatefulWidget {
  const _VehicleRipple({required this.color});

  final Color color;

  @override
  State<_VehicleRipple> createState() => _VehicleRippleState();
}

class _VehicleRippleState extends State<_VehicleRipple>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2000),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final progress = _controller.value;

          return Stack(
            alignment: Alignment.center,
            children: [
              _RippleRing(color: widget.color, progress: (progress + 0.00) % 1),
              _RippleRing(color: widget.color, progress: (progress + 0.33) % 1),
              _RippleRing(color: widget.color, progress: (progress + 0.66) % 1),
              child!,
            ],
          );
        },
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: widget.color.withValues(alpha: 0.10),
            shape: BoxShape.circle,
          ),
          child: const SizedBox(width: 26, height: 26),
        ),
      ),
    );
  }
}

class _RippleRing extends StatelessWidget {
  const _RippleRing({required this.color, required this.progress});

  final Color color;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final normalizedProgress = progress.clamp(0.0, 1.0);
    final scale = 0.55 + (normalizedProgress * 1.25);
    final opacity = 1 - normalizedProgress;

    return Transform.scale(
      scale: scale,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.10 * opacity),
          shape: BoxShape.circle,
          border: Border.all(
            color: color.withValues(alpha: 0.45 * opacity),
            width: 2,
          ),
        ),
        child: const SizedBox(width: 32, height: 32),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Map hold-to-create widgets
// ---------------------------------------------------------------------------

/// Temporary pin shown at the held map coordinate while the creation menu
/// is open. Intentionally distinct from saved POI markers.
class _CreationPinMarker extends StatelessWidget {
  const _CreationPinMarker();

  @override
  Widget build(BuildContext context) {
    return const Icon(Icons.location_pin, size: 40, color: Color(0xFF7C3AED));
  }
}

/// Bottom sheet that lets the user choose between creating a POI or a Geofence
/// at the point held on the map.
class _MapCreationMenuSheet extends StatelessWidget {
  const _MapCreationMenuSheet({
    required this.point,
    required this.canCreatePoi,
    required this.canCreateGeofence,
    this.onCreatePoi,
    this.onCreateGeofence,
  });

  final LatLng point;
  final bool canCreatePoi;
  final bool canCreateGeofence;
  final VoidCallback? onCreatePoi;
  final VoidCallback? onCreateGeofence;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final coordText =
        '${point.latitude.toStringAsFixed(6)}, ${point.longitude.toStringAsFixed(6)}';
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: scheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                coordText,
                style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 8),
            if (canCreatePoi)
              ListTile(
                leading: const Icon(Icons.place_outlined),
                title: Text(context.mobileText('Create POI')),
                onTap: onCreatePoi,
              ),
            if (canCreateGeofence)
              ListTile(
                leading: const Icon(Icons.crop_free_rounded),
                title: Text(context.mobileText('Create Geofence')),
                onTap: onCreateGeofence,
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------

class _MapVisualSettings {
  const _MapVisualSettings({
    required this.vehicleLabel,
    required this.cluster,
    required this.ripple,
    required this.geofence,
    required this.poi,
    required this.route,
  });

  static const defaults = _MapVisualSettings(
    vehicleLabel: false,
    cluster: true,
    ripple: true,
    geofence: true,
    poi: false,
    route: false,
  );

  factory _MapVisualSettings.fromJson(Map<String, dynamic> json) {
    return _MapVisualSettings(
      vehicleLabel: _readBool(
          json,
          const [
            'vehicleLabel',
            'showVehicleLabel',
          ],
          defaults.vehicleLabel),
      cluster: _readBool(
          json,
          const [
            'cluster',
            'enableCluster',
          ],
          defaults.cluster),
      ripple: _readBool(
          json,
          const [
            'ripple',
            'enableRipple',
          ],
          defaults.ripple),
      geofence: _readBool(
          json,
          const [
            'geofence',
            'showGeofence',
          ],
          defaults.geofence),
      poi: _readBool(json, const ['poi', 'showPoi'], defaults.poi),
      route: _readBool(json, const ['route', 'showRoute'], defaults.route),
    );
  }

  static _MapVisualSettings fromJsonString(String? raw) {
    final text = raw?.trim() ?? '';
    if (text.isEmpty) {
      return defaults;
    }

    try {
      final parsed = jsonDecode(text);
      if (parsed is Map<String, dynamic>) {
        return _MapVisualSettings.fromJson(parsed);
      }
      if (parsed is Map) {
        return _MapVisualSettings.fromJson(
          parsed.map((key, value) => MapEntry(key.toString(), value)),
        );
      }
    } catch (_) {}

    return defaults;
  }

  final bool vehicleLabel;
  final bool cluster;
  final bool ripple;
  final bool geofence;
  final bool poi;
  final bool route;

  _MapVisualSettings copyWith({
    bool? vehicleLabel,
    bool? cluster,
    bool? ripple,
    bool? geofence,
    bool? poi,
    bool? route,
  }) {
    return _MapVisualSettings(
      vehicleLabel: vehicleLabel ?? this.vehicleLabel,
      cluster: cluster ?? this.cluster,
      ripple: ripple ?? this.ripple,
      geofence: geofence ?? this.geofence,
      poi: poi ?? this.poi,
      route: route ?? this.route,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'vehicleLabel': vehicleLabel,
      'cluster': cluster,
      'ripple': ripple,
      'geofence': geofence,
      'poi': poi,
      'route': route,
    };
  }

  String toJsonString() => jsonEncode(toJson());

  static bool _readBool(
    Map<String, dynamic> json,
    List<String> keys,
    bool fallback,
  ) {
    for (final key in keys) {
      final value = json[key];
      if (value is bool) {
        return value;
      }
      if (value is num) {
        return value != 0;
      }
      if (value is String) {
        final normalized = value.trim().toLowerCase();
        if (const <String>{'true', '1', 'yes', 'on'}.contains(normalized)) {
          return true;
        }
        if (const <String>{'false', '0', 'no', 'off'}.contains(normalized)) {
          return false;
        }
      }
    }

    return fallback;
  }
}

class _MapLayerOption {
  const _MapLayerOption({
    required this.id,
    required this.name,
    required this.shortLabel,
    required this.url,
    required this.subdomains,
    required this.previewStyle,
  });

  final String id;
  final String name;
  final String shortLabel;
  final String url;
  final List<String> subdomains;
  final _LayerPreviewStyle previewStyle;
}

enum _LayerPreviewStyle {
  road,
  satellite,
  terrain,
  hybrid,
  osm,
  dark,
  light,
  voyager,
  esriSatellite,
  toner,
  watercolor,
}

const List<String> _googleTileSubdomains = ['mt0', 'mt1', 'mt2', 'mt3'];
const List<String> _osmTileSubdomains = ['a', 'b', 'c'];
const List<String> _cartoTileSubdomains = ['a', 'b', 'c', 'd'];

const List<_MapLayerOption> _primaryMapLayerOptions = [
  _MapLayerOption(
    id: 'google-road',
    name: 'Google Road',
    shortLabel: 'Road',
    url: 'https://{s}.google.com/vt/lyrs=m&x={x}&y={y}&z={z}',
    subdomains: _googleTileSubdomains,
    previewStyle: _LayerPreviewStyle.road,
  ),
  _MapLayerOption(
    id: 'google-satellite',
    name: 'Google Satellite',
    shortLabel: 'Satellite',
    url: 'https://{s}.google.com/vt/lyrs=s&x={x}&y={y}&z={z}',
    subdomains: _googleTileSubdomains,
    previewStyle: _LayerPreviewStyle.satellite,
  ),
  _MapLayerOption(
    id: 'esri-topo',
    name: 'Esri Topographic',
    shortLabel: 'Terrain',
    url:
        'https://server.arcgisonline.com/ArcGIS/rest/services/World_Topo_Map/MapServer/tile/{z}/{y}/{x}',
    subdomains: <String>[],
    previewStyle: _LayerPreviewStyle.terrain,
  ),
];

const List<_MapLayerOption> _detailMapLayerOptions = [
  _MapLayerOption(
    id: 'google-hybrid',
    name: 'Google Hybrid',
    shortLabel: 'Hybrid',
    url: 'https://{s}.google.com/vt/lyrs=s,h&x={x}&y={y}&z={z}',
    subdomains: _googleTileSubdomains,
    previewStyle: _LayerPreviewStyle.hybrid,
  ),
  _MapLayerOption(
    id: 'osm',
    name: 'OpenStreetMap',
    shortLabel: 'OSM',
    url: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
    subdomains: _osmTileSubdomains,
    previewStyle: _LayerPreviewStyle.osm,
  ),
  _MapLayerOption(
    id: 'carto-dark',
    name: 'CartoDB Dark',
    shortLabel: 'Dark',
    url: 'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}.png',
    subdomains: _cartoTileSubdomains,
    previewStyle: _LayerPreviewStyle.dark,
  ),
  _MapLayerOption(
    id: 'carto-light',
    name: 'CartoDB Light',
    shortLabel: 'Light',
    url: 'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}.png',
    subdomains: _cartoTileSubdomains,
    previewStyle: _LayerPreviewStyle.light,
  ),
  _MapLayerOption(
    id: 'carto-voyager',
    name: 'CartoDB Voyager',
    shortLabel: 'Voyager',
    url:
        'https://{s}.basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}.png',
    subdomains: _cartoTileSubdomains,
    previewStyle: _LayerPreviewStyle.voyager,
  ),
  _MapLayerOption(
    id: 'esri-satellite',
    name: 'Esri Satellite',
    shortLabel: 'Esri Sat',
    url:
        'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
    subdomains: <String>[],
    previewStyle: _LayerPreviewStyle.esriSatellite,
  ),
  _MapLayerOption(
    id: 'stamen-toner',
    name: 'Stamen Toner',
    shortLabel: 'Toner',
    url: 'https://tiles.stadiamaps.com/tiles/stamen_toner/{z}/{x}/{y}.png',
    subdomains: <String>[],
    previewStyle: _LayerPreviewStyle.toner,
  ),
  _MapLayerOption(
    id: 'stamen-watercolor',
    name: 'Stamen Watercolor',
    shortLabel: 'Watercolor',
    url: 'https://tiles.stadiamaps.com/tiles/stamen_watercolor/{z}/{x}/{y}.jpg',
    subdomains: <String>[],
    previewStyle: _LayerPreviewStyle.watercolor,
  ),
];

enum _MapFilter { all, running, stop, inactive }

_MapLayerOption? _mapLayerOptionById(String? id) {
  final normalizedId = id?.trim();
  if (normalizedId == null || normalizedId.isEmpty) {
    return null;
  }

  for (final layer in [..._primaryMapLayerOptions, ..._detailMapLayerOptions]) {
    if (layer.id == normalizedId) {
      return layer;
    }
  }

  return null;
}

int _compareVehicleListOrder(VehicleSummary left, VehicleSummary right) {
  final byName = _vehicleDisplayName(
    left,
  ).toLowerCase().compareTo(_vehicleDisplayName(right).toLowerCase());
  return byName != 0 ? byName : left.id.compareTo(right.id);
}

String _animatedVehicleKey(VehicleSummary vehicle) => fleetVehicleKey(vehicle);

double _coordinateDistanceMeters({
  required double fromLatitude,
  required double fromLongitude,
  required double toLatitude,
  required double toLongitude,
}) {
  const earthRadiusMeters = 6371000.0;
  final deltaLatitude = _degreesToRadians(toLatitude - fromLatitude);
  final deltaLongitude = _degreesToRadians(toLongitude - fromLongitude);
  final startLatitudeRadians = _degreesToRadians(fromLatitude);
  final endLatitudeRadians = _degreesToRadians(toLatitude);

  final haversine = math.pow(math.sin(deltaLatitude / 2), 2) +
      math.cos(startLatitudeRadians) *
          math.cos(endLatitudeRadians) *
          math.pow(math.sin(deltaLongitude / 2), 2);
  final arc = 2 *
      math.atan2(
        math.sqrt(haversine.toDouble()),
        math.sqrt(1 - haversine.toDouble()),
      );
  return earthRadiusMeters * arc;
}

double _degreesToRadians(double degrees) {
  return degrees * (math.pi / 180);
}

String _vehicleDisplayName(VehicleSummary vehicle) {
  final name = vehicle.name.trim();
  if (name.isNotEmpty) {
    return name;
  }

  final plateNumber = vehicle.plateNumber.trim();
  if (plateNumber.isNotEmpty) {
    return plateNumber;
  }

  return 'Vehicle';
}

String _commandImeiFor(VehicleSummary vehicle, String fallbackImei) {
  final primary = vehicle.imei.trim();
  if (primary.isNotEmpty || vehicle.id.trim().isNotEmpty) {
    return primary;
  }

  return fallbackImei.trim();
}

String _vehicleCommandConnectionHint(VehicleSummary vehicle) {
  final deviceStatus = vehicle.deviceConnectionStatus?.trim().toLowerCase();
  if (deviceStatus != null && deviceStatus.isNotEmpty) {
    if (const <String>{
      'connected',
      'online',
      'active',
    }.contains(deviceStatus)) {
      return 'Online';
    }
    if (const <String>{
      'disconnected',
      'offline',
      'inactive',
    }.contains(deviceStatus)) {
      return 'Offline';
    }
  }

  if (_isInactiveVehicle(vehicle)) {
    return 'Offline';
  }
  if (_isRunningVehicle(vehicle)) {
    return 'Online';
  }

  final status = vehicle.status.trim();
  return status.isEmpty ? 'Status unknown' : status;
}

String? _findVehicleDetailValue(
  SuperadminVehicleDetails? details,
  List<String> aliases,
) {
  if (details == null || details.sections.isEmpty) {
    return null;
  }

  final fields = details.sections
      .expand((section) => section.rows)
      .toList(growable: false);
  final normalizedAliases = aliases
      .map(_normalizeVehicleDetailLookupKey)
      .where((alias) => alias.isNotEmpty)
      .toList(growable: false);

  for (final alias in normalizedAliases) {
    for (final field in fields) {
      final label = _normalizeVehicleDetailLookupKey(field.label);
      if (label == alias) {
        return field.value;
      }
    }
  }

  return null;
}

String _normalizeVehicleDetailLookupKey(String value) {
  return value.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
}

String _formatVehicleMetricDistance(
  String? raw, {
  double? fallback,
  int fractionDigits = 1,
  required UnitFormatter unitFormatter,
}) {
  final rawText = raw?.trim() ?? '';
  if (rawText.isNotEmpty) {
    final numeric = _parseVehicleDouble(rawText);
    if (numeric != null) {
      return '${_formatVehicleMetricNumber(numeric, fractionDigits)} ${unitFormatter.distanceLabel}';
    }

    return rawText;
  }

  if (fallback != null) {
    return '${_formatVehicleMetricNumber(fallback, fractionDigits)} ${unitFormatter.distanceLabel}';
  }

  return '--';
}

String _formatVehicleEngineHoursValue(double? value) {
  if (value == null || !value.isFinite) {
    return '--';
  }

  var hours = value.floor();
  var minutes = ((value - hours) * 60).round();
  if (minutes >= 60) {
    hours += minutes ~/ 60;
    minutes %= 60;
  }

  return '${hours}h ${minutes}m';
}

String _vehicleEventTitle(AppNotification event) {
  final category = event.category?.trim() ?? '';
  final title = event.title.trim();
  if (title.isEmpty || title.toLowerCase() == 'notification') {
    return category.isEmpty ? 'Vehicle event' : category;
  }

  return category.isEmpty ? title : '$title / $category';
}

String _vehicleEventSeverity(AppNotification event) {
  final severity = event.severity?.trim() ?? '';
  if (severity.isEmpty) {
    return 'INFO';
  }

  return severity.toUpperCase();
}

String _formatVehicleEventTime(DateTime? value, AppDateFormatter formatter) {
  if (value == null) {
    return '--:--';
  }

  return formatter.formatTime(value.toLocal());
}

String _formatVehicleEventDateTime(
  DateTime? value,
  AppDateFormatter formatter,
) {
  if (value == null) {
    return '--';
  }

  return formatter.formatDateTime(value.toLocal());
}

Map<String, Object?> _vehicleSensorTelemetryValues(VehicleSummary vehicle) {
  return <String, Object?>{
    'status': vehicle.status,
    'vehicleStatus': vehicle.status,
    'speed': vehicle.speed,
    'speedKph': vehicle.speed,
    'vehicleSpeed': vehicle.speed,
    'latitude': vehicle.latitude,
    'lat': vehicle.latitude,
    'longitude': vehicle.longitude,
    'lng': vehicle.longitude,
    'lon': vehicle.longitude,
    'distance': vehicle.distanceKm,
    'distanceKm': vehicle.distanceKm,
    'todayDistance': vehicle.distanceKm,
    'distanceToday': vehicle.distanceKm,
    'odometer': vehicle.odometerKm,
    'odometerKm': vehicle.odometerKm,
    'mileage': vehicle.odometerKm,
    'engineHours': vehicle.engineHours,
    'engineHoursToday': vehicle.engineHoursToday,
    'todayEngineHours': vehicle.engineHoursToday,
    'totalEngineHours': vehicle.totalEngineHours,
    'totalengineHours': vehicle.totalEngineHours,
    'hours': vehicle.totalEngineHours,
    'satellites': vehicle.satellites,
    'satelliteCount': vehicle.satellites,
    'heading': vehicle.headingDegrees,
    'course': vehicle.headingDegrees,
    'bearing': vehicle.headingDegrees,
    'headingDegrees': vehicle.headingDegrees,
    'ignition': vehicle.ignition,
    'ignitionStatus': vehicle.ignition,
    'engineOn': vehicle.ignition,
    'acc': vehicle.acc,
    'accessory': vehicle.acc,
    'accessoryOn': vehicle.acc,
    'connectionStatus': vehicle.deviceConnectionStatus,
    'deviceConnectionStatus': vehicle.deviceConnectionStatus,
    'lastSeenAt': vehicle.lastSeenAt,
    'updatedAt': vehicle.updatedAt,
    'serverTime': vehicle.serverTime ?? vehicle.updatedAt,
    'deviceTime': vehicle.deviceTime,
    'timestamp': vehicle.updatedAt,
  };
}

Map<String, String> _commandDefaultValues(
  VehicleSummary vehicle,
  List<SuperadminSystemVariable> systemVariables,
) {
  final values = <String, String>{};

  void addValue(String key, Object? value) {
    final trimmedKey = key.trim();
    if (trimmedKey.isEmpty || value == null) {
      return;
    }

    final stringValue = value is DateTime
        ? value.toUtc().toIso8601String()
        : value.toString().trim();
    if (stringValue.isEmpty) {
      return;
    }

    values[trimmedKey] = stringValue;
    values[trimmedKey.toUpperCase()] = stringValue;
  }

  for (final variable in systemVariables) {
    addValue(variable.key, variable.value);
    addValue(variable.name, variable.initialValue);
  }

  addValue('IMEI', vehicle.imei);
  if (vehicle.hasValidLocation) {
    addValue('LAT', vehicle.latitude.toStringAsFixed(6));
    addValue('LON', vehicle.longitude.toStringAsFixed(6));
  }
  addValue('SPEED', _formatVehicleMetricNumber(vehicle.speed, 0));
  addValue('TIMESTAMP', DateTime.now().toUtc().toIso8601String());

  return values;
}

Set<String> _extractCommandVariables(String template) {
  final variables = <String>{};
  for (final pattern in <RegExp>[
    RegExp(r'\{\{([A-Za-z_][A-Za-z0-9_]*)\}\}'),
    RegExp(r'\$\{([A-Za-z_][A-Za-z0-9_]*)\}'),
    RegExp(r'\{([A-Za-z_][A-Za-z0-9_]*)\}'),
  ]) {
    for (final match in pattern.allMatches(template)) {
      final name = match.group(1)?.trim() ?? '';
      if (name.isNotEmpty) {
        variables.add(name);
      }
    }
  }

  return variables;
}

String _resolveCommandTemplate(
  String template,
  Map<String, String> defaultValues,
) {
  var resolved = template;
  for (final variable in _extractCommandVariables(template)) {
    final value =
        defaultValues[variable] ?? defaultValues[variable.toUpperCase()];
    if (value == null) {
      continue;
    }

    resolved = resolved
        .replaceAll('{{$variable}}', value)
        .replaceAll('\${$variable}', value)
        .replaceAll('{$variable}', value);
  }

  return resolved;
}

List<SuperadminVehicleCommandEntry> _mergeVehicleCommandLists({
  required List<SuperadminVehicleCommandEntry> current,
  required List<SuperadminVehicleCommandEntry> incoming,
}) {
  var rows = current;
  for (final entry in incoming) {
    rows = _upsertVehicleCommandEntry(rows, entry);
  }

  final sorted = rows.toList(growable: false)
    ..sort((left, right) {
      final leftMs = left.displayTime?.toUtc().millisecondsSinceEpoch ?? 0;
      final rightMs = right.displayTime?.toUtc().millisecondsSinceEpoch ?? 0;
      return rightMs.compareTo(leftMs);
    });
  return sorted;
}

List<SuperadminVehicleCommandEntry> _upsertVehicleCommandEntry(
  List<SuperadminVehicleCommandEntry> rows,
  SuperadminVehicleCommandEntry entry,
) {
  final updated = <SuperadminVehicleCommandEntry>[];
  var inserted = false;
  for (final row in rows) {
    final sameCmdId =
        row.cmdId.trim().isNotEmpty && row.cmdId.trim() == entry.cmdId.trim();
    final sameIdentity = row.identity == entry.identity;
    if (sameCmdId || sameIdentity) {
      updated.add(_mergeVehicleCommandEntry(row, entry));
      inserted = true;
    } else {
      updated.add(row);
    }
  }

  if (!inserted) {
    updated.insert(0, entry);
  }

  return updated;
}

SuperadminVehicleCommandEntry _mergeVehicleCommandEntry(
  SuperadminVehicleCommandEntry base,
  SuperadminVehicleCommandEntry update,
) {
  String chooseString(String current, String next) {
    return next.trim().isEmpty ? current : next;
  }

  String? chooseNullableString(String? current, String? next) {
    final trimmed = next?.trim() ?? '';
    return trimmed.isEmpty ? current : trimmed;
  }

  return SuperadminVehicleCommandEntry(
    id: chooseString(base.id, update.id),
    cmdId: chooseString(base.cmdId, update.cmdId),
    imei: chooseString(base.imei, update.imei),
    command: chooseString(base.command, update.command),
    status: chooseString(base.status, update.status),
    vehicleId: update.vehicleId ?? base.vehicleId,
    requestedByRole: chooseNullableString(
      base.requestedByRole,
      update.requestedByRole,
    ),
    transport: chooseNullableString(base.transport, update.transport),
    source: chooseNullableString(base.source, update.source),
    queueId: chooseNullableString(base.queueId, update.queueId),
    connectedAtSend: update.connectedAtSend ?? base.connectedAtSend,
    requestedAt: update.requestedAt ?? base.requestedAt,
    queuedAt: update.queuedAt ?? base.queuedAt,
    sentAt: update.sentAt ?? base.sentAt,
    respondedAt: update.respondedAt ?? base.respondedAt,
    failedAt: update.failedAt ?? base.failedAt,
    timeoutAt: update.timeoutAt ?? base.timeoutAt,
    createdAt: update.createdAt ?? base.createdAt,
    responseRaw: chooseNullableString(base.responseRaw, update.responseRaw),
    responseHex: chooseNullableString(base.responseHex, update.responseHex),
    errorMessage: chooseNullableString(base.errorMessage, update.errorMessage),
    metadata: update.metadata.isNotEmpty ? update.metadata : base.metadata,
  );
}

bool _isTerminalVehicleCommandStatus(String status) {
  final upper = status.trim().toUpperCase();
  return upper == 'RESPONDED' ||
      upper == 'ENCODE_FAILED' ||
      upper == 'FAILED' ||
      upper == 'TIMEOUT' ||
      upper == 'ERROR';
}

bool _isFailedVehicleCommandStatus(String status) {
  final upper = status.trim().toUpperCase();
  return upper == 'ENCODE_FAILED' || upper == 'FAILED' || upper == 'ERROR';
}

String _vehicleCommandLatestStatusMessage(SuperadminVehicleCommandEntry entry) {
  final label = _vehicleCommandStatusLabel(entry.status);
  final rawResponse = entry.responseRaw?.trim() ?? '';
  final hexResponse = entry.responseHex?.trim() ?? '';
  final errorMessage = entry.errorMessage?.trim() ?? '';
  final response = rawResponse.isNotEmpty
      ? rawResponse
      : hexResponse.isNotEmpty
          ? hexResponse
          : null;
  final error = errorMessage.isEmpty ? null : errorMessage;

  if (error != null) {
    return '$label: $error';
  }
  if (response != null) {
    return '$label: $response';
  }

  return label;
}

String _vehicleCommandStatusLabel(String status) {
  switch (status.trim().toUpperCase()) {
    case 'REQUESTED':
      return 'Requested';
    case 'QUEUED':
      return 'Queued';
    case 'QUEUED_OFFLINE':
      return 'Queued until device reconnects';
    case 'SENT':
      return 'Sent to device, waiting for response';
    case 'DELIVERED':
      return 'Delivered';
    case 'RESPONDED':
      return 'Response received';
    case 'ENCODE_FAILED':
      return 'Encoder failed';
    case 'FAILED':
      return 'Failed';
    case 'TIMEOUT':
      return 'No response';
    case 'ERROR':
      return 'Error';
    default:
      final trimmed = status.trim();
      return trimmed.isEmpty ? 'Requested' : trimmed;
  }
}

DateTime? _vehicleSensorTelemetryUpdatedAt(VehicleSummary vehicle) {
  return liveVehicleReceiveTime(vehicle);
}

String _formatVehicleSensorUpdatedAt(
  DateTime value,
  AppDateFormatter formatter,
) {
  return formatter.formatDateTime(value.toLocal());
}

String _formatVehicleLogTime(DateTime? value, AppDateFormatter formatter) {
  if (value == null) {
    return '--:--:--';
  }

  return formatter.formatTimeWithSeconds(value);
}

String _formatVehicleLogDateTime(DateTime? value, AppDateFormatter formatter) {
  if (value == null) {
    return '--';
  }

  return formatter.formatDateTimeWithSeconds(value);
}

String _formatVehicleLogSpeed(
  double? value, {
  required UnitFormatter unitFormatter,
}) {
  if (value == null || !value.isFinite) {
    return '--';
  }

  return '${_formatVehicleMetricNumber(value, 0)} ${unitFormatter.speedLabel}';
}

String _formatVehicleLogCoordinate(double? value) {
  if (value == null || !value.isFinite) {
    return '--';
  }

  return value.toStringAsFixed(6);
}

String _formatVehicleLogLatLng(SuperadminVehicleLog log) {
  if (!log.hasCoordinates) {
    return '--';
  }

  return '${log.latitude!.toStringAsFixed(5)} / ${log.longitude!.toStringAsFixed(5)}';
}

String _formatVehicleLogBool(
  bool? value, {
  String trueLabel = 'On',
  String falseLabel = 'Off',
}) {
  if (value == null) {
    return '--';
  }

  return value ? trueLabel : falseLabel;
}

String _formatVehicleLogJson(Object? value) {
  if (value == null) {
    return 'null';
  }

  try {
    return const JsonEncoder.withIndent('  ').convert(value);
  } catch (_) {
    return value.toString();
  }
}

String _formatVehicleLogError(Object error) {
  final text = error.toString().trim();
  if (text.isEmpty) {
    return 'Failed to load vehicle logs.';
  }

  return text;
}

double? _parseVehicleDouble(String? raw) {
  final text = raw?.trim() ?? '';
  if (text.isEmpty) {
    return null;
  }

  final direct = double.tryParse(text);
  if (direct != null) {
    return direct;
  }

  final match = RegExp(r'-?\d+(?:\.\d+)?').firstMatch(text.replaceAll(',', ''));
  if (match == null) {
    return null;
  }

  return double.tryParse(match.group(0)!);
}

String _formatVehicleMetricNumber(double value, int fractionDigits) {
  final pattern = switch (fractionDigits) {
    0 => '#,##0',
    1 => '#,##0.0',
    2 => '#,##0.00',
    _ => '#,##0.${'0' * fractionDigits}',
  };

  return NumberFormat(pattern).format(value);
}

Uri _googleLocationLink(double latitude, double longitude) =>
    Uri.https('www.google.com', '/maps/search/', <String, String>{
      'api': '1',
      'query': '${latitude.toStringAsFixed(6)},${longitude.toStringAsFixed(6)}',
    });

Future<void> _openVehicleNavigation(
  BuildContext context,
  double latitude,
  double longitude,
) async {
  final uri = _googleLocationLink(latitude, longitude);
  try {
    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
  } on Exception {
    // Android can throw when it cannot resolve an external activity.
  }
  if (context.mounted) {
    ToastHelper.showError(
      context.mobileText('Unable to open navigation for this vehicle.'),
      context: context,
    );
  }
}

_VehicleMarkerStatus _vehicleMarkerStatus(VehicleSummary vehicle) {
  return switch (classifyLiveVehicle(vehicle)) {
    LiveVehicleStatus.running => _VehicleMarkerStatus.running,
    LiveVehicleStatus.stop => _VehicleMarkerStatus.stopped,
    LiveVehicleStatus.inactive => _VehicleMarkerStatus.inactive,
  };
}

Color _vehicleMarkerColor(_VehicleMarkerStatus status) {
  return switch (status) {
    _VehicleMarkerStatus.running => const Color(0xFF20B15A),
    _VehicleMarkerStatus.stopped => const Color(0xFFEF4444),
    _VehicleMarkerStatus.inactive => const Color(0xFF9CA3AF),
  };
}

Color _vehicleRippleColor(_VehicleMarkerStatus status) =>
    _vehicleMarkerColor(status);

bool _vehicleMarkerShowsRipple(_VehicleMarkerStatus status) =>
    status != _VehicleMarkerStatus.inactive;

bool _isRunningVehicle(VehicleSummary vehicle) =>
    classifyLiveVehicle(vehicle) == LiveVehicleStatus.running;

bool _isInactiveVehicle(VehicleSummary vehicle) =>
    classifyLiveVehicle(vehicle) == LiveVehicleStatus.inactive;
