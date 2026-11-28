import 'package:flutter_3_advicer/2_application/pages/advice/bloc/advice_event.dart';
import 'package:flutter_3_advicer/2_application/pages/advice/bloc/advice_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

class AdvicerBloc extends Bloc<AdviceEvent, AdvicerState> {
  AdvicerBloc() : super(AdvicerInitial()) {
    on<AdviceRequestedEvent>((event, emit) async {
      if (state is AdvicerLoading) return;
      emit(AdvicerLoading());
      debugPrint('fake fetching advice...');
      await Future.delayed(const Duration(seconds: 3), () {});
      debugPrint('fake advice fetched!');
      //emit(AdvicerLoaded('fake advice to test'));
      emit(AdvicerError('fake error message'));
    });
  }
}
