import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/counter_cubit.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Counter Screen with Cubit',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MaterialButton(
              onPressed: () {
                context.read<CounterCubit>().increment();
              },
              child: const Text(
                'PLUS',
                style: TextStyle(color: Colors.blue),
              ),
            ),
            BlocBuilder<CounterCubit, CounterState>(
              builder: (context, state) {
                if (state is ErrorCounterState) {
                  return Text(
                    state.errorMessage,
                    style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.red),
                  );
                } else if (state is ResetCounterState) {
                  return CounterTextRefactor(
                    counterValue: state.counterValue,
                    textColor: Colors.black,
                  );
                } else if (state is DecrementCounterState) {
                  return CounterTextRefactor(
                      counterValue: state.counterValue, textColor: Colors.red);
                } else if (state is IncrementCounterState) {
                  return CounterTextRefactor(
                      counterValue: state.counterValue,
                      textColor: Colors.green);
                } else {
                  return CounterTextRefactor(
                      counterValue: state.counterValue,
                      textColor: Colors.black);
                }
              },
            ),
            MaterialButton(
              onPressed: () {
                context.read<CounterCubit>().decrement();
              },
              child: const Text(
                'MINUS',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CounterTextRefactor extends StatelessWidget {
  final int counterValue;
  final Color textColor;
  const CounterTextRefactor({
    super.key,
    required this.counterValue,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      '$counterValue',
      style: TextStyle(
          fontSize: 70, fontWeight: FontWeight.bold, color: textColor),
    );
  }
}
