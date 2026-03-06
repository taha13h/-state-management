
import 'package:bloc_cubit/cubit/counter_cubit.dart';
import 'package:bloc_cubit/cubit/counter_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});
  Color _getcolor(int value){
    if(value<5)return Colors.green;
    if(value<15)return Colors.red;
    if(value<25)return Colors.orange;
    return Colors.black;


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Counter App page center'),centerTitle: true,),
      backgroundColor: Colors.indigoAccent,
      body: Center(
        child: BlocBuilder<CounterCubit,CounterState>(builder: (context,state){
          return  Text('${state.value}',style: TextStyle(fontSize: 78,color: _getcolor(state.value)),);
        }),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(onPressed: ()=>context.read<CounterCubit>().increment(),child: Icon(Icons.add),backgroundColor: Colors.green,),
          FloatingActionButton(onPressed: ()=>context.read<CounterCubit>().dencrement(),child: Icon(Icons.remove),backgroundColor: Colors.red,)

        ],

      ),
    );
  }
}
