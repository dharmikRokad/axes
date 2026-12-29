import 'package:fpdart/fpdart.dart';

import 'package:axes_client/core/error/failures.dart';

/// Base contract for single-responsibility domain use cases.
abstract interface class UseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

/// Placeholder parameter object for parameterless use cases.
final class NoParams {
  const NoParams();
}
