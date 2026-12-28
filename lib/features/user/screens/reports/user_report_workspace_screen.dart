import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/date_time_formatter.dart';
import '../../../../shared/helpers/mobile_text.dart';
import '../../../../shared/helpers/widget_localizations.dart';
import '../../../../shared/widgets/open_vts_date_time_range_selector.dart';
import '../../../../shared/widgets/open_vts_page_scaffold.dart';
import '../../controllers/user_report_controller.dart';
import '../../models/user_report_model.dart';
import 'report_choice_sheet.dart';
import 'report_jobs.dart';

class UserReportWorkspaceScreen extends ConsumerWidget {
  const UserReportWorkspaceScreen({required this.reportKey, super.key});
  final UserReportKey reportKey;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.widgetL10n;
    if (!ref.watch(allowedReportsProvider).contains(reportKey)) {
      return OpenVtsPageScaffold(
          title: l.reportsTitle,
          body: Center(
              child: Text(context.mobileText(
                  'This report is not available for your account.'))));
    }
    final controller = ref.watch(userReportControllerProvider);
    return _Workspace(reportKey, controller,
        key: ValueKey((reportKey, controller)));
  }
}

class _Workspace extends StatefulWidget {
  const _Workspace(this.report, this.controller, {super.key});
  final UserReportKey report;
  final UserReportController controller;
  @override
  State<_Workspace> createState() => _FormState();
}

class _FormState extends State<_Workspace> {
  UserReportKey get report => widget.report;
  bool get logs => report == UserReportKey.r08;
  bool get activity => report == UserReportKey.r11;
  bool get sensors => report == UserReportKey.r06;
  bool get places => report == UserReportKey.r03;
  DateTime start = DateUtils.dateOnly(DateTime.now()),
      end = DateUtils.dateOnly(DateTime.now());
  bool busy = false,
      timed = false,
      daily = false,
      failed = false,
      optionsError = false,
      selecting = false;
  TimeOfDay low = const TimeOfDay(hour: 8, minute: 0),
      high = const TimeOfDay(hour: 18, minute: 0);
  String mode = 'single';
  Json? options;
  List<Json> vehicles = [], selection = [];
  int revision = 0;
  final numbers = <String, String>{};

  @override
  void initState() {
    super.initState();
    defaults();
  }

  void defaults() {
    start = end = DateUtils.dateOnly(DateTime.now());
    low = const TimeOfDay(hour: 8, minute: 0);
    high = const TimeOfDay(hour: 18, minute: 0);
    timed = daily = failed = optionsError = false;
    mode = 'single';
    vehicles = [];
    selection = [];
    numbers
      ..clear()
      ..addAll({
        'speedLimit': '80',
        'poiRadius': '100',
        for (final entry in ReportInput.qualityLimits.entries)
          entry.key: entry.value.$1.toString()
      });
    revision++;
  }

  void clearScope() {
    vehicles = [];
    if (sensors) selection = [];
    numbers.removeWhere(
        (name, _) => name.startsWith('low-') || name.startsWith('high-'));
    failed = optionsError = false;
  }

  Json? get scope {
    if (activity) return null;
    if (mode == 'all') return {'mode': mode};
    if (vehicles.isEmpty) return null;
    return {
      'mode': mode,
      if (mode == 'multiple')
        'vehicleIds': [for (final row in vehicles) row['id'].toString()]
      else if (mode == 'group')
        'groupId': vehicles.first['id'].toString()
      else
        'vehicleId': vehicles.first['id'].toString()
    };
  }

