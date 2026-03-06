import 'package:bloc_cubit/cubit/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<CounterState>{
  CounterCubit():super(CounterState(value:0));
  void increment()=>emit(state.copyWith(value: state.value +1));
  void dencrement()=>emit(state.copyWith(value: state.value -1));

}