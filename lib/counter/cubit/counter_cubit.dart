import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(const CounterInitial(counterValue: 0));

// Method to decrement the counter
  void increment() {
    final newValue = state.counterValue + 1;
    emit(IncrementCounterState(counterValue: newValue));
  }

// Method to decrement the counter
  void decrement() {

    final newValue = state.counterValue - 1;
    if (newValue < 0) {
      emit(ErrorCounterState(
          counterValue: state.counterValue,
          errorMessage: 'Counter cannot be negative'));
      return;
    }
    emit(DecrementCounterState(counterValue: newValue));
  }

// Method to reset the counter
  void reset() {
    emit(const ResetCounterState(counterValue: 0));
  }
}
