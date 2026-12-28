import '../../features/superadmin/models/superadmin_vehicle_model.dart';

class LiveMapCommandTypeChoice {
  const LiveMapCommandTypeChoice({
    required this.key,
    required this.title,
    required this.mappings,
  });

  final String key;
  final String title;
  final List<SuperadminCustomCommand> mappings;

  SuperadminCustomCommand? get command =>
      mappings.length == 1 ? mappings.single : null;
  bool get isConflicted => mappings.length > 1;
}

/// A command type is one purpose. Resolve its payload only when the selected
/// model has exactly one enabled mapping for that purpose.
List<LiveMapCommandTypeChoice> liveMapCommandTypeChoices(
  List<SuperadminCustomCommand> raw, {
  required int selectedDeviceTypeId,
}) {
  final grouped = <String, List<SuperadminCustomCommand>>{};
  final seenIds = <String>{};
  for (final command in raw) {
    if (!command.isActive || command.deviceTypeId != selectedDeviceTypeId) {
      continue;
    }
    final id = command.id.trim();
    if (id.isNotEmpty && !seenIds.add(id)) continue;
    final typeId = command.commandTypeId;
    final typeName = command.commandTypeName?.trim() ?? '';
    if (typeId == null || typeName.isEmpty) continue;
    grouped.putIfAbsent('type:$typeId', () => []).add(command);
  }
  final choices = grouped.entries
      .map((entry) => LiveMapCommandTypeChoice(
            key: entry.key,
            title: entry.value.first.commandTypeName!.trim(),
            mappings: List.unmodifiable(entry.value),
          ))
      .toList(growable: false);
  choices
      .sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
  return choices;
}
