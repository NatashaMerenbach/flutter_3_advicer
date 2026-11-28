part of 'advicer_cubit.dart';

sealed class AdvicerCubitState extends Equatable {
  const AdvicerCubitState();

  @override
  List<Object?> get props => [];
}

final class AdvicerInitial extends AdvicerCubitState {}

final class AdvicerLoading extends AdvicerCubitState {}

final class AdvicerLoaded extends AdvicerCubitState {
  const AdvicerLoaded({required this.advice});

  final String advice;
  @override
  List<Object?> get props => [advice];
}

final class AdvicerError extends AdvicerCubitState {
  const AdvicerError(this.message);

  final String message;
  @override
  List<Object?> get props => [message];
}
