import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../data/models/task_model.dart';
import '../modules/home/home_controller.dart';
import '../theme/app_theme.dart';


class TaskCard extends StatelessWidget {
  final TaskModel task;

  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<HomeController>();
    final isEditing = ctrl.editingId.value == task.id;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: task.completed ? AppTheme.surface.withValues(alpha: 0.5) : AppTheme.surface,
        border: Border.all(
          color: task.completed ? AppTheme.borderColor.withValues(alpha: 0.4) : AppTheme.borderColor,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: GestureDetector(
                onTap: () => ctrl.toggleTask(task.id),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: task.completed ? AppTheme.accent : Colors.transparent,
                    border: Border.all(
                      color: task.completed
                          ? AppTheme.accent
                          : AppTheme.borderColor,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: task.completed
                      ? const Icon(Icons.check_rounded,
                          size: 14, color: AppTheme.bg)
                      : null,
                ),
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  isEditing
                      ? _EditField(taskId: task.id)
                      : Text(
                          task.text,
                          style: TextStyle(
                            fontSize: 14,
                            color: task.completed
                                ? AppTheme.textMuted
                                : AppTheme.textPrimary,
                            decoration: task.completed
                                ? TextDecoration.lineThrough
                                : null,
                            decorationColor: AppTheme.textMuted,
                            height: 1.4,
                          ),
                        ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      _PriorityBadge(priority: task.priority),
                      const SizedBox(width: 8),
                      Text(
                        DateFormat('MMM d').format(task.createdAt),
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppTheme.textMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            if (!isEditing) ...[
              const SizedBox(width: 8),
              _ActionMenu(task: task),
            ],
          ],
        ),
      ),
    );
  }
}

class _EditField extends StatelessWidget {
  final String taskId;

  const _EditField({required this.taskId});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<HomeController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: ctrl.editTaskController,
                autofocus: true,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.textPrimary,
                ),
                decoration: InputDecoration(
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  isDense: true,
                  filled: true,
                  fillColor: AppTheme.bg,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: AppTheme.accent2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide:
                    const BorderSide(color: AppTheme.accent2, width: 1.5),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: AppTheme.accent2),
                  ),
                ),
                onSubmitted: (_) => ctrl.saveEdit(taskId),
              ),
            ),
            const SizedBox(width: 6),
            _IconBtn(
              icon: Icons.check_rounded,
              color: AppTheme.accent,
              onTap: () => ctrl.saveEdit(taskId),
            ),
            const SizedBox(width: 4),
            _IconBtn(
              icon: Icons.close_rounded,
              color: AppTheme.textMuted,
              onTap: ctrl.cancelEdit,
            ),
          ],
        ),

        const SizedBox(height: 10),

        Row(
          children: [
            const Text(
              'Priority:',
              style: TextStyle(fontSize: 11, color: AppTheme.textMuted),
            ),
            const SizedBox(width: 8),
            Obx(() => _EditPriorityChip(
              label: '🔴 High',
              priority: TaskPriority.high,
              selected: ctrl.editingPriority.value == TaskPriority.high,
              onTap: () => ctrl.editingPriority.value = TaskPriority.high,
            )),
            const SizedBox(width: 6),
            Obx(() => _EditPriorityChip(
              label: '⚡ Medium',
              priority: TaskPriority.medium,
              selected: ctrl.editingPriority.value == TaskPriority.medium,
              onTap: () =>
              ctrl.editingPriority.value = TaskPriority.medium,
            )),
            const SizedBox(width: 6),
            Obx(() => _EditPriorityChip(
              label: '🔵 Low',
              priority: TaskPriority.low,
              selected: ctrl.editingPriority.value == TaskPriority.low,
              onTap: () => ctrl.editingPriority.value = TaskPriority.low,
            )),
          ],
        ),
      ],
    );
  }
}

class _EditPriorityChip extends StatelessWidget {
  final String label;
  final TaskPriority priority;
  final bool selected;
  final VoidCallback onTap;

  const _EditPriorityChip({
    required this.label,
    required this.priority,
    required this.selected,
    required this.onTap,
  });

  Color get _activeColor {
    switch (priority) {
      case TaskPriority.high:   return AppTheme.priorityHigh;
      case TaskPriority.medium: return AppTheme.priorityMedium;
      case TaskPriority.low:    return AppTheme.priorityLow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(
          color: selected ? _activeColor.withValues(alpha: 0.15) : Colors.transparent,
          border: Border.all(
            color: selected ? _activeColor : AppTheme.borderColor,
          ),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: selected ? _activeColor : AppTheme.textMuted,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

class _ActionMenu extends StatelessWidget {
  final TaskModel task;

  const _ActionMenu({required this.task});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<HomeController>();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _IconBtn(
          icon: Icons.edit_outlined,
          color: AppTheme.textMuted,
          onTap: () => ctrl.startEdit(task),
        ),
        const SizedBox(width: 4),
        _IconBtn(
          icon: Icons.delete_outline_rounded,
          color: AppTheme.textMuted,
          hoverColor: AppTheme.danger,
          onTap: () => _confirmDelete(context, ctrl, task.id),
        ),
      ],
    );
  }

  void _confirmDelete(
      BuildContext context, HomeController ctrl, String id) {
    Get.dialog(
      AlertDialog(
        backgroundColor: AppTheme.surface2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppTheme.borderColor),
        ),
        title: const Text(
          'Delete Task',
          style: TextStyle(
            fontFamily: 'Syne',
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
        ),
        content: const Text(
          'Are you sure you want to delete this task?',
          style: TextStyle(color: AppTheme.textMuted, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppTheme.textMuted),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              ctrl.deleteTask(id);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.danger,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color? hoverColor;
  final VoidCallback onTap;

  const _IconBtn({
    required this.icon,
    required this.color,
    required this.onTap,
    this.hoverColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(7),
        child: Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            border: Border.all(color: AppTheme.borderColor),
            borderRadius: BorderRadius.circular(7),
          ),
          child: Icon(icon, size: 15, color: color),
        ),
      ),
    );
  }
}

class _PriorityBadge extends StatelessWidget {
  final TaskPriority priority;

  const _PriorityBadge({required this.priority});

  @override
  Widget build(BuildContext context) {
    late Color bg;
    late Color fg;
    late String label;

    switch (priority) {
      case TaskPriority.high:
        bg = AppTheme.priorityHigh.withValues(alpha: 0.15);
        fg = AppTheme.priorityHigh;
        label = '● High';
        break;
      case TaskPriority.medium:
        bg = AppTheme.priorityMedium.withValues(alpha: 0.15);
        fg = AppTheme.priorityMedium;
        label = '● Medium';
        break;
      case TaskPriority.low:
        bg = AppTheme.priorityLow.withValues(alpha: 0.15);
        fg = AppTheme.priorityLow;
        label = '● Low';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: fg,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
