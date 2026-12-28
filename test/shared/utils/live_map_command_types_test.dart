import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/features/superadmin/models/superadmin_vehicle_model.dart';
import 'package:open_vts/shared/utils/live_map_command_types.dart';

SuperadminCustomCommand mapping(
        String id, int model, int type, String name, String payload,
        {bool active = true}) =>
    SuperadminCustomCommand(
      id: id,
      deviceTypeId: model,
      commandTypeId: type,
      commandTypeName: name,
      command: payload,
      isActive: active,
    );

void main() {
  test('selecting a purpose resolves the selected model payload', () {
    final choices = liveMapCommandTypeChoices([
      mapping('1', 6, 10, 'Engine Stop', 'RELAY,1#'),
      mapping('2', 7, 10, 'Engine Stop', 'STOP,1#'),
      mapping('3', 6, 11, 'Engine Resume', 'RELAY,0#'),
      mapping('4', 6, 10, 'Engine Stop', 'OLD-STOP', active: false),
    ], selectedDeviceTypeId: 6);
    expect(choices.map((choice) => choice.title),
        ['Engine Resume', 'Engine Stop']);
    expect(choices.last.command?.command, 'RELAY,1#');
  });

  test('conflicting enabled mappings keep one purpose but no sendable payload',
      () {
    final choices = liveMapCommandTypeChoices([
      mapping('1', 6, 10, 'Engine Stop', 'RELAY,1#'),
      mapping('2', 6, 10, 'Engine Stop', 'STOP,1#'),
    ], selectedDeviceTypeId: 6);
    expect(choices, hasLength(1));
    expect(choices.single.isConflicted, isTrue);
    expect(choices.single.command, isNull);
  });

  test('repeated API row does not create a false conflict', () {
    final row = mapping('1', 6, 10, 'Engine Stop', 'RELAY,1#');
    final choices =
        liveMapCommandTypeChoices([row, row], selectedDeviceTypeId: 6);
    expect(choices.single.command?.command, 'RELAY,1#');
  });

  test('different purposes remain selectable even when payload bytes match',
      () {
    final choices = liveMapCommandTypeChoices([
      mapping('1', 6, 10, 'Check Relay', 'RELAY#'),
      mapping('2', 6, 11, 'Read Relay', 'RELAY#'),
    ], selectedDeviceTypeId: 6);
    expect(choices, hasLength(2));
    expect(choices.every((choice) => choice.command != null), isTrue);
  });
}
