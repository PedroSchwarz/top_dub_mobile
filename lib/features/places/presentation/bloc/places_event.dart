part of 'places_bloc.dart';

@freezed
sealed class PlacesEvent with _$PlacesEvent {
  /// Load places for [query] (initial load, region or category change).
  const factory PlacesEvent.requested(PlacesQuery query) = PlacesRequested;

  /// Reload the current query.
  const factory PlacesEvent.retried() = PlacesRetried;
}
