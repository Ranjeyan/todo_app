import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/task_model.dart';
import '../../theme/app_theme.dart';
import '../../widgets/task_card.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: SafeArea(
        child: Column(
          children: [
            _Navbar(controller: controller),
            Expanded(
              child: RefreshIndicator(
                color: AppTheme.accent,
                backgroundColor: AppTheme.surface,
                onRefresh: controller.loadTasks,
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _Header(controller: controller),
                            const SizedBox(height: 24),
                            _AddTaskBar(controller: controller),
                            const SizedBox(height: 16),
                            _FilterRow(controller: controller),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                    _TaskListSliver(controller: controller),
                    const SliverToBoxAdapter(child: SizedBox(height: 80)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Navbar extends StatelessWidget {
  final HomeController controller;

  const _Navbar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppTheme.borderColor)),
      ),
      child: Row(
        children: [
          const Icon(Icons.bolt_rounded, color: AppTheme.accent, size: 22),
          const SizedBox(width: 8),
          const Text(
            'TODO',
            style: TextStyle(
              fontFamily: 'Syne',
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppTheme.accent,
              letterSpacing: -0.5,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => _showUserMenu(context, controller),
            child: Container(
              padding: const EdgeInsets.all(1.5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: AppTheme.accent2,
                child: Text(
                  controller.userName.isNotEmpty
                      ? controller.userName[0].toUpperCase()
                      : '?',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showUserMenu(BuildContext context, HomeController ctrl) {
    Get.dialog(
      AlertDialog(
        backgroundColor: AppTheme.surface2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppTheme.borderColor),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hey, ${ctrl.userName} 👋',
              style: const TextStyle(
                fontFamily: 'Syne',
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              ctrl.userEmail,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.textMuted,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: Get.back, child: const Text('Close', style: TextStyle(color: AppTheme.textMuted))),
          ElevatedButton.icon(
            onPressed: () { Get.back(); ctrl.logout(); },
            icon: const Icon(Icons.logout_rounded, size: 16),
            label: const Text('Sign Out'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.surface,
              foregroundColor: AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final HomeController controller;

  const _Header({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontFamily: 'Syne',
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textPrimary,
                  letterSpacing: -1,
                ),
                children: [
                  TextSpan(text: 'My '),
                  TextSpan(
                    text: 'Tasks',
                    style: TextStyle(color: AppTheme.accent),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                _StatPill(
                  label: '${controller.totalCount} total',
                  dotColor: AppTheme.textPrimary,
                ),
                _StatPill(
                  label: '${controller.pendingCount} pending',
                  dotColor: AppTheme.accent,
                ),
                _StatPill(
                  label: '${controller.completedCount} done',
                  dotColor: AppTheme.doneColor,
                ),
              ],
            ),
          ],
        ));
  }
}

class _StatPill extends StatelessWidget {
  final String label;
  final Color dotColor;

  const _StatPill({required this.label, required this.dotColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border.all(color: AppTheme.borderColor),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6, height: 6,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 7),
          Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
        ],
      ),
    );
  }
}

class _AddTaskBar extends StatelessWidget {
  final HomeController controller;

  const _AddTaskBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border.all(color: AppTheme.borderColor),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller.addTaskController,
                  style: const TextStyle(
                      fontSize: 14, color: AppTheme.textPrimary),
                  decoration: const InputDecoration(
                    hintText: 'What needs to be done?',
                    hintStyle:
                        TextStyle(color: AppTheme.textMuted, fontSize: 14),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  ),
                  onSubmitted: (_) => controller.addTask(),
                ),
              ),
              Obx(() => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ElevatedButton(
                      onPressed: controller.isAdding.value
                          ? null
                          : controller.addTask,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 12),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: controller.isAdding.value
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: AppTheme.bg),
                            )
                          : const Text('+ Add',
                              style: TextStyle(fontSize: 13)),
                    ),
                  )),
            ],
          ),

          Container(
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppTheme.borderColor)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                const Text(
                  'Priority:',
                  style: TextStyle(
                      fontSize: 12, color: AppTheme.textMuted),
                ),
                const SizedBox(width: 10),
                Obx(() => _PriorityChip(
                      label: '🔴 High',
                      selected: controller.selectedPriority.value ==
                          TaskPriority.high,
                      onTap: () => controller.selectedPriority.value =
                          TaskPriority.high,
                    )),
                const SizedBox(width: 6),
                Obx(() => _PriorityChip(
                      label: '⚡ Medium',
                      selected: controller.selectedPriority.value ==
                          TaskPriority.medium,
                      onTap: () => controller.selectedPriority.value =
                          TaskPriority.medium,
                    )),
                const SizedBox(width: 6),
                Obx(() => _PriorityChip(
                      label: '🔵 Low',
                      selected: controller.selectedPriority.value ==
                          TaskPriority.low,
                      onTap: () => controller.selectedPriority.value =
                          TaskPriority.low,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PriorityChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _PriorityChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? AppTheme.accent2.withValues(alpha: 0.2) : Colors.transparent,
          border: Border.all(
            color: selected ? AppTheme.accent2 : AppTheme.borderColor,
          ),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: selected ? AppTheme.accent2 : AppTheme.textMuted,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

class _FilterRow extends StatelessWidget {
  final HomeController controller;

  const _FilterRow({required this.controller});

  @override
  Widget build(BuildContext context) {
    final filters = [
      (TaskFilter.all, 'All'),
      (TaskFilter.pending, 'Pending'),
      (TaskFilter.completed, 'Done'),
      (TaskFilter.high, '🔴 High'),
      (TaskFilter.medium, '⚡ Med'),
      (TaskFilter.low, '🔵 Low'),
    ];

    return Obx(() => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: filters.map((f) {
              final isActive = controller.filter.value == f.$1;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => controller.setFilter(f.$1),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 7),
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppTheme.accent2
                          : Colors.transparent,
                      border: Border.all(
                        color: isActive
                            ? AppTheme.accent2
                            : AppTheme.borderColor,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      f.$2,
                      style: TextStyle(
                        fontSize: 12,
                        color: isActive
                            ? Colors.white
                            : AppTheme.textMuted,
                        fontWeight: isActive
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ));
  }
}

class _TaskListSliver extends StatelessWidget {
  final HomeController controller;

  const _TaskListSliver({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const SliverFillRemaining(
          child: Center(
            child: CircularProgressIndicator(color: AppTheme.accent),
          ),
        );
      }

      final tasks = controller.filteredTasks;

      if (tasks.isEmpty) {
        return SliverFillRemaining(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('✦', style: TextStyle(fontSize: 48, color: AppTheme.textMuted)),
                const SizedBox(height: 16),
                const Text(
                  'All clear!',
                  style: TextStyle(
                    fontFamily: 'Syne',
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textMuted,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'No tasks here.\nAdd one above to get started.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: AppTheme.textMuted),
                ),
              ],
            ),
          ),
        );
      }

      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, i) => Obx(() {
              final _ = controller.editingId.value;
              return TaskCard(key: ValueKey(tasks[i].id), task: tasks[i]);
            }),
            childCount: tasks.length,
          ),
        ),
      );
    });
  }
}
