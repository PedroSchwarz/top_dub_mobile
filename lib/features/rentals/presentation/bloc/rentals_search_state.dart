part of 'rentals_search_bloc.dart';

/// Single-constructor state: the filters and the last ranking stay on screen
/// through every status (a new search shows a progress bar over the old results).
@freezed
abstract class RentalsSearchState with _$RentalsSearchState {
  const RentalsSearchState._();

  const factory RentalsSearchState({
    @Default(SearchStatus.initial) SearchStatus status,
    @Default(RentalFilters()) RentalFilters filters,
    RentalSearchResult? result,
    AppFailure? failure,
    String? failureDetail,
  }) = _RentalsSearchState;

  bool get isLoading => status == SearchStatus.loading;
}
