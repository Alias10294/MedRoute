import 'app_failure.dart';

sealed class Result<S, F extends AppFailure> {
  const Result();

  R when<R>({
    required R Function(S data) success,
    required R Function(F failure) failure,
  }) {
    return switch (this) {
      Success(data: final d) => success(d),
      Failure(error: final e) => failure(e),
    };
  }

  bool get isSuccess => this is Success<S, F>;
  bool get isFailure => this is Failure<S, F>;
}

final class Success<S, F extends AppFailure> extends Result<S, F> {
  final S data;
  const Success(this.data);
}

final class Failure<S, F extends AppFailure> extends Result<S, F> {
  final F error;
  const Failure(this.error);
}
