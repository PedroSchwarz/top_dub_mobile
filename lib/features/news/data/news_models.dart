import 'package:freezed_annotation/freezed_annotation.dart';

part 'news_models.freezed.dart';
part 'news_models.g.dart';

/// Where a story is shown: the whole country, or only stories that mention Dublin.
enum NewsScope {
  ireland('ireland'),
  dublin('dublin');

  const NewsScope(this.wire);
  final String wire;
}

@freezed
abstract class Article with _$Article {
  const factory Article({
    required String id,
    required String source,
    required String title,
    required String url,
    String? summary,

    /// ISO 8601, UTC.
    String? publishedAt,
    String? image,
    String? category,
    @Default(false) bool dublin,
  }) = _Article;

  factory Article.fromJson(Map<String, dynamic> json) => _$ArticleFromJson(json);
}

@freezed
abstract class NewsResult with _$NewsResult {
  const factory NewsResult({
    required int total,

    /// Per-feed status, e.g. {"rte": "ok (30)", "irishexaminer": "error: HTTP 503"}.
    @Default(<String, String>{}) Map<String, String> sources,
    @Default(<Article>[]) List<Article> results,
  }) = _NewsResult;

  factory NewsResult.fromJson(Map<String, dynamic> json) => _$NewsResultFromJson(json);
}

@freezed
abstract class NewsQuery with _$NewsQuery {
  const NewsQuery._();

  const factory NewsQuery({@Default(NewsScope.ireland) NewsScope scope, @Default('') String text}) = _NewsQuery;

  Map<String, Object?> toQuery() => {'scope': scope.wire, 'q': text.trim(), 'limit': 100};
}
