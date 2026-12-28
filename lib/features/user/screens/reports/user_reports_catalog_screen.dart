import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/route_paths.dart';
import '../../../../shared/helpers/mobile_text.dart';
import '../../../../shared/helpers/widget_localizations.dart';
import '../../../../shared/widgets/open_vts_page_scaffold.dart';
import '../../../../shared/widgets/open_vts_search_field.dart';
import '../../controllers/user_report_controller.dart';
import 'report_jobs.dart';

class UserReportsCatalogScreen extends ConsumerStatefulWidget {
  const UserReportsCatalogScreen({super.key});
  @override
  ConsumerState<UserReportsCatalogScreen> createState() => _CatalogState();
}

class _CatalogState extends ConsumerState<UserReportsCatalogScreen> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    final l = context.widgetL10n, theme = Theme.of(context);
    final reports = ref.watch(allowedReportsProvider);
    if (reports.isEmpty) {
      return OpenVtsPageScaffold(
          title: l.reportsTitle,
          body: Center(
              child: Text(context.mobileText(
                  'This report is not available for your account.'))));
    }
    final visible = reports
        .where((key) => '${key.code} ${key.title(l)}'
            .toLowerCase()
            .contains(query.toLowerCase()))
        .toList();
    return OpenVtsPageScaffold(
        title: l.reportsTitle,
        body: CustomScrollView(
            key: const PageStorageKey('report-catalog-v2'),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              SliverToBoxAdapter(
                  child: OpenVtsSearchField(
                      hintText: l.reportsSearchHint,
                      onChanged: (value) =>
                          setState(() => query = value.trim()))),
              if (query.isEmpty)
                SliverPadding(
                    padding: const EdgeInsets.only(top: 8),
                    sliver: SliverToBoxAdapter(
                        child: ListTile(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      tileColor: theme.colorScheme.surfaceContainerHighest,
                      leading: const Icon(Icons.history_rounded),
                      title: Text(l.jobSaved),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => openSavedReports(context),
                    ))),
              if (MediaQuery.viewInsetsOf(context).bottom == 0)
                SliverToBoxAdapter(
                    child: Padding(
                        padding:
                            const EdgeInsetsDirectional.fromSTEB(4, 14, 4, 6),
                        child: Row(children: [
                          Expanded(
                              child: Text(l.jobAvailable,
                                  style: theme.textTheme.titleSmall)),
                          Text('${visible.length}',
                              style: theme.textTheme.labelLarge)
                        ]))),
              if (visible.isEmpty)
                SliverToBoxAdapter(
                    child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Center(
                            child: Text(
                                query.isEmpty
                                    ? l.reportsNoResults
                                    : l.reportsNoResultsFor(query),
                                textAlign: TextAlign.center))))
              else
                SliverList.separated(
                    itemCount: visible.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final key = visible[index];
                      return ListTile(
                          contentPadding: const EdgeInsetsDirectional.symmetric(
                              horizontal: 4),
                          minTileHeight: 62,
                          leading: Container(
                              alignment: Alignment.center,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 6),
                              width: 54,
                              height: 36,
                              decoration: BoxDecoration(
                                  color:
                                      theme.colorScheme.surfaceContainerHighest,
                                  borderRadius: BorderRadius.circular(8)),
                              child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(key.code,
                                      style: theme.textTheme.labelLarge))),
                          title: Text(key.title(l),
                              style: theme.textTheme.titleSmall),
                          trailing:
                              const Icon(Icons.chevron_right_rounded, size: 20),
                          onTap: () => context.push(
                              RoutePaths.userReportWorkspacePath(key.name)));
                    }),
            ]));
  }
}
