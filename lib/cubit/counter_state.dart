
import 'package:equatable/equatable.dart';

class CounterState extends Equatable{
  int value;
  CounterState({required  this.value});
  @override
  // TODO: implement props
  List<Object?> get props =>  [value];
  CounterState copyWith({int? value}){
    return CounterState(value: value?? this.value);
  }

}