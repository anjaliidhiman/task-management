import 'package:flutter/material.dart';
import 'package:interview/counter/bloc/counter_bloc.dart';
import 'package:interview/counter/bloc/counter_events.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counterBloc = BlocProvider.of<CounterBloc>(context);
    return Scaffold(
      body: Center(
        // child: BlocBuilder<CounterCubit, int>(
        //   bloc: counterCubit,
        //   builder: (context, count) {
        //     return Text(count.toString(), style: TextStyle(fontSize: 20));
        //   },
        // ),

        // child: BlocBuilder<CounterBloc, int>(
        //   bloc: counterBloc,
        //   builder: (context, state) =>
        //       Text(state.toString(), style: TextStyle(fontSize: 20)),
        // ),

        // child: BlocListener<CounterBloc, int>(
        //   bloc: counterBloc,
        //   listener: (context, state) {
        //     if (state == 8) {
        //       ScaffoldMessenger.of(
        //         context,
        //       ).showSnackBar(SnackBar(content: Text('state is 8')));
        //     }
        //   },
        // ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BlocConsumer<CounterBloc, int>(
                bloc: counterBloc,
                builder: (context, state) {
                  return Text(state.toString(), style: TextStyle(fontSize: 20));
                },
                listener: (context, state) {},
              ),

              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => counterBloc.add(IncCounter()),
                    child: Icon(Icons.add),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => counterBloc.add(DecCounter()),
                    child: Icon(Icons.remove),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => counterBloc.add(ResetCounter()),
                    child: Text('Clear'),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () =>
                        counterBloc.add(CustomCounter(countValue: 50)),
                    child: Text('50'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
