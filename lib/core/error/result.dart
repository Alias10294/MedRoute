sealed class Result<S, F> {
  const Result();
  R when<R>({
    required R Function(S data) success,
    required R Function(F failure) failure,
  }) =>
      switch (this) {
        Success(:final data) => success(data),
        Error(:final error) => failure(error),
      };
}

final class Success<S, F> extends Result<S, F> {
  final S data;
  const Success(this.data);
}

final class Error<S, F> extends Result<S, F> {
  final F error;
  const Error(this.error);
}