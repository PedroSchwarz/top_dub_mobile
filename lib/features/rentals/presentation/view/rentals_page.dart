import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:top_dub/app/di/locator.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/core/ui/a11y.dart';
import 'package:top_dub/core/ui/breakpoints.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/features/rentals/data/rental_filters.dart';
import 'package:top_dub/features/rentals/presentation/bloc/rentals_search_bloc.dart';
import 'package:top_dub/features/rentals/presentation/view/rental_detail_page.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_filters_panel.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_results.dart';
import 'package:top_dub/l10n/app_localizations.dart';

class RentalsPage extends StatefulWidget {
  const RentalsPage({super.key});

  static const routeName = 'rentals';
  static const routePath = '/rentals';

  @override
  State<RentalsPage> createState() => _RentalsPageState();
}

class _RentalsPageState extends State<RentalsPage> {
  late final RentalsSearchBloc _bloc;

  @override
  void initState() {
    super.initState();
    // Show a ranking straight away, using the backend's default weights.
    _bloc = locator<RentalsSearchBloc>()..add(const RentalsSearchEvent.submitted(RentalFilters()));
  }

  /// Re-runs the current query; completes when it finishes (drives the pull-to-refresh spinner).
  Future<void> _refresh() {
    _bloc.add(const RentalsSearchEvent.retried());
    return _bloc.stream.firstWhere((s) => !s.isLoading, orElse: () => _bloc.state);
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  void _submit(RentalFilters filters) => _bloc.add(RentalsSearchEvent.submitted(filters));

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
      builder: (_, controller) => RentalFiltersPanel(
        initialFilters: _bloc.state.filters,
        scrollController: controller,
        onSubmitted: (filters) {
          Navigator.of(sheetContext).pop();
          _submit(filters);
        },
      ),
    ),
  );

  void _onStatusChanged(BuildContext context, RentalsSearchState state) {
    final l10n = AppLocalizations.of(context);
    switch (state) {
      case RentalsSearchState(status: SearchStatus.success, :final result?):
        announce(context, l10n.rentalsAnnouncement(result.results.length));
      // Old results are still on screen: report the failure without replacing them.
      case RentalsSearchState(status: SearchStatus.failure, result: _?, :final failure?):
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(failure.message(l10n)),
              action: SnackBarAction(label: l10n.retry, onPressed: () => _bloc.add(const RentalsSearchEvent.retried())),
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

        final results = BlocBuilder<RentalsSearchBloc, RentalsSearchState>(
          bloc: _bloc,
          buildWhen: (p, c) => p.status != c.status || p.result != c.result || p.failure != c.failure,
          builder: (context, state) => RentalResults(
            status: state.status,
            result: state.result,
            failure: state.failure,
            failureDetail: state.failureDetail,
            onRetry: () => _bloc.add(const RentalsSearchEvent.retried()),
            onOpen: (ranked) => context.goNamed(RentalDetailPage.routeName, pathParameters: {'id': ranked.listing.id}),
            onEditFilters: wide ? null : _openFiltersSheet,
            onRefresh: _refresh,
          ),
        );

        return BlocListener<RentalsSearchBloc, RentalsSearchState>(
          bloc: _bloc,
          listenWhen: (p, c) => p.status != c.status,
          listener: _onStatusChanged,
          child: Scaffold(
            appBar: AppBar(
              title: Text(l10n.rentalsTitle),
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
                        child: RentalFiltersPanel(initialFilters: _bloc.state.filters, onSubmitted: _submit),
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
