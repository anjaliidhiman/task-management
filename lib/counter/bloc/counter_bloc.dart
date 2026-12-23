import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview/counter/bloc/counter_events.dart';

class CounterBloc extends Bloc<CounterEvents, int> {
  CounterBloc() : super(0) {
    on<IncCounter>((event, emit) {
      emit(state + 1);
    });

    on<DecCounter>((event, emit) {
      emit(state - 1);
    });

    on<ResetCounter>((event, emit) {
      emit(0);
    });
    on<CustomCounter>((event, emit) {
      emit(event.countValue);
    });
  }
}
