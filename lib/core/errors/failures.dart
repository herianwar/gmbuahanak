/// Domain-level failures. We use a small Either-style result type so we
/// avoid throwing across architectural layers.
abstract class Failure {
  const Failure(this.message);
  final String message;
  @override
  String toString() => '$runtimeType($message)';
}

class StorageFailure extends Failure {
  const StorageFailure(super.message);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

class IapFailure extends Failure {
  const IapFailure(super.message);
}

class AdFailure extends Failure {
  const AdFailure(super.message);
}

class UnknownFailure extends Failure {
  const UnknownFailure(super.message);
}

/// Tiny Either-style result wrapper.
sealed class Result<T> {
  const Result();
  const factory Result.ok(T value) = Ok<T>;
  const factory Result.err(Failure failure) = Err<T>;

  bool get isOk => this is Ok<T>;
  bool get isErr => this is Err<T>;

  T? get valueOrNull => switch (this) {
        Ok<T>(value: final T v) => v,
        Err<T>() => null,
      };

  Failure? get failureOrNull => switch (this) {
        Ok<T>() => null,
        Err<T>(failure: final Failure f) => f,
      };

  R fold<R>(R Function(T) ok, R Function(Failure) err) => switch (this) {
        Ok<T>(value: final T v) => ok(v),
        Err<T>(failure: final Failure f) => err(f),
      };
}

class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
}

class Err<T> extends Result<T> {
  const Err(this.failure);
  final Failure failure;
}
