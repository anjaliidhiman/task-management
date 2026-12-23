import 'package:interview/Task_management/model/task_model.dart';

abstract class TaskEvent {}

class AddTaskEvent extends TaskEvent {
  final TaskModel task;
  AddTaskEvent({required this.task});
}

class DeleteTaskEvent extends TaskEvent {
  final int id;
  DeleteTaskEvent({required this.id});
}