  String hm(TimeOfDay time) =>
      '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  num? number(String field) =>
      num.tryParse((numbers[field] ?? '').trim().replaceAll(',', '.'));
  ReportInput get input => ReportInput(
          report: report,
          start: start,
          end: end,
          timed: timed,
          scope: scope,
          filters: {
            if (daily) ...{'dailyStart': hm(low), 'dailyEnd': hm(high)},
            if (activity)
              'userScope': selection.isEmpty
                  ? {'mode': 'self'}
                  : selection.first['id'] == '*'
                      ? {'mode': 'all'}
                      : {
                          'mode': 'selected',
                          'userIds': [for (final user in selection) user['id']]
                        },
            if (places) ...{
              'landmarkKeys': [for (final row in selection) row['key']],
              'poiRadius': number('poiRadius')
            },
            if (report == UserReportKey.r04 || report == UserReportKey.r10)
              'speedLimit': number('speedLimit'),
            if (sensors)
              'selections': [
                for (final row in selection)
                  {
                    'id': row['id'],
                    'updatedAt': row['updatedAt'],
                    for (final field in ['low', 'high'])
                      if ((numbers['$field-${row['id']}'] ?? '')
                          .trim()
                          .isNotEmpty)
                        field: number('$field-${row['id']}') ?? double.nan,
                  }
              ],
            if (report == UserReportKey.r09)
              for (final name in ReportInput.qualityLimits.keys)
                name: number(name),
          });

  Future<void> chooseVehicles() async {
    final l = context.widgetL10n;
    setState(() {
      selecting = true;
      optionsError = false;
    });
    try {
      options ??= await widget.controller.options(report);
      if (!mounted) return;
      setState(() => selecting = false);
      final group = mode == 'group', multi = mode == 'multiple';
      final result = await pickReportItems(context,
          title: group
              ? l.reportsScopeSelectGroup
              : multi
                  ? l.reportsScopeSelectVehicles
                  : l.reportsScopeSelectVehicle,
          items: objects(options![group ? 'groups' : 'vehicles']),
          max: multi ? null : 1,
          selected: vehicles);
      if (result != null && mounted) {
        setState(() {
          clearScope();
          vehicles = result;
        });
      }
    } catch (_) {
      options = null;
      if (mounted) setState(() => optionsError = true);
    } finally {
      if (mounted) setState(() => selecting = false);
    }
  }

  Future<void> chooseMore() async {
    final l = context.widgetL10n;
    final result = await pickReportItems(context,
        title: activity
            ? l.users
            : places
                ? l.jobPlaces
                : l.jobSensor,
        search: (q, after, stop) => widget.controller
            .lookup(report, q, scope: scope, after: after, stop: stop),
        selected: selection,
        max: places
            ? 50
            : sensors
                ? 64
                : 1000,
        users: activity,
        sensors: sensors);
    if (result == null || !mounted) return;
    setState(() {
      selection = result;
      if (sensors) {
        numbers.removeWhere((name, _) =>
            name.contains('-') &&
            !result.any((row) => name.endsWith('-${row['id']}')));
      }
    });
  }

  Future<void> changeTime(bool first) async {
    final t =
        await showTimePicker(context: context, initialTime: first ? low : high);
    if (t != null && mounted) {
      setState(() {
        if (first) {
          low = t;
        } else {
          high = t;
        }
      });
    }
  }

