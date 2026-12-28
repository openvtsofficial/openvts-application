import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/access/workspace_scope_provider.dart';
import '../../../../core/utils/date_time_formatter.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/helpers/toast_helper.dart';
import '../../../../shared/helpers/widget_localizations.dart';
import '../../../../shared/widgets/open_vts_page_scaffold.dart';
import '../../controllers/user_report_controller.dart';
import '../../models/user_report_model.dart';
import '../../services/report_share_web.dart'
    if (dart.library.io) '../../services/report_share_native.dart';
import 'report_rows.dart';

Future<bool?> openReport(BuildContext context, ReportJob job) =>
    _open(context, job);
Future<bool?> openSavedReports(BuildContext context) => _open(context, null);

Future<bool?> _open(BuildContext context, ReportJob? job) {
  final scope = ProviderScope.containerOf(context, listen: false)
      .read(workspaceDataScopeProvider);
  return Navigator.of(context).push<bool>(MaterialPageRoute(
      builder: (context) => Consumer(builder: (context, ref, _) {
            if (ref.watch(workspaceDataScopeProvider) != scope ||
                ref.watch(allowedReportsProvider).isEmpty) {
              return OpenVtsPageScaffold(
                  title: context.widgetL10n.reportsTitle,
                  body: Center(child: Text(context.widgetL10n.jobUnavailable)));
            }
            final controller = ref.watch(userReportControllerProvider);
            return job == null
                ? _Saved(controller, key: ObjectKey(controller))
                : _Job(controller, job, key: ObjectKey(controller));
          })));
}

String statusText(AppLocalizations l, ReportJob job) => switch (job.status) {
      'COMPLETED' => l.jobComplete,
      'QUEUED' => l.jobQueued,
      'RUNNING' => l.jobRunning,
      'CANCELLING' => l.jobCancelling,
      'CANCELLED' => l.jobCancelled,
      _ => l.jobFailed,
    };

class _Saved extends StatefulWidget {
  const _Saved(this.controller, {super.key});
  final UserReportController controller;
  @override
  State<_Saved> createState() => _SavedState();
}

class _SavedState extends State<_Saved> {
  List<ReportJob> jobs = [];
  bool busy = false, failed = false;
  String? next;
  final cursors = <String?>[null];
  final scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  Future<void> load({bool forward = false, bool back = false}) async {
    if (busy) return;
    setState(() {
      busy = true;
      failed = false;
    });
    final cursor = forward
        ? next
        : back
            ? cursors[cursors.length - 2]
            : cursors.last;
    try {
      final (list, more) = await widget.controller.saved(before: cursor);
      if (!mounted) return;
      setState(() {
        jobs = list;
        next = more;
        if (forward) cursors.add(cursor);
        if (back) cursors.removeLast();
      });
      if ((forward || back) && scroll.hasClients) scroll.jumpTo(0);
    } catch (_) {
      if (mounted) setState(() => failed = true);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.widgetL10n;
    return OpenVtsPageScaffold(
        title: l.jobSaved,
        actions: [
          IconButton(
              onPressed: busy ? null : load,
              tooltip: l.refresh,
              icon: const Icon(Icons.refresh_rounded))
        ],
        body: Column(children: [
          if (busy) const LinearProgressIndicator(),
          if (failed)
            TextButton.icon(
                onPressed: load,
                label: Text(l.retry),
                icon: const Icon(Icons.refresh_rounded)),
          Expanded(
              child: jobs.isEmpty
                  ? Center(child: Text(busy || failed ? '' : l.jobNoSaved))
                  : RefreshIndicator(
                      onRefresh: load,
                      child: ListView.separated(
                          controller: scroll,
                          physics: const AlwaysScrollableScrollPhysics(),
                          itemCount: jobs.length,
                          separatorBuilder: (_, __) => const Divider(height: 1),
                          itemBuilder: (context, i) {
                            final job = jobs[i];
                            return ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 4, horizontal: 4),
                                title: Text(
                                    '${job.key.code} · ${job.key.title(l)}'),
                                subtitle: Text([
                                  const DateTimeFormatter()
                                      .formatDateTime(job.createdAt),
                                  statusText(l, job),
                                  if (job.done) '${job.count}'
                                ].join(' · ')),
                                trailing:
                                    const Icon(Icons.chevron_right_rounded),
                                onTap: busy
                                    ? null
                                    : () async {
                                        final removed =
                                            await openReport(context, job);
                                        if (mounted &&
                                            (job.active || removed == true)) {
                                          await load();
                                        }
                                      });
                          }))),
          ReportPager(
              page: cursors.length,
              previous:
                  busy || cursors.length == 1 ? null : () => load(back: true),
              next: busy || next == null ? null : () => load(forward: true)),
        ]));
  }
}

