part of 'rentals_search_bloc.dart';

@freezed
sealed class RentalsSearchEvent with _$RentalsSearchEvent {
  const factory RentalsSearchEvent.submitted(RentalFilters filters) = RentalsSearchSubmitted;
  const factory RentalsSearchEvent.retried() = RentalsSearchRetried;
}
