import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../core/api/api_client.dart';
import '../../../../shared/helpers/widget_localizations.dart';
import '../../../../shared/widgets/open_vts_search_field.dart';
import '../../models/user_report_model.dart';

typedef ChoiceSearch = Future<Json> Function(
    String query, String? after, ApiReadCancellation stop);

Future<List<Json>?> pickReportItems(
  BuildContext context, {
  required String title,
  List<Json>? items,
  ChoiceSearch? search,
  List<Json> selected = const [],
  int? max,
  bool users = false,
  bool sensors = false,
}) =>
    showModalBottomSheet<List<Json>>(
        context: context,
        useSafeArea: true,
        isScrollControlled: true,
        builder: (ctx) => Padding(
            padding:
                EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
            child: FractionallySizedBox(
                heightFactor: 0.91,
                child: _ChoiceSheet(
                    title, items, search, selected, max, users, sensors))));

class _ChoiceSheet extends StatefulWidget {
  const _ChoiceSheet(this.title, this.items, this.search, this.selected,
      this.max, this.users, this.sensors);
  final String title;
  final List<Json>? items;
  final ChoiceSearch? search;
  final List<Json> selected;
  final int? max;
  final bool users, sensors;
  @override
  State<_ChoiceSheet> createState() => _ChoiceState();
}

String choiceName(Json row) => [
      if (row['vehicle'] != null) row['vehicle'],
      row['name'] ??
          row['username'] ??
          row['plateNumber'] ??
          row['imei'] ??
          row['id']
    ].join(' · ');

class _ChoiceState extends State<_ChoiceSheet> {
  String id(Json row) => (row['key'] ?? row['id']).toString();
  late final chosen = {for (final row in widget.selected) id(row): row};
  List<Json> visible = [];
  String query = '';
  String? cursor;
  bool busy = false, failed = false, more = false, allAllowed = false;
  Timer? timer;
  ApiReadCancellation? stop;
  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  void dispose() {
    timer?.cancel();
    stop?.cancel();
    super.dispose();
  }

  void update(String value) {
    timer?.cancel();
    stop?.cancel();
    query = value.trim();
    if (widget.items != null) {
      load();
      return;
    }
    setState(() {
      busy = true;
      failed = false;
      visible = [];
      cursor = null;
    });
    timer = Timer(const Duration(milliseconds: 320), load);
  }

  Future<void> load({String? after}) async {
    if (widget.items != null) {
      final needle = query.toLowerCase();
      setState(() => visible = needle.isEmpty
          ? widget.items!
          : widget.items!
              .where((row) => ['name', 'plateNumber', 'imei'].any((field) =>
                  row[field]?.toString().toLowerCase().contains(needle) ==
                  true))
              .toList());
      return;
    }
    stop?.cancel();
    final op = stop = ApiReadCancellation();
    setState(() {
      busy = true;
      failed = false;
    });
    try {
      final data = await widget.search!(query, after, op);
      if (!mounted || op.token.isCancelled) return;
      final items = objects(data['items']);
      setState(() {
        visible = [if (after != null) ...visible, ...items];
        allAllowed = data['canIncludeSubUsers'] == true;
        more = data['hasMore'] == true || data['more'] == true;
        cursor = data['nextCursor']?.toString();
        if (cursor == after || cursor == '') cursor = null;
      });
    } catch (_) {
      if (mounted && !op.token.isCancelled) setState(() => failed = true);
    } finally {
      if (mounted && !op.token.isCancelled) setState(() => busy = false);
    }
  }

