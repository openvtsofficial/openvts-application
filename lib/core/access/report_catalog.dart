import '../../l10n/app_localizations.dart';

/// User permission catalog shared by authentication, assignments and navigation.
const reportCatalogVersion = 2;
const reportKeys = <String>{
  'r01',
  'r02',
  'r03',
  'r04',
  'r05',
  'r06',
  'r07',
  'r08',
  'r09',
  'r10',
  'r11',
  'r12',
  'r13'
};

enum UserReportKey {
  r01,
  r02,
  r03,
  r04,
  r05,
  r06,
  r07,
  r08,
  r09,
  r10,
  r11,
  r12,
  r13;

  static UserReportKey? parse(Object? raw) =>
      values.where((key) => key.name == raw).firstOrNull;
  String get code => name.toUpperCase();
  String title(AppLocalizations l) => switch (this) {
        r01 => l.jobR01,
        r02 => l.jobR02,
        r03 => l.jobR03,
        r04 => l.jobR04,
        r05 => l.jobR05,
        r06 => l.jobR06,
        r07 => l.jobR07,
        r08 => l.jobR08,
        r09 => l.jobR09,
        r10 => l.jobR10,
        r11 => l.jobR11,
        r12 => l.jobR12,
        r13 => l.jobR13,
      };
  bool get supportsJourney => index <= r05.index;
}

String reportTitle(AppLocalizations l, String key) {
  final report = UserReportKey.parse(key);
  return report == null ? key : '${report.code} · ${report.title(l)}';
}
