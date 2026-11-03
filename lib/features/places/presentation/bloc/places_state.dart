part of 'places_bloc.dart';

@freezed
abstract class PlacesState with _$PlacesState {
  const PlacesState._();

  const factory PlacesState({
    @Default(SearchStatus.initial) SearchStatus status,
    @Default(PlacesQuery()) PlacesQuery query,
    PlacesResult? result,
    AppFailure? failure,
    String? failureDetail,
  }) = _PlacesState;

  bool get isLoading => status == SearchStatus.loading;
}
