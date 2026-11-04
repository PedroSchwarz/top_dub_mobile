import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:top_dub/app/di/locator.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/core/ui/a11y.dart';
import 'package:top_dub/core/ui/breakpoints.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/core/ui/open_url.dart';
import 'package:top_dub/features/jobs/data/job_filters.dart';
import 'package:top_dub/features/jobs/presentation/bloc/jobs_search_bloc.dart';
import 'package:top_dub/features/jobs/presentation/view/job_detail_page.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_filters_panel.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_results.dart';
import 'package:top_dub/l10n/app_localizations.dart';

class JobsPage extends StatefulWidget {
  const JobsPage({this.initialQuery, this.requestId, super.key});

  static const routeName = 'jobs';
  static const routePath = '/jobs';

  /// Keywords to search straight away (deep link `/jobs?q=…`).
  final String? initialQuery;

  /// Distinguishes two requests for the same [initialQuery].
  final String? requestId;

  @override
  State<JobsPage> createState() => _JobsPageState();
}

class _JobsPageState extends State<JobsPage> {
  late final JobsSearchBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = locator<JobsSearchBloc>(); // keywords are required, so wait for the user
    _searchFromLink();
  }

  @override
  void didUpdateWidget(JobsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The tab stays alive, so a new link arrives here rather than in initState.
    if (widget.initialQuery != oldWidget.initialQuery || widget.requestId != oldWidget.requestId) _searchFromLink();
  }

  /// Bumped when a link replaces the filters, so the side panel shows them.
  int _panelVersion = 0;

  void _searchFromLink() {
    final query = widget.initialQuery?.trim() ?? '';
    if (query.isEmpty) return;
    final filters = _bloc.state.filters.copyWith(query: query);
    _bloc.add(JobsSearchEvent.submitted(filters));
    _linkedFilters = filters;
    _panelVersion++;
  }

  /// The latest filters sent, read before the bloc has processed them.
  JobFilters? _linkedFilters;

  /// Re-runs the current query; completes when it finishes (drives the pull-to-refresh spinner).
  Future<void> _refresh() {
    _bloc.add(const JobsSearchEvent.retried());
    return _bloc.stream.firstWhere((s) => !s.isLoading, orElse: () => _bloc.state);
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  void _submit(JobFilters filters) {
    _linkedFilters = filters;
    _bloc.add(JobsSearchEvent.submitted(filters));
  }

  Future<void> _openFiltersSheet() => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (sheetContext) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 1,
      builder: (_, controller) => JobFiltersPanel(
        initialFilters: _bloc.state.filters,
        scrollController: controller,
        autofocus: !_bloc.state.filters.isValid,
        onSubmitted: (filters) {
          Navigator.of(sheetContext).pop();
          _submit(filters);
        },
      ),
    ),
  );

  void _onStatusChanged(BuildContext context, JobsSearchState state) {
    final l10n = AppLocalizations.of(context);
    switch (state) {
      case JobsSearchState(status: SearchStatus.success, :final result?):
        announce(context, l10n.jobsSummary(result.total));
      case JobsSearchState(status: SearchStatus.failure, result: _?, :final failure?):
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(failure.message(l10n)),
              action: SnackBarAction(label: l10n.retry, onPressed: () => _bloc.add(const JobsSearchEvent.retried())),
            ),
          );
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= Breakpoints.expanded;

        final results = BlocBuilder<JobsSearchBloc, JobsSearchState>(
          bloc: _bloc,
          buildWhen: (p, c) => p.status != c.status || p.result != c.result || p.failure != c.failure,
          builder: (context, state) => JobResults(
            status: state.status,
            result: state.result,
            failure: state.failure,
            failureDetail: state.failureDetail,
            onRetry: () => _bloc.add(const JobsSearchEvent.retried()),
            onOpenUrl: (url) => openExternalUrl(context, url),
            onOpenJob: (job) => context.goNamed(JobDetailPage.routeName, pathParameters: {'id': job.id}),
            onStartSearch: wide ? null : _openFiltersSheet,
            onRefresh: state.filters.isValid ? _refresh : null,
          ),
        );

        return BlocListener<JobsSearchBloc, JobsSearchState>(
          bloc: _bloc,
          listenWhen: (p, c) => p.status != c.status,
          listener: _onStatusChanged,
          child: Scaffold(
            appBar: AppBar(
              title: Text(l10n.jobsTitle),
              actions: [
                if (!wide)
                  IconButton(icon: const Icon(Icons.tune_rounded), tooltip: l10n.filters, onPressed: _openFiltersSheet),
                const ThemeModeButton(),
                const SizedBox(width: AppSpacing.sm),
              ],
            ),
            body: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        width: AppSizes.sidePanelWidth,
                        child: JobFiltersPanel(
                          key: ValueKey(_panelVersion),
                          initialFilters: _linkedFilters ?? _bloc.state.filters,
                          onSubmitted: _submit,
                        ),
                      ),
                      const VerticalDivider(width: 1),
                      Expanded(child: results),
                    ],
                  )
                : results,
          ),
        );
      },
    );
  }
}
