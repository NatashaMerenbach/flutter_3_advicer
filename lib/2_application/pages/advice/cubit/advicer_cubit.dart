import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_3_advicer/1_domain/failures/failures.dart';

import 'package:flutter_3_advicer/1_domain/usecases/advice_usecases.dart';

part 'advicer_state.dart';

class AdvicerCubit extends Cubit<AdvicerCubitState> {
  AdvicerCubit({required this._adviceUsecases}) : super(AdvicerInitial());
  final AdviceUsecases _adviceUsecases;

  Future<void> adviceRequested() async {
    if (isClosed || state is AdvicerLoading) return;
    emit(AdvicerLoading());
    try {
      final failureOrAdvice = await _adviceUsecases.getAdvice();
      if (!isClosed) {
        failureOrAdvice.fold(
          (failure) => emit(AdvicerError(_mapFailureToMessage(failure))),
          (advice) => emit(AdvicerLoaded(advice: advice.advice)),
        );
      }
    } catch (_) {
      if (!isClosed) {
        emit(const AdvicerError('Unable to get advice. Please try again.'));
      }
    }
  }

  String _mapFailureToMessage(Failure failure) {
    return failure.message;
  }
}
