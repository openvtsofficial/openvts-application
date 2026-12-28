class VehicleCamera {
  const VehicleCamera(this.number, this.name, {this.profile = 'jt808'});
  final int number;
  final String name, profile;
  bool get isTeltonika =>
      profile == 'teltonika-keepcam' || profile == 'teltonika-procam';
  static const limits = {
    'jt808': 64,
    'teltonika-procam': 6,
    'teltonika-keepcam': 3
  };

  static List<VehicleCamera> parse(Object? meta, String imei) {
    if (meta is! Map || imei.trim().isEmpty) return const [];
    final value = meta['videoDashcam'];
    if (value is! Map) return const [];
    final terminal = value['terminalImei'], channels = value['channels'];
    final profile = value['profile'] ?? 'jt808';
    if (terminal is! String ||
        !RegExp(r'^(?!0{12}$)\d{12}$').hasMatch(terminal) ||
        (value['useVehicleImei'] ?? true) != (terminal == imei.trim()) ||
        channels is! List ||
        profile is! String ||
        !limits.containsKey(profile) ||
        channels.length > limits[profile]!) {
      return const [];
    }
    final seen = <int>{};
    final result = <VehicleCamera>[];
    for (final entry in channels.whereType<Map>()) {
      final id = entry['channel'];
      if (id is! int || id < 1 || id > 255 || !seen.add(id)) continue;
      final name =
          entry['name'] is String ? (entry['name'] as String).trim() : '';
      result.add(VehicleCamera(id, String.fromCharCodes(name.runes.take(60)),
          profile: profile));
    }
    return List.unmodifiable(result);
  }
}

bool isCameraField(String key) => key.trim().toLowerCase() == 'videodashcam';
Map<String, dynamic> editableVehicleFields(Map<String, dynamic> data) => {
      for (final e in data.entries)
        if (!isCameraField(e.key) && e.value is String) e.key: e.value,
    };

/// Only flat text is editable. The backend owns videoDashcam and preserves it
/// separately. Other structured values must round-trip with their original types.
Map<String, dynamic> vehicleMetadataForSave(
        Map<String, dynamic> original, Map<String, dynamic> text) =>
    {
      for (final e in text.entries)
        if (!isCameraField(e.key)) e.key: e.value,
      for (final e in original.entries)
        if (!isCameraField(e.key) && e.value is! String) e.key: e.value,
    };
