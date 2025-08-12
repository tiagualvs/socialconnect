import 'exceptions.dart';

typedef AsyncResult<T> = Future<Result<T>>;

sealed class Result<T> {
  const Result();
  const factory Result.success(T success) = Success<T>;
  const factory Result.error(ApiException error) = Error<T>;
  bool isSuccess() => this is Success<T>;
  T getSuccess() => switch (this) {
    Success<T> success => success._success,
    Error<T> _ => throw Exception('This result has no success!'),
  };
  bool isError() => this is Error<T>;
  ApiException getError() => switch (this) {
    Success<T> _ => throw Exception('This result has no error!'),
    Error<T> error => error._error,
  };
  S fold<S>(
    S Function(T success) success,
    S Function(ApiException error) error,
  ) {
    return switch (this) {
      Success<T> s => success(s._success),
      Error<T> e => error(e._error),
    };
  }
}

final class Success<T> extends Result<T> {
  final T _success;
  const Success(this._success);
}

final class Error<T> extends Result<T> {
  final ApiException _error;
  const Error(this._error);
}
