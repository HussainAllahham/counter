import 'package:counter/layout/cubit/cubit.dart';
import 'package:counter/layout/cubit/state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

var counter = 1;

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => CounterCubit(),
      child: BlocConsumer<CounterCubit, CounterStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              backgroundColor: Colors.blueGrey,
              title: Text(
                'Counter',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                ),
              ),
            ),
            body: Center(
              child:
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                FloatingActionButton(
                  onPressed: () {
                    CounterCubit.get(context).mius();
                  },
                  child: Icon(
                    Icons.exposure_minus_1,
                    color: Colors.white,
                  ),
                  backgroundColor: Colors.green,
                ),
                SizedBox(
                  width: 20,
                ),
                Text(
                  '${CounterCubit.get(context).counter}',
                  style: TextStyle(
                    fontSize: 100,
                    color: Colors.indigoAccent,
                  ),
                ),
                SizedBox(
                  width: 20,
                ),
                FloatingActionButton(
                  onPressed: () {
                    CounterCubit.get(context).plus();
                  },
                  child: Icon(
                    Icons.plus_one,
                    color: Colors.white,
                  ),
                  backgroundColor: Colors.green,
                ),
              ]),
            ),
          );
        },
      ),
    );
  }
}
