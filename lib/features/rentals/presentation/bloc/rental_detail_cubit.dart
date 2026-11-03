import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:top_dub/features/rentals/data/rental_models.dart';
import 'package:top_dub/features/rentals/data/rentals_repository.dart';

part 'rental_detail_cubit.freezed.dart';
part 'rental_detail_state.dart';

class RentalDetailCubit extends Cubit<RentalDetailState> {
  RentalDetailCubit({required RentalsRepository repository})
    : _repository = repository,
      super(const RentalDetailState.initial());

  final RentalsRepository _repository;

  /// The backend has no per-listing endpoint, so details come from the last searches.
  /// A deep link to an unseen id lands on [RentalDetailStateNotFound].
  void load(String id) {
    final ranked = _repository.cachedListing(id);
    emit(ranked == null ? RentalDetailState.notFound(id) : RentalDetailState.found(ranked));
  }
}
