import 'package:get/get.dart';
import '../models/task.dart';

class TaskController extends GetxController {

  var tasks = <Task>[].obs;

  // Filtro activo
  var selectedFilter = "Todas".obs;

  void addTask(Task task) {
    tasks.add(task);
  }

  void removeTask(Task task) {
    tasks.remove(task);
  }

  void toggleTask(Task task) {
    task.isCompleted = !task.isCompleted;
    tasks.refresh();
  }

  void changeFilter(String value) {
    selectedFilter.value = value;
  }

  void updateTask(Task oldTask, Task updatedTask) {
    int index = tasks.indexOf(oldTask);
    if (index != -1) {
      tasks[index] = updatedTask;
      tasks.refresh();
    }
  }

  List<Task> get filteredTasks {
    if (selectedFilter.value == "Completadas") {
      return tasks.where((t) => t.isCompleted).toList();
    }

    if (selectedFilter.value == "Pendientes") {
      return tasks.where((t) => !t.isCompleted).toList();
    }

    return tasks;
  }

  double get progress {
    if (tasks.isEmpty) return 0;
    return tasks.where((t) => t.isCompleted).length / tasks.length;
  }
}