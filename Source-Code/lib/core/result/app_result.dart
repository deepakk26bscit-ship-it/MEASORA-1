/// Lightweight result wrapper for service and repository operations.
sealed class AppResult<T> {
  const AppResult();
}

final class AppSuccess<T> extends AppResult<T> {
  const AppSuccess(this.data);
  final T data;
}

final class AppFailure<T> extends AppResult<T> {
  const AppFailure(this.message, [this.error]);
  final String message;
  final Object? error;
}
