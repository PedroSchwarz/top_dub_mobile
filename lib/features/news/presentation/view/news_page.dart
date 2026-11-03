import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:top_dub/app/di/locator.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/core/ui/a11y.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/core/ui/open_url.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/features/news/presentation/bloc/news_bloc.dart';
import 'package:top_dub/features/news/presentation/widgets/news_controls.dart';
import 'package:top_dub/features/news/presentation/widgets/news_results.dart';
import 'package:top_dub/l10n/app_localizations.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  static const routeName = 'news';
  static const routePath = '/news';

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  late final NewsBloc _bloc;
  final _filter = TextEditingController();

  @override
  void initState() {
    super.initState();
    _bloc = locator<NewsBloc>()..add(const NewsEvent.requested(NewsQuery()));
  }

  @override
  void dispose() {
    _filter.dispose();
    _bloc.close();
    super.dispose();
  }

  void _request(NewsQuery query) => _bloc.add(NewsEvent.requested(query));

  Future<void> _refresh() {
    _bloc.add(const NewsEvent.refreshed());
    return _bloc.stream.firstWhere((s) => !s.isLoading, orElse: () => _bloc.state);
  }

  void _onStatusChanged(BuildContext context, NewsState state) {
    final l10n = AppLocalizations.of(context);
    switch (state) {
      case NewsState(status: SearchStatus.success, :final result?):
        announce(context, l10n.newsSummary(result.total));
      case NewsState(status: SearchStatus.failure, result: _?, :final failure?):
        // Stories are still on screen: explain in a snackbar instead of replacing them.
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(failure.message(l10n)),
              action: SnackBarAction(label: l10n.retry, onPressed: () => _bloc.add(const NewsEvent.refreshed())),
            ),
          );
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocListener<NewsBloc, NewsState>(
      bloc: _bloc,
      listenWhen: (p, c) => p.status != c.status,
      listener: _onStatusChanged,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.newsTitle),
          actions: [
            BlocSelector<NewsBloc, NewsState, bool>(
              bloc: _bloc,
              selector: (s) => s.isLoading,
              builder: (context, loading) => IconButton(
                icon: const Icon(Icons.refresh_rounded),
                tooltip: l10n.newsRefresh,
                onPressed: loading ? null : () => _bloc.add(const NewsEvent.refreshed()),
              ),
            ),
            const ThemeModeButton(),
            const SizedBox(width: AppSpacing.sm),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BlocSelector<NewsBloc, NewsState, NewsScope>(
              bloc: _bloc,
              selector: (s) => s.query.scope,
              builder: (context, scope) => NewsControls(
                scope: scope,
                filterController: _filter,
                onScopeChanged: (scope) => _request(_bloc.state.query.copyWith(scope: scope)),
                onFilterSubmitted: (text) => _request(_bloc.state.query.copyWith(text: text)),
              ),
            ),
            Expanded(
              child: BlocBuilder<NewsBloc, NewsState>(
                bloc: _bloc,
                buildWhen: (p, c) => p.status != c.status || p.result != c.result || p.failure != c.failure,
                builder: (context, state) => NewsResults(
                  status: state.status,
                  result: state.result,
                  failure: state.failure,
                  failureDetail: state.failureDetail,
                  onRetry: () => _bloc.add(const NewsEvent.refreshed()),
                  onRefresh: _refresh,
                  onOpenUrl: (url) => openExternalUrl(context, url),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
