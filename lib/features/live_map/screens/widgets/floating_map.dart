part of '../live_map_screen.dart';

/// Only the map that requested PiP owns the callback. Other map routes can
/// stay mounted below it without taking over the active Android window.
class _MapPip extends ChangeNotifier {
  static const _channel = MethodChannel('openvts/map_pip');
  (String, LiveMapRole, String?)? scope;
  ({int id, String scope})? selection;
  bool video = false;
  bool get active => scope != null;

  Future<bool> _request(String method) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return false;
    try {
      return await _channel.invokeMethod<bool>(method) ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  Future<bool> supported() => _request('supported');

  Future<bool> enter(
      (String, LiveMapRole, String?) owner, ({int id, String scope})? selected,
      {bool video = false}) async {
    if (active) return false;
    scope = owner;
    selection = selected;
    this.video = video;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'changed' && call.arguments == false) {
        _exit();
      }
    });
    final accepted = await _request(video ? 'enterVideo' : 'enter');
    if (!accepted) _exit();
    return accepted;
  }

  void _exit() {
    if (!active) return;
    scope = null;
    selection = null;
    video = false;
    _channel.setMethodCallHandler(null);
    notifyListeners();
  }

  @override
  void dispose() {
    if (active) _channel.setMethodCallHandler(null);
    scope = null;
    super.dispose();
  }
}

class _FloatingMapStatus extends ConsumerWidget {
  const _FloatingMapStatus({
    required this.vehicle,
    required this.focused,
    required this.connected,
    required this.count,
  });

  final VehicleSummary? vehicle;
  final bool focused, connected;
  final int count;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = vehicle;
    final hasFix = current != null && _mapPositionAvailable(current);
    final label = !connected
        ? context.mobileText('Live tracking reconnecting…')
        : !focused
            ? context.mobileText('{value1} vehicles', {'value1': '$count'})
            : current == null
                ? context.mobileText('Waiting for vehicle…')
                : !hasFix
                    ? context.mobileText('Waiting for GPS location')
                    : _vehicleDisplayName(current);
    return IgnorePointer(
      child: DecoratedBox(
        key: const ValueKey('floating-map-status'),
        decoration: BoxDecoration(
          color: const Color(0xED17202A),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: DefaultTextStyle(
            style: const TextStyle(
                color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(connected ? Icons.sensors_rounded : Icons.sync_rounded,
                  color: connected
                      ? const Color(0xFF71E5AC)
                      : const Color(0xFFFFC475),
                  size: 14),
              const SizedBox(width: 5),
              Flexible(child: Text(label)),
              if (connected && hasFix) ...[
                const SizedBox(width: 8),
                Flexible(
                    child: Text(
                        _mapSpeed(current, ref.watch(unitFormatterProvider)))),
              ]
            ]),
          ),
        ),
      ),
    );
  }
}
