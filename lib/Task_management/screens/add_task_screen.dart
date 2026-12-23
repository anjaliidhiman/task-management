import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview/Task_management/bloc/task_bloc/task_bloc.dart';
import 'package:interview/Task_management/bloc/task_bloc/task_event.dart';
import 'package:interview/Task_management/model/task_model.dart';

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskBloc = BlocProvider.of<TaskBloc>(context);
    final titleController = TextEditingController();
    final discpController = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: Text('Add A Task')),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 20,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: titleController,
                      decoration: InputDecoration(hintText: 'Enter Task Title'),
                    ),

                    const SizedBox(height: 20),
                    TextFormField(
                      controller: discpController,

                      decoration: InputDecoration(
                        hintText: 'Enter Task Discription',
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                taskBloc.add(
                  AddTaskEvent(
                    task: TaskModel(
                      id: DateTime.now().second,
                      title: titleController.text,
                      discrp: discpController.text,
                    ),
                  ),
                );
                Navigator.pop(context);
              },
              child: Text('ADD Task'),
            ),
          ],
        ),
      ),
    );
  }
}
