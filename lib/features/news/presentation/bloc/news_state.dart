part of 'news_bloc.dart';

@freezed
abstract class NewsState with _$NewsState {
  const NewsState._();

  const factory NewsState({
    @Default(SearchStatus.initial) SearchStatus status,
    @Default(NewsQuery()) NewsQuery query,

    /// Kept while a new request loads, so the list doesn't blank out.
    NewsResult? result,
    AppFailure? failure,
    String? failureDetail,
  }) = _NewsState;

  bool get isLoading => status == SearchStatus.loading;
}
