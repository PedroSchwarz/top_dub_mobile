import 'package:flutter/foundation.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/rentals/data/rental_models.dart';

/// The feeds shown on the home tab. Each loads and fails on its own.
enum HomeSection { rentals, news, places }

/// One home section: its items survive a reload so a refresh never blanks it.
@immutable
class SectionState<T> {
  const SectionState({this.status = SearchStatus.initial, this.items = const [], this.failure});

  final SearchStatus status;
  final List<T> items;
  final AppFailure? failure;

  bool get isLoading => status == SearchStatus.initial || status == SearchStatus.loading;

  SectionState<T> loading() => SectionState(status: SearchStatus.loading, items: items);
  SectionState<T> success(List<T> items) => SectionState(status: SearchStatus.success, items: items);
  SectionState<T> failed(AppFailure failure) =>
      SectionState(status: SearchStatus.failure, items: items, failure: failure);

  @override
  bool operator ==(Object other) =>
      other is SectionState<T> && other.status == status && other.failure == failure && listEquals(other.items, items);

  @override
  int get hashCode => Object.hash(status, failure, Object.hashAll(items));
}

@immutable
class HomeState {
  const HomeState({
    this.rentals = const SectionState(),
    this.news = const SectionState(),
    this.places = const SectionState(),
  });

  final SectionState<RankedListing> rentals;
  final SectionState<Article> news;
  final SectionState<Place> places;

  bool get isLoading => rentals.isLoading || news.isLoading || places.isLoading;

  HomeState copyWith({
    SectionState<RankedListing>? rentals,
    SectionState<Article>? news,
    SectionState<Place>? places,
  }) => HomeState(rentals: rentals ?? this.rentals, news: news ?? this.news, places: places ?? this.places);

  @override
  bool operator ==(Object other) =>
      other is HomeState && other.rentals == rentals && other.news == news && other.places == places;

  @override
  int get hashCode => Object.hash(rentals, news, places);
}
