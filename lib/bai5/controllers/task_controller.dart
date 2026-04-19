import 'package:btlt10/bai5/models/task.dart';
import 'package:btlt10/bai5/services/task_service.dart';

class TaskController {
  Future<List<Task>> getTasks() async {
    try {
      final jsonList = await TaskService.getTasks();
      return jsonList.map((e) => Task.fromMap(e)).toList();
    } catch (e) {
      print('Lỗi getTasks: $e');
      return [];
    }
  }

  Future<bool> deleteTask(String id) async {
    try {
      return await TaskService.deleteTask(id);
    } catch (e) {
      print('Lỗi deleteTask: $e');
      return false;
    }
  }
}
