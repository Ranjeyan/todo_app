import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/task_model.dart';
import '../../data/repositories/task_repository.dart';
import '../../data/services/auth_service.dart';
import '../../routes/app_routes.dart';

enum TaskFilter { all, pending, completed, high, medium, low }

class HomeController extends GetxController {
  final TaskRepository _repo = Get.find<TaskRepository>();
  final AuthService _authService = Get.find<AuthService>();

  final tasks = <TaskModel>[].obs;
  final filter = TaskFilter.all.obs;
  final isLoading = false.obs;
  final isAdding = false.obs;
  final selectedPriority = TaskPriority.medium.obs;
  final editingId = ''.obs;
  final editingPriority = TaskPriority.medium.obs;

  final addTaskController = TextEditingController();
  final editTaskController = TextEditingController();

  List<TaskModel> get filteredTasks {
    switch (filter.value) {
      case TaskFilter.pending:
        return tasks.where((t) => !t.completed).toList();
      case TaskFilter.completed:
        return tasks.where((t) => t.completed).toList();
      case TaskFilter.high:
        return tasks.where((t) => t.priority == TaskPriority.high).toList();
      case TaskFilter.medium:
        return tasks.where((t) => t.priority == TaskPriority.medium).toList();
      case TaskFilter.low:
        return tasks.where((t) => t.priority == TaskPriority.low).toList();
      default:
        return tasks.toList();
    }
  }

  int get totalCount => tasks.length;
  int get pendingCount => tasks.where((t) => !t.completed).length;
  int get completedCount => tasks.where((t) => t.completed).length;

  String get userEmail => _authService.userEmail;
  String get userName => _authService.displayName.isNotEmpty
      ? _authService.displayName.split(' ').first
      : userEmail.split('@').first;

  @override
  void onInit() {
    super.onInit();
    loadTasks();
  }

  @override
  void onClose() {
    addTaskController.dispose();
    editTaskController.dispose();
    super.onClose();
  }

  Future<void> loadTasks() async {
    isLoading.value = true;
    try {
      final fetched = await _repo.fetchTasks();
      tasks.assignAll(fetched);
    } catch (e) {
      _showSnack('Could not load tasks', isError: true);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addTask() async {
    final text = addTaskController.text.trim();
    if (text.isEmpty) return;

    isAdding.value = true;
    try {
      final newTask = TaskModel(
        id: '',
        text: text,
        completed: false,
        priority: selectedPriority.value,
        createdAt: DateTime.now(),
      );
      final saved = await _repo.addTask(newTask);
      tasks.insert(0, saved);
      addTaskController.clear();
      _showSnack('Task added ✓');
    } catch (e) {
      _showSnack(e.toString(), isError: true);
    } finally {
      isAdding.value = false;
    }
  }

  Future<void> toggleTask(String id) async {
    final idx = tasks.indexWhere((t) => t.id == id);
    if (idx == -1) return;

    final task = tasks[idx];
    final newVal = !task.completed;

    tasks[idx] = task.copyWith(completed: newVal);
    tasks.refresh();

    try {
      await _repo.updateTask(id, {'completed': newVal});
    } catch (e) {
      tasks[idx] = task;
      tasks.refresh();
      _showSnack('Failed to update task', isError: true);
    }
  }

  void startEdit(TaskModel task) {
    editingId.value = task.id;
    editTaskController.text = task.text;
    editingPriority.value = task.priority;
  }

  void cancelEdit() {
    editingId.value = '';
    editTaskController.clear();
    editingPriority.value = TaskPriority.medium;
  }

  Future<void> saveEdit(String id) async {
    final text = editTaskController.text.trim();
    if (text.isEmpty) { cancelEdit(); return; }

    final idx = tasks.indexWhere((t) => t.id == id);
    if (idx == -1) return;

    final oldTask = tasks[idx];
    final newPriority = editingPriority.value;
    tasks[idx] = oldTask.copyWith(text: text, priority: newPriority);
    tasks.refresh();
    editingId.value = '';

    try {
      await _repo.updateTask(id, {
        'text': text,
        'priority': newPriority.label,
      });
      _showSnack('Task updated');
    } catch (e) {
      tasks[idx] = oldTask;
      tasks.refresh();
      _showSnack(e.toString(), isError: true);
    }
  }

  Future<void> deleteTask(String id) async {
    final idx = tasks.indexWhere((t) => t.id == id);
    if (idx == -1) return;
    final backup = tasks[idx];
    tasks.removeAt(idx);

    try {
      await _repo.deleteTask(id);
      _showSnack('Task deleted');
    } catch (e) {
      tasks.insert(idx, backup);
      _showSnack('Failed to delete task', isError: true);
    }
  }

  void setFilter(TaskFilter f) => filter.value = f;

  Future<void> logout() async {
    await _authService.signOut();
    Get.offAllNamed(AppRoutes.login);
  }

  void _showSnack(String message, {bool isError = false}) {
    Get.snackbar(
      isError ? 'Error' : 'TODO',
      message,
      duration: const Duration(seconds: 2),
      backgroundColor: isError
          ? const Color(0x1AF75050)
          : const Color(0x1AC8F750),
      colorText: isError
          ? const Color(0xFFF78080)
          : const Color(0xFFC8F750),
      margin: const EdgeInsets.all(16),
      borderRadius: 10,
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
