import 'package:equatable/equatable.dart';

sealed class AdvicerState extends Equatable {
  const AdvicerState();

  @override
  List<Object?> get props => [];
}

final class AdvicerInitial extends AdvicerState {}

final class AdvicerLoading extends AdvicerState {}

final class AdvicerLoaded extends AdvicerState {
  const AdvicerLoaded(this.advice);

  final String advice;
  @override
  List<Object?> get props => [advice];
}

final class AdvicerError extends AdvicerState {
  const AdvicerError(this.message);

  final String message;
  @override
  List<Object?> get props => [message];
}
