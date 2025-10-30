// import 'package:bloc_training/counter/cubit/counter_cubit.dart';
// import 'package:bloc_training/counter/view/counter_screen.dart';
import 'package:bloc_training/post/cubit/post_cubit.dart';
import 'package:bloc_training/post/service/api_service.dart';
import 'package:bloc_training/post/view/post_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BLoC Training',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // home: BlocProvider(
      //   create: (context) => CounterCubit(),
      //   child: const CounterScreen(),
      // ),
      home: BlocProvider(
        create: (context) => PostCubit(ApiService())..getPosts(),
        child: const PostScreen(),
      ),
    );
  }
}
