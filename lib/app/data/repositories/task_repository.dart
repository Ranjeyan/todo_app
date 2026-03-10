import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../models/task_model.dart';
import '../services/auth_service.dart';

const String _projectId = 'todo-app-fa506';
const String _dbBaseUrl =
    'https://$_projectId-default-rtdb.firebaseio.com/';

class TaskRepository {
  final AuthService _authService = Get.find<AuthService>();

  String get _uid => _authService.uid;
  String get _tasksUrl => '$_dbBaseUrl/users/$_uid/tasks';

  Future<String> get _token => _authService.getIdToken();

  Future<List<TaskModel>> fetchTasks() async {
    final token = await _token;
    final res = await http.get(Uri.parse('$_tasksUrl.json?auth=$token'));

    if (res.statusCode != 200) {
      throw Exception('Failed to fetch tasks: ${res.statusCode}');
    }

    final body = res.body;
    if (body == 'null' || body.isEmpty) return [];

    final Map<String, dynamic> data = json.decode(body);
    return data.entries
        .map((e) => TaskModel.fromJson(e.key, e.value as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<TaskModel> addTask(TaskModel task) async {
    final token = await _token;
    final res = await http.post(
      Uri.parse('$_tasksUrl.json?auth=$token'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(task.toJson()),
    );

    if (res.statusCode != 200) {
      throw Exception('Failed to add task: ${res.statusCode}');
    }

    final data = json.decode(res.body) as Map<String, dynamic>;
    return task.copyWith(id: data['name'] as String);
  }

  Future<void> updateTask(String id, Map<String, dynamic> changes) async {
    final token = await _token;
    final res = await http.patch(
      Uri.parse('$_tasksUrl/$id.json?auth=$token'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(changes),
    );

    if (res.statusCode != 200) {
      throw Exception('Failed to update task: ${res.statusCode}');
    }
  }

  Future<void> deleteTask(String id) async {
    final token = await _token;
    final res = await http.delete(
      Uri.parse('$_tasksUrl/$id.json?auth=$token'),
    );

    if (res.statusCode != 200) {
      throw Exception('Failed to delete task: ${res.statusCode}');
    }
  }
}
