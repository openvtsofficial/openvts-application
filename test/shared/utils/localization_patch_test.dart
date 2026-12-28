import 'package:flutter_test/flutter_test.dart';
import 'package:open_vts/shared/utils/localization_patch.dart';

void main() {
  test('an unchanged timezone is omitted from a localization update', () {
    final patch = changedLocalizationFields(
      {'language': 'hi', 'timezoneOffset': '+05:30', 'mapZoom': 12},
      {'language': 'en', 'timezoneOffset': '+05:30', 'mapZoom': 12},
    );

    expect(patch, {'language': 'hi'});
  });

  test('a changed timezone is retained and an empty update stays empty', () {
    final before = {'language': 'en', 'timezoneOffset': '+05:30'};
    final next = {'language': 'en', 'timezoneOffset': '+00:00'};

    expect(
        changedLocalizationFields(next, before), {'timezoneOffset': '+00:00'});
    expect(changedLocalizationFields(before, before), isEmpty);
  });
}
