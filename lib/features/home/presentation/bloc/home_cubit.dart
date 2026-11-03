import 'package:bloc/bloc.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/features/home/presentation/bloc/home_state.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/features/news/data/news_repository.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/places/data/places_repository.dart';
import 'package:top_dub/features/rentals/data/rental_filters.dart';
import 'package:top_dub/features/rentals/data/rentals_repository.dart';

export 'home_state.dart';

/// Loads a short preview of each feature, in parallel and independently.
class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required RentalsRepository rentals, required NewsRepository news, required PlacesRepository places})
    : _rentals = rentals,
      _news = news,
      _places = places,
      super(const HomeState());

  final RentalsRepository _rentals;
  final NewsRepository _news;
  final PlacesRepository _places;

  static const previewCount = 6;
  static const headlineCount = 4;

  /// One page of listings keeps the preview fast; the Rentals tab digs deeper.
  static const previewFilters = RentalFilters(pages: 1);

  /// Loads (or reloads) every section.
  void load() {
    for (final section in HomeSection.values) {
      reload(section);
    }
  }

  /// Loads one section, e.g. its inline retry.
  void reload(HomeSection section) => switch (section) {
    HomeSection.rentals => _loadRentals(),
    HomeSection.news => _loadNews(),
    HomeSection.places => _loadPlaces(),
  };

  Future<void> _loadRentals() async {
    emit(state.copyWith(rentals: state.rentals.loading()));
    try {
      final result = await _rentals.search(previewFilters);
      if (!isClosed) emit(state.copyWith(rentals: state.rentals.success(result.results.take(previewCount).toList())));
    } on AppException catch (e, st) {
      addError(e, st);
      if (!isClosed) emit(state.copyWith(rentals: state.rentals.failed(e.failure)));
    }
  }

  Future<void> _loadNews() async {
    emit(state.copyWith(news: state.news.loading()));
    try {
      final result = await _news.latest(const NewsQuery(scope: NewsScope.dublin));
      if (!isClosed) emit(state.copyWith(news: state.news.success(result.results.take(headlineCount).toList())));
    } on AppException catch (e, st) {
      addError(e, st);
      if (!isClosed) emit(state.copyWith(news: state.news.failed(e.failure)));
    }
  }

  Future<void> _loadPlaces() async {
    emit(state.copyWith(places: state.places.loading()));
    try {
      final result = await _places.top(const PlacesQuery());
      if (!isClosed) emit(state.copyWith(places: state.places.success(result.results.take(previewCount).toList())));
    } on AppException catch (e, st) {
      addError(e, st);
      if (!isClosed) emit(state.copyWith(places: state.places.failed(e.failure)));
    }
  }
}
