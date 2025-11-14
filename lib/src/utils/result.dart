sealed class Result<S, F> {
  const Result();

  factory Result.success(S value) => Success(value);
  factory Result.failure(F value) => Failure(value);

  void when({
    required void Function(S) success,
    required void Function(F) failure,
  }) {
    switch (this) {
      case Success(:final value):
        success(value);
      case Failure(:final value):
        failure(value);
    }
  }
}

final class Success<S, F> extends Result<S, F> {
  final S value;

  Success(this.value);
}

final class Failure<S, F> extends Result<S, F> {
  final F value;

  Failure(this.value);
}
