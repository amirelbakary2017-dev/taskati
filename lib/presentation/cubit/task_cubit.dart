import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import '../../data/models/task_model.dart';

class TaskCubit extends Cubit<List<TaskModel>> {
  TaskCubit() : super([]) {
    loadTasks();
  }

  final Box<TaskModel> taskBox = Hive.box<TaskModel>('tasks');

  void loadTasks() {
    emit(taskBox.values.toList());
  }

  Future<void> addTask(TaskModel task) async {
    await taskBox.add(task);
    loadTasks();
  }

  Future<void> deleteTaskAt(int index) async {
    await taskBox.deleteAt(index);
    loadTasks();
  }

  Future<void> toggleCompleteAt(int index) async {
    final task = taskBox.getAt(index);
    if (task != null) {
      task.isCompleted = !task.isCompleted;
      await task.save();
      loadTasks();
    }
  }

  Future<void> updateTaskAt(int index, TaskModel updated) async {
    final task = taskBox.getAt(index);
    if (task != null) {
      task.title = updated.title;
      task.description = updated.description;
      task.date = updated.date;
      task.startTime = updated.startTime;
      task.endTime = updated.endTime;
      task.color = updated.color;
      task.isCompleted = updated.isCompleted;
      await task.save();
      loadTasks();
    }
  }
  
  void emit(List<TaskModel> list) {}
}
