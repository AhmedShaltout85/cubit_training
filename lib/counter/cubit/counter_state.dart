part of 'counter_cubit.dart';

@immutable
sealed class CounterState {
  final int counterValue;

  const CounterState({required this.counterValue});
}

final class CounterInitial extends CounterState {
  const CounterInitial({required super.counterValue});
}

final class IncrementCounterState extends CounterState {
  const IncrementCounterState({required super.counterValue});
}

final class DecrementCounterState extends CounterState {
  const DecrementCounterState({required super.counterValue});
}
final class ResetCounterState extends CounterState {
  const ResetCounterState({required super.counterValue});
}
final class ErrorCounterState extends CounterState {
  final String errorMessage;

  const ErrorCounterState({
    required super.counterValue,
    required this.errorMessage,
  });
}