part of 'rental_detail_cubit.dart';

@freezed
sealed class RentalDetailState with _$RentalDetailState {
  const factory RentalDetailState.initial() = RentalDetailStateInitial;
  const factory RentalDetailState.found(RankedListing ranked) = RentalDetailStateFound;
  const factory RentalDetailState.notFound(String id) = RentalDetailStateNotFound;
}
