import 'package:equatable/equatable.dart';

/// Result wrapper used by the data and presentation layers.
///
/// `sealed` lets callers exhaustively pattern-match without a default
/// branch. The two subclasses cover the only two outcomes: a typed
/// success or a user-facing failure.
sealed class DataState<T> extends Equatable {
  const DataState();

  @override
  List<Object?> get props => [];
}

final class DataSuccess<T> extends DataState<T> {
  const DataSuccess(this.data);
  final T data;

  @override
  List<Object?> get props => [data];
}

final class DataFailure<T> extends DataState<T> {
  const DataFailure(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}
