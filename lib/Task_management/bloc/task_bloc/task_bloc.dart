import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview/Task_management/bloc/task_bloc/task_event.dart';
import 'package:interview/Task_management/bloc/task_bloc/task_state.dart';
import 'package:interview/Task_management/model/task_model.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final List<TaskModel> taskList = [];

  TaskBloc() : super(InitialTaskState()) {
    on<AddTaskEvent>((event, emit) {
      taskList.add(event.task);
      emit(LoadedTaskState(tasksList: [...taskList]));
    });

    on<DeleteTaskEvent>((event, emit) {
      taskList.removeWhere((task) => event.id == task.id);
      emit(LoadedTaskState(tasksList: [...taskList]));
    });
  }
}