  Future<void> generate() async {
    if (busy || selecting || !input.valid) return;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      busy = true;
      failed = false;
    });
    try {
      final job = await widget.controller.create(input);
      if (mounted) await openReport(context, job);
    } catch (_) {
      if (mounted) setState(() => failed = true);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Widget numeric(String field, String label,
      {String? hint, bool decimal = false}) {
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: TextFormField(
            key: ValueKey((revision, field)),
            initialValue: numbers[field],
            keyboardType: TextInputType.numberWithOptions(
                decimal: decimal, signed: field.contains('-')),
            decoration: InputDecoration(
                labelText: label, helperText: hint, helperMaxLines: 2),
            onChanged: (v) => setState(() => numbers[field] = v)));
  }

  Widget picker(String label, String text, IconData icon, VoidCallback? tap) =>
      Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              shape: RoundedRectangleBorder(
                  side: BorderSide(
                      color: Theme.of(context).colorScheme.outlineVariant),
                  borderRadius: BorderRadius.circular(12)),
              leading: Icon(icon, size: 22),
              title: Text(text, maxLines: 2, overflow: TextOverflow.ellipsis),
              subtitle: text == label ? null : Text(label),
              trailing: const Icon(Icons.expand_more_rounded),
              enabled: tap != null,
              onTap: tap));

  @override
  Widget build(BuildContext context) {
    final l = context.widgetL10n, theme = Theme.of(context);
    final modes = {
      'single': l.reportsScopeSingle,
      'multiple': l.reportsScopeMultiple,
      'group': l.reportsScopeGroup,
      'all': l.reportsScopeAll
    };
    final prompt = mode == 'group'
        ? l.reportsScopeSelectGroup
        : mode == 'multiple'
            ? l.reportsScopeSelectVehicles
            : l.reportsScopeSelectVehicle;
    final more = activity
        ? l.users
        : places
            ? l.jobPlaces
            : l.jobSensor;
    final ready = input.valid;
    final qualityLabels = {
      'gapMinutes': l.jobGap,
      'delayMinutes': l.jobDelay,
      'quietHours': l.jobQuiet,
      'jumpKph': l.jobJump,
      'driftMeters': l.jobDrift
    };
    final submit = FilledButton.icon(
        onPressed: ready && !busy && !selecting ? generate : null,
        icon: busy
            ? const SizedBox.square(
                dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
            : const Icon(Icons.description_outlined),
        label: Text(busy ? l.reportsGenerating : l.reportsGenerate));
    final tight = MediaQuery.sizeOf(context).height -
            MediaQuery.viewInsetsOf(context).bottom <
        480;
    return OpenVtsPageScaffold(
        title: report.code,
        actions: [
          IconButton(
              tooltip: l.jobSaved,
              onPressed: busy ? null : () => openSavedReports(context),
              icon: const Icon(Icons.history_rounded)),
          IconButton(
              tooltip: l.reportsReset,
              onPressed: busy || selecting ? null : () => setState(defaults),
              icon: const Icon(Icons.restart_alt_rounded))
        ],
        body: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                          child: AbsorbPointer(
                              absorbing: busy || selecting,
                              child: ListView(
                                  keyboardDismissBehavior:
                                      ScrollViewKeyboardDismissBehavior.onDrag,
                                  children: [
                                    Text(report.title(l),
                                        style: theme.textTheme.titleLarge),
                                    const SizedBox(height: 14),
                                    if (!activity) ...[
                                      if (!logs)
                                        Padding(
                                            padding: const EdgeInsets.only(
                                                bottom: 12),
                                            child:
                                                DropdownButtonFormField<String>(
                                                    key: ValueKey(revision),
                                                    initialValue: mode,
                                                    isExpanded: true,
                                                    decoration: InputDecoration(
                                                        labelText: l.vehicles),
                                                    items: [
                                                      for (final item
                                                          in modes.entries)
                                                        DropdownMenuItem(
                                                            value: item.key,
                                                            child: Text(
                                                                item.value,
                                                                maxLines: 1,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis))
                                                    ],
                                                    onChanged: (value) {
                                                      if (value != null &&
                                                          mode != value) {
                                                        setState(() {
                                                          mode = value;
                                                          clearScope();
                                                        });
                                                      }
                                                    })),
                                      if (mode != 'all')
                                        picker(
                                            prompt,
                                            vehicles.isEmpty
                                                ? prompt
                                                : vehicles.length == 1
                                                    ? choiceName(vehicles.first)
                                                    : l.reportsScopeNVehiclesSelected(
                                                        vehicles.length),
                                            mode == 'group'
                                                ? Icons.folder_outlined
                                                : Icons.directions_car_outlined,
                                            chooseVehicles),
                                      if (selecting)
                                        const LinearProgressIndicator(),
                                      if (optionsError)
                                        TextButton.icon(
                                            icon: const Icon(Icons.refresh),
                                            label: Text(l.retry),
                                            onPressed: chooseVehicles),
                                    ],
                                    if (activity || places || sensors)
                                      picker(
                                          more,
                                          selection.isEmpty
                                              ? (activity ? l.jobMine : more)
                                              : selection.length == 1
                                                  ? choiceName(selection.first)
                                                  : '$more · ${selection.length}',
                                          activity
                                              ? Icons.person_outline
                                              : places
                                                  ? Icons.place_outlined
                                                  : Icons.sensors_rounded,
                                          sensors && scope == null
                                              ? null
                                              : chooseMore),
                                    if (logs)
                                      picker(
                                          l.date,
                                          const DateTimeFormatter()
                                              .formatDate(start),
                                          Icons.event_outlined, () async {
                                        final result = await showDatePicker(
                                            context: context,
                                            initialDate: start,
                                            firstDate: DateTime(2000),
                                            lastDate: DateTime.now());
                                        if (result != null && mounted) {
                                          setState(() => start = end = result);
                                        }
                                      })
                                    else ...[
                                      OpenVtsDateTimeRangeField(
                                          key: ValueKey((revision, timed)),
                                          label: l.dateRangeSelect,
                                          value: OpenVtsDateTimeRange(
                                              start: start, end: end),
                                          lastDate: DateTime.now(),
                                          dateTimeEnabled: timed,
                                          onChanged: (range) => setState(() {
                                                if (range.isComplete) {
                                                  start = range.start!;
                                                  end = range.end!;
                                                }
                                              })),
                                      SwitchListTile.adaptive(
                                          contentPadding: EdgeInsets.zero,
                                          title: Text(l.jobTimestamp),
                                          value: timed,
                                          onChanged: (v) => setState(() {
                                                timed = v;
                                                if (v) {
                                                  daily = false;
                                                  end = DateUtils.isSameDay(
                                                          end, DateTime.now())
                                                      ? DateTime.now()
                                                      : DateTime(
                                                          end.year,
                                                          end.month,
                                                          end.day,
                                                          23,
                                                          59,
                                                          59);
                                                } else {
                                                  start =
                                                      DateUtils.dateOnly(start);
                                                  end = DateUtils.dateOnly(end);
                                                }
                                              })),
                                    ],
                                    if (!timed)
                                      SwitchListTile.adaptive(
                                          contentPadding: EdgeInsets.zero,
                                          title: Text(l.jobDaily),
                                          value: daily,
                                          onChanged: (v) =>
                                              setState(() => daily = v)),
                                    if (daily)
                                      Wrap(spacing: 8, children: [
                                        OutlinedButton(
                                            onPressed: () => changeTime(true),
                                            child: Text(
                                                '${l.dateRangeFrom}  ${const DateTimeFormatter().formatClock(low.hour, low.minute)}')),
                                        OutlinedButton(
                                            onPressed: () => changeTime(false),
                                            child: Text(
                                                '${l.dateRangeTo}  ${const DateTimeFormatter().formatClock(high.hour, high.minute)}'))
                                      ]),
                                    if (places)
                                      numeric('poiRadius', l.jobRadius,
                                          hint: '1 – 10,000'),
                                    if (report == UserReportKey.r04 ||
                                        report == UserReportKey.r10)
                                      numeric('speedLimit', l.jobSpeed,
                                          decimal: report == UserReportKey.r04,
                                          hint: report == UserReportKey.r10
                                              ? '1 – 250'
                                              : '0.01 – 999'),
                                    if (sensors)
                                      for (final row in selection)
                                        if (['INT', 'FLOAT']
                                            .contains(row['dataType'])) ...[
                                          Text(choiceName(row),
                                              style:
                                                  theme.textTheme.titleSmall),
                                          Row(children: [
                                            Expanded(
                                                child: numeric(
                                                    'low-${row['id']}',
                                                    l.jobMin,
                                                    decimal: true)),
                                            const SizedBox(width: 8),
                                            Expanded(
                                                child: numeric(
                                                    'high-${row['id']}',
                                                    l.jobMax,
                                                    decimal: true))
                                          ])
                                        ],
                                    if (report == UserReportKey.r09)
                                      ExpansionTile(
                                          maintainState: true,
                                          tilePadding: EdgeInsets.zero,
                                          title: Text(l.jobAdvanced),
                                          children: [
                                            for (final field in ReportInput
                                                .qualityLimits.entries)
                                              numeric(field.key,
                                                  qualityLabels[field.key]!,
                                                  hint:
                                                      '${field.value.$2} – ${field.value.$3}')
                                          ]),
                                    if (!ready && (scope != null || activity))
                                      Text(l.jobReview,
                                          style: theme.textTheme.bodySmall),
                                    if (failed) Text(l.jobCreateError),
                                    if (failed)
                                      TextButton.icon(
                                          onPressed: () =>
                                              openSavedReports(context),
                                          label: Text(l.jobCheck),
                                          icon: const Icon(
                                              Icons.history_rounded)),
                                    const SizedBox(height: 10),
                                    if (tight) submit,
                                  ]))),
                      if (!tight) submit,
                    ]))));
  }
}
