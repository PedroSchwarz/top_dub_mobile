import 'package:top_dub/core/network/api_client.dart';

/// Stable failure values held in bloc state. The UI maps them to localized text.
enum AppFailure { network, timeout, badRequest, upstream, server, unknown }

class AppException implements Exception {
  const AppException(this.failure, {this.detail, this.cause});

  /// Translates a low-level [ApiException] into a failure the UI can explain.
  factory AppException.fromApi(ApiException e) => AppException(
    switch (e.type) {
      ApiErrorType.network => AppFailure.network,
      ApiErrorType.timeout => AppFailure.timeout,
      ApiErrorType.badRequest => AppFailure.badRequest,
      ApiErrorType.upstream => AppFailure.upstream,
      ApiErrorType.server || ApiErrorType.notFound => AppFailure.server,
      ApiErrorType.invalidResponse => AppFailure.unknown,
    },
    detail: e.detail,
    cause: e,
  );

  final AppFailure failure;

  /// Backend-provided explanation, e.g. "Could not geocode target 'Narnia'".
  final String? detail;
  final Object? cause;

  @override
  String toString() => 'AppException($failure, $detail)';
}
