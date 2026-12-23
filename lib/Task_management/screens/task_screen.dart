import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview/Task_management/bloc/task_bloc/task_bloc.dart';
import 'package:interview/Task_management/bloc/task_bloc/task_event.dart';
import 'package:interview/Task_management/bloc/task_bloc/task_state.dart';

import 'package:interview/Task_management/screens/add_task_screen.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskBloc = BlocProvider.of<TaskBloc>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Tasks'), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AddTaskScreen()),
        ),
        child: Icon(Icons.add),
      ),

      body: BlocConsumer<TaskBloc, TaskState>(
        bloc: taskBloc,
        builder: (context, state) {
          if (state is InitialTaskState) {
            return Center(child: Text('No Task is added yet.'));
          }
          if (state is LoadedTaskState) {
            if (state.tasksList.isEmpty) {
              return Center(child: Text('No Task is added yet.'));
            } else {
              return ListView.separated(
                separatorBuilder: (context, index) => Divider(),
                itemCount: state.tasksList.length,
                itemBuilder: (context, index) {
                  log(state.tasksList[index].title);
                  return ListTile(
                    title: Text(state.tasksList[index].title),
                    subtitle: Text(state.tasksList[index].discrp),
                    trailing: IconButton(
                      onPressed: () {
                        taskBloc.add(
                          DeleteTaskEvent(id: state.tasksList[index].id),
                        );
                      },
                      icon: Icon(Icons.delete),
                    ),
                  );
                },
              );
            }
          }

          return Text('data');
        },
        listener: (context, state) {},
      ),
    );
  }
}