class _Job extends StatefulWidget {
  const _Job(this.controller, this.initial, {super.key});
  final UserReportController controller;
  final ReportJob initial;
  @override
  State<_Job> createState() => _JobState();
}

class _JobState extends State<_Job> with WidgetsBindingObserver {
  late ReportJob job = widget.initial;
  Timer? timer;
  bool foreground = true,
      busy = false,
      failed = false,
      sharing = false,
      dialog = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (job.active) schedule();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    timer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    foreground = state == AppLifecycleState.resumed;
    if (foreground) {
      schedule();
    } else {
      timer?.cancel();
    }
  }

  void schedule() {
    timer?.cancel();
    if (!foreground || !job.active || failed || busy || dialog) return;
    timer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      if (ModalRoute.of(context)?.isCurrent == true) {
        update();
      } else {
        schedule();
      }
    });
  }

  Future<void> update({bool cancel = false, bool remove = false}) async {
    if (busy) return;
    timer?.cancel();
    setState(() {
      busy = true;
      failed = false;
    });
    try {
      if (remove) {
        await widget.controller.remove(job);
        if (mounted) Navigator.pop(context, true);
        return;
      }
      final latest = await widget.controller.refresh(job, cancel: cancel);
      if (mounted) setState(() => job = latest);
    } catch (_) {
      if (mounted) setState(() => failed = true);
    } finally {
      if (mounted) {
        setState(() => busy = false);
        schedule();
      }
    }
  }

  Future<void> confirm() async {
    if (busy || dialog) return;
    final l = context.widgetL10n;
    dialog = true;
    timer?.cancel();
    final yes = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
                title: Text(job.active ? l.jobCancel : l.jobDelete),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      child: Text(l.back)),
                  FilledButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      child: Text(job.active ? l.cancel : l.delete)),
                ]));
    dialog = false;
    if (!mounted) return;
    if (yes == true) {
      await update(cancel: job.active, remove: !job.active);
    } else {
      schedule();
    }
  }

  Future<void> share(ReportFile format) async {
    if (sharing) return;
    final box = context.findRenderObject() as RenderBox;
    final origin = box.localToGlobal(Offset.zero) & box.size;
    setState(() => sharing = true);
    try {
      await shareReportFile(
          widget.controller.export(job, format),
          '${job.key.code}-${dayKey(job.createdAt)}-${job.id.substring(0, job.id.length.clamp(0, 8))}.${format.name}',
          origin,
          () => mounted && ModalRoute.of(context)?.isCurrent == true);
    } catch (_) {
      if (mounted) {
        final l = context.widgetL10n;
        ToastHelper.showError('${l.jobFull} · ${l.jobFailed}',
            context: context);
      }
    } finally {
      if (mounted) setState(() => sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.widgetL10n, theme = Theme.of(context);
    final meta = [
      if (job.period.isNotEmpty) job.period,
      if (job.zone.isNotEmpty) job.zone,
      statusText(l, job),
      if (job.done) '${l.jobRecords} · ${job.count}'
    ].join('   ·   ');
    return OpenVtsPageScaffold(
        title: job.key.code,
        actions: [
          if (job.done)
            PopupMenuButton<ReportFile>(
                tooltip: l.jobFull,
                enabled: !sharing && !busy,
                icon: const Icon(Icons.ios_share_rounded),
                onSelected: share,
                itemBuilder: (context) => [
                      for (final file in ReportFile.values)
                        PopupMenuItem(
                            value: file, child: Text(file.name.toUpperCase()))
                    ]),
          if (!job.active)
            IconButton(
                tooltip: l.delete,
                onPressed: busy || sharing ? null : confirm,
                icon: const Icon(Icons.delete_outline_rounded)),
        ],
        body: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (sharing || busy && !job.active) const LinearProgressIndicator(),
          if (failed)
            TextButton.icon(
                icon: const Icon(Icons.refresh),
                onPressed: update,
                label: Text(l.retry)),
          Expanded(
              child: job.done
                  ? ReportRows(
                      job: job, controller: widget.controller, meta: meta)
                  : ListView(children: [
                      Text(job.key.title(l), style: theme.textTheme.titleLarge),
                      const SizedBox(height: 8),
                      Text(meta),
                      const SizedBox(height: 16),
                      if (job.active) ...[
                        LinearProgressIndicator(
                            value: job.progress == 0 ? null : job.progress,
                            borderRadius: BorderRadius.circular(8),
                            minHeight: 6),
                        const SizedBox(height: 12),
                        Text(l.jobActive, style: theme.textTheme.bodyMedium),
                      ],
                      for (final message
                          in [job.warning, job.message].whereType<String>())
                        Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Text(message)),
                      if (job.active && job.status != 'CANCELLING')
                        Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: OutlinedButton(
                                onPressed: busy ? null : confirm,
                                child: Text(l.cancel))),
                    ])),
        ]));
  }
}
