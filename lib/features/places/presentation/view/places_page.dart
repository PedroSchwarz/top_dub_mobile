import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:top_dub/app/di/locator.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/core/ui/a11y.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/core/ui/open_url.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/places/presentation/bloc/places_bloc.dart';
import 'package:top_dub/features/places/presentation/widgets/places_controls.dart';
import 'package:top_dub/features/places/presentation/widgets/places_results.dart';
import 'package:top_dub/l10n/app_localizations.dart';

class PlacesPage extends StatefulWidget {
  const PlacesPage({super.key});

  static const routeName = 'places';
  static const routePath = '/places';

  @override
  State<PlacesPage> createState() => _PlacesPageState();
}

class _PlacesPageState extends State<PlacesPage> {
  late final PlacesBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = locator<PlacesBloc>()..add(const PlacesEvent.requested(PlacesQuery()));
  }

  /// Re-runs the current query; completes when it finishes (drives the pull-to-refresh spinner).
  Future<void> _refresh() {
    _bloc.add(const PlacesEvent.retried());
    return _bloc.stream.firstWhere((s) => !s.isLoading, orElse: () => _bloc.state);
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  void _onStatusChanged(BuildContext context, PlacesState state) {
    final l10n = AppLocalizations.of(context);
    switch (state) {
      case PlacesState(status: SearchStatus.success, :final result?):
        announce(context, l10n.placesSummary(result.total));
      case PlacesState(status: SearchStatus.failure, result: _?, :final failure?):
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(failure.message(l10n)),
              action: SnackBarAction(label: l10n.retry, onPressed: () => _bloc.add(const PlacesEvent.retried())),
            ),
          );
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocListener<PlacesBloc, PlacesState>(
      bloc: _bloc,
      listenWhen: (p, c) => p.status != c.status,
      listener: _onStatusChanged,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.placesTitle),
          actions: const [
            ThemeModeButton(),
            SizedBox(width: AppSpacing.sm),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BlocSelector<PlacesBloc, PlacesState, PlacesQuery>(
              bloc: _bloc,
              selector: (s) => s.query,
              builder: (context, query) =>
                  PlacesControls(query: query, onChanged: (q) => _bloc.add(PlacesEvent.requested(q))),
            ),
            Expanded(
              child: BlocBuilder<PlacesBloc, PlacesState>(
                bloc: _bloc,
                buildWhen: (p, c) =>
                    p.status != c.status || p.result != c.result || p.failure != c.failure || p.query != c.query,
                builder: (context, state) => PlacesResults(
                  status: state.status,
                  result: state.result,
                  failure: state.failure,
                  failureDetail: state.failureDetail,
                  onRetry: () => _bloc.add(const PlacesEvent.retried()),
                  onOpenUrl: (url) => openExternalUrl(context, url),
                  onRefresh: _refresh,
                  onShowAll: state.query.category == null
                      ? null
                      : () => _bloc.add(PlacesEvent.requested(state.query.copyWith(category: null))),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
