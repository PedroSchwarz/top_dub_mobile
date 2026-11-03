part of 'news_bloc.dart';

@freezed
sealed class NewsEvent with _$NewsEvent {
  /// Load headlines for [query] (initial load, scope change or a new text filter).
  const factory NewsEvent.requested(NewsQuery query) = NewsRequested;

  /// Reload the current query (pull to refresh, retry).
  const factory NewsEvent.refreshed() = NewsRefreshed;
}
