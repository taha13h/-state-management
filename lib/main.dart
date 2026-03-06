import 'package:bloc_cubit/cubit/counter_cubit.dart';
import 'package:bloc_cubit/page/counter_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
debugShowCheckedModeBanner: false,
home: BlocProvider(create: (_)=>CounterCubit(),child: CounterPage(),));
  }
}