  void toggle(Json row) {
    if (widget.max == 1) {
      Navigator.pop(context, [row]);
      return;
    }
    final key = id(row);
    setState(() {
      if (chosen.remove(key) == null) {
        chosen.remove('*');
        chosen[key] = row;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.widgetL10n;
    return SafeArea(
        top: false,
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: LayoutBuilder(builder: (context, box) {
              // On a short screen leave room for matches above the software keyboard.
              final compact = box.maxHeight <
                  220 + MediaQuery.textScalerOf(context).scale(48);
              final multiple = widget.max != 1;
              void confirm() => Navigator.pop(context, chosen.values.toList());
              return Column(children: [
                Expanded(
                    child: CustomScrollView(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        slivers: [
                      PinnedHeaderSliver(
                          child: Material(
                              color: Theme.of(context)
                                      .bottomSheetTheme
                                      .backgroundColor ??
                                  Theme.of(context).colorScheme.surface,
                              child: Column(children: [
                                if (!compact)
                                  Row(children: [
                                    Expanded(
                                        child: Text(widget.title,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium)),
                                    CloseButton(
                                        onPressed: () => Navigator.pop(context))
                                  ]),
                                Row(
                                    key: const ValueKey('report-choice-search'),
                                    children: [
                                      Expanded(
                                          child: OpenVtsSearchField(
                                              hintText: widget.items == null
                                                  ? l.search
                                                  : l.reportsScopeSearchHint,
                                              onChanged: update)),
                                      if (compact && multiple)
                                        IconButton(
                                            tooltip:
                                                '${l.reportsScopeDone} · ${chosen.length}',
                                            icon:
                                                const Icon(Icons.check_rounded),
                                            onPressed: confirm),
                                      if (compact)
                                        CloseButton(
                                            onPressed: () =>
                                                Navigator.pop(context))
                                    ]),
                                if (busy) const LinearProgressIndicator(),
                              ]))),
                      SliverList.builder(
                          itemCount: visible.length + 2,
                          itemBuilder: (context, i) {
                            if (i == 0) {
                              if (widget.users && allAllowed && query.isEmpty) {
                                return ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    title: Text(l.jobEveryone),
                                    leading: const Icon(Icons.groups_outlined),
                                    onTap: () => Navigator.pop(context, [
                                          <String, dynamic>{
                                            'id': '*',
                                            'name': l.jobEveryone
                                          }
                                        ]));
                              }
                              return const SizedBox.shrink();
                            }
                            if (i > visible.length) {
                              if (busy) return const SizedBox.shrink();
                              if (failed || cursor != null) {
                                return TextButton(
                                    onPressed: () => load(after: cursor),
                                    child: Text(failed ? l.retry : l.jobNext));
                              }
                              if (more || visible.isEmpty) {
                                return Padding(
                                    padding: const EdgeInsets.all(20),
                                    child: Text(
                                        more ? l.jobNarrow : l.reportsNoResults,
                                        textAlign: TextAlign.center));
                              }
                              return const SizedBox.shrink();
                            }
                            final row = visible[i - 1],
                                selected = chosen.containsKey(id(row));
                            final locked = !selected &&
                                widget.max != 1 &&
                                (widget.max != null &&
                                        chosen.length >= widget.max! ||
                                    widget.sensors &&
                                        chosen.values
                                                .where((item) =>
                                                    item['vehicleId'] ==
                                                    row['vehicleId'])
                                                .length >=
                                            12);
                            final sub = [
                              row['plateNumber'],
                              row['imei'],
                              row['username'],
                              row['type'],
                              row['unit'],
                              row['dataType'],
                              if (row['vehicleCount'] != null)
                                '${l.vehicles} · ${row['vehicleCount']}'
                            ]
                                .whereType<String>()
                                .where(
                                    (v) => v.isNotEmpty && v != choiceName(row))
                                .join(' · ');
                            return ListTile(
                                contentPadding: EdgeInsets.zero,
                                enabled: !locked,
                                title: Text(choiceName(row)),
                                subtitle: sub.isEmpty ? null : Text(sub),
                                trailing: Icon(selected
                                    ? Icons.check_circle_rounded
                                    : widget.max == 1
                                        ? Icons.chevron_right_rounded
                                        : Icons.radio_button_unchecked_rounded),
                                onTap: locked ? null : () => toggle(row));
                          }),
                    ])),
                if (!compact && multiple)
                  Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(children: [
                        Flexible(
                            child: TextButton(
                                onPressed: () => setState(() => chosen.clear()),
                                child: Text(l.reset))),
                        const SizedBox(width: 8),
                        Expanded(
                            child: FilledButton(
                                onPressed: confirm,
                                child: Text(
                                    '${l.reportsScopeDone} · ${chosen.length}')))
                      ])),
              ]);
            })));
  }
}
