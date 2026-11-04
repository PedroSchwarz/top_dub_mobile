import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:top_dub/app/di/locator.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/open_url.dart';
import 'package:top_dub/features/jobs/presentation/bloc/job_detail_cubit.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_detail_view.dart';
import 'package:top_dub/l10n/app_localizations.dart';

class JobDetailPage extends StatefulWidget {
  const JobDetailPage({required this.jobId, super.key});

  static const routeName = 'job-detail';

  /// Nested under [JobsPage.routePath]: `/jobs/job/:id`.
  static const routePath = 'job/:id';

  /// The backend id, e.g. `linkedin:4486845721`.
  final String jobId;

  @override
  State<JobDetailPage> createState() => _JobDetailPageState();
}

class _JobDetailPageState extends State<JobDetailPage> {
  late final JobDetailCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<JobDetailCubit>(param1: widget.jobId)..load();
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: BlocSelector<JobDetailCubit, JobDetailState, String?>(
          bloc: _cubit,
          selector: (state) => state.title,
          builder: (context, title) => Text(title ?? l10n.jobsTitle, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
        actions: const [
          ThemeModeButton(),
          SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: BlocBuilder<JobDetailCubit, JobDetailState>(
        bloc: _cubit,
        builder: (context, state) =>
            JobDetailView(state: state, onRetry: _cubit.load, onOpenJob: () => openExternalUrl(context, state.url)),
      ),
    );
  }
}
