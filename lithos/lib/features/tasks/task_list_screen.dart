import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/models/task_model.dart';
import '../../providers/providers.dart';
import 'shelve_modal.dart';

class TaskListScreen extends ConsumerWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allAsync = ref.watch(allTasksProvider);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('The Pile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: allAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (tasks) {
          final active = tasks.where(
            (t) =>
                !t.isCompleted &&
                t.parentId == null &&
                t.state != TaskState.shelved,
          ).toList();
          final shelved = tasks.where(
            (t) => !t.isCompleted && t.state == TaskState.shelved,
          ).toList();
          final completed = tasks.where((t) => t.isCompleted).toList();

          if (tasks.isEmpty) {
            return Center(
              child: Text(
                'Nothing here yet.',
                style: TextStyle(color: cs.onSurface.withAlpha(120)),
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(10),
            children: [
              if (active.isNotEmpty) ...[
                _SectionHeader(label: 'Active', count: active.length),
                ...active.map((t) => _TaskTile(task: t)),
                const SizedBox(height: 8),
              ],
              if (shelved.isNotEmpty) ...[
                _SectionHeader(label: 'Shelved', count: shelved.length),
                ...shelved.map((t) => _TaskTile(task: t)),
                const SizedBox(height: 8),
              ],
              if (completed.isNotEmpty) ...[
                _SectionHeader(label: 'Completed', count: completed.length),
                ...completed.map((t) => _TaskTile(task: t)),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;
  final int count;
  const _SectionHeader({required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            label.toUpperCase(),
            style: TextStyle(
              color: cs.onSurface.withAlpha(140),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: cs.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$count',
              style: TextStyle(color: cs.onSurface.withAlpha(160), fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskTile extends ConsumerWidget {
  final TaskModel task;
  const _TaskTile({required this.task});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;

    Color stateColor = switch (task.state) {
      TaskState.frontBurner => cs.primary,
      TaskState.backBurner => cs.onSurface.withAlpha(80),
      TaskState.shelved => cs.tertiary,
      _ => cs.onSurface.withAlpha(160),
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 6),
      child: InkWell(
        onTap: () => context.push('/tasks/${task.id}'),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Icon(
                task.isCompleted
                    ? Icons.check_circle_rounded
                    : task.isProject
                    ? Icons.account_tree_rounded
                    : Icons.radio_button_unchecked,
                size: 18,
                color: task.isCompleted ? cs.secondary : stateColor,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: TextStyle(
                        color: cs.onSurface,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        decoration:
                            task.isCompleted ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    if (task.state == TaskState.shelved &&
                        task.shelvedUntil != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        'Returns ${_formatDate(task.shelvedUntil!)}',
                        style: TextStyle(
                          color: cs.onSurface.withAlpha(100),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (!task.isCompleted)
                PopupMenuButton<String>(
                  icon: Icon(
                    Icons.more_vert_rounded,
                    size: 18,
                    color: cs.onSurface.withAlpha(120),
                  ),
                  onSelected: (action) async {
                    final repo = ref.read(taskRepoProvider);
                    switch (action) {
                      case 'front':
                        await repo.update(
                          task.copyWith(state: TaskState.frontBurner),
                        );
                      case 'back':
                        await repo.update(
                          task.copyWith(state: TaskState.backBurner),
                        );
                      case 'normal':
                        await repo.update(
                          task.copyWith(state: TaskState.normal),
                        );
                      case 'shelve':
                        final until = await ShelveModal.show(
                          context,
                          taskTitle: task.title,
                        );
                        if (until != null) {
                          await repo.shelve(task.id, until);
                        }
                    }
                  },
                  itemBuilder:
                      (_) => const [
                        PopupMenuItem(
                          value: 'front',
                          child: Text('Front Burner'),
                        ),
                        PopupMenuItem(
                          value: 'normal',
                          child: Text('Normal'),
                        ),
                        PopupMenuItem(
                          value: 'back',
                          child: Text('Back Burner'),
                        ),
                        PopupMenuItem(
                          value: 'shelve',
                          child: Text('Shelve…'),
                        ),
                      ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime dt) {
    return '${dt.day}/${dt.month}/${dt.year}';
  }
}
