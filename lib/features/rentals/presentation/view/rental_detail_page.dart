import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:top_dub/app/di/locator.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/open_url.dart';
import 'package:top_dub/core/ui/status_views.dart';
import 'package:top_dub/features/rentals/presentation/bloc/rental_detail_cubit.dart';
import 'package:top_dub/features/rentals/presentation/view/rentals_page.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_detail_view.dart';
import 'package:top_dub/l10n/app_localizations.dart';

class RentalDetailPage extends StatefulWidget {
  const RentalDetailPage({required this.listingId, super.key});

  static const routeName = 'rental-detail';

  /// Nested under [RentalsPage.routePath]: `/rentals/listing/:id`.
  static const routePath = 'listing/:id';

  final String listingId;

  @override
  State<RentalDetailPage> createState() => _RentalDetailPageState();
}

class _RentalDetailPageState extends State<RentalDetailPage> {
  late final RentalDetailCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<RentalDetailCubit>()..load(widget.listingId);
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
        title: BlocSelector<RentalDetailCubit, RentalDetailState, String?>(
          bloc: _cubit,
          selector: (state) => switch (state) {
            RentalDetailStateFound(:final ranked) => ranked.listing.locality ?? ranked.listing.address,
            _ => null,
          },
          builder: (context, title) => Text(title ?? l10n.rentalsTitle, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
        actions: const [
          ThemeModeButton(),
          SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: BlocBuilder<RentalDetailCubit, RentalDetailState>(
        bloc: _cubit,
        builder: (context, state) => switch (state) {
          RentalDetailStateInitial() => const SizedBox.shrink(),
          RentalDetailStateNotFound() => EmptyView(
            icon: Icons.search_off,
            message: l10n.detailNotFound,
            actionLabel: l10n.backToRentals,
            onAction: () => context.goNamed(RentalsPage.routeName),
          ),
          RentalDetailStateFound(:final ranked) => RentalDetailView(
            ranked: ranked,
            onOpenListing: () => openExternalUrl(context, ranked.listing.url),
          ),
        },
      ),
    );
  }
}
