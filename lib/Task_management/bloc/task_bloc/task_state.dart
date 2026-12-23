import 'package:interview/Task_management/model/task_model.dart';

abstract class TaskState {}

class InitialTaskState extends TaskState {}

class LoadingTaskState extends TaskState {}

class LoadedTaskState extends TaskState {
  final List<TaskModel> tasksList;
  LoadedTaskState({required this.tasksList});
}

class FailedLoadedTaskState extends TaskState {
  final String err;

  FailedLoadedTaskState({required this.err});
}
