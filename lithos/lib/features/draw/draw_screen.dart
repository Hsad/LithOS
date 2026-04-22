import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/models/block_model.dart';
import '../../domain/models/task_model.dart';
import '../../domain/services/draw_service.dart';
import '../../providers/providers.dart';
import '../tasks/shelve_modal.dart';
import '../tasks/split_task_sheet.dart';

class DrawScreen extends ConsumerWidget {
  const DrawScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(currentDrawProvider);
    final cs = Theme.of(context).colorScheme;

    if (result == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: ElevatedButton(
            onPressed: () => context.pop(),
            child: const Text('Go back'),
          ),
        ),
      );
    }

    final task = result.task;

    Future<void> _focusOnPrereq() async {
      final prereq = result.blockedByPrereq;
      if (prereq == null) return;

      // Look up tasks so we can respect the prerequisite's own prerequisites.
      final allTasks = ref.read(allTasksProvider).valueOrNull ?? [];
      final index = {for (final t in allTasks) t.id: t};

      TaskModel? nextBlocker;
      for (final id in prereq.prerequisiteIds) {
        final t = index[id];
        if (t != null && !t.isCompleted) {
          nextBlocker = t;
          break;
        }
      }

      ref.read(currentDrawProvider.notifier).state = DrawResult(
        task: prereq,
        blockedByPrereq: nextBlocker,
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
        title: const Text('Your Task'),
        actions: [
          IconButton(
            icon: const Icon(Icons.list_rounded),
            tooltip: 'View pile',
            onPressed: () => context.push('/tasks'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Spacer(),

            // Blocked banner
            if (result.isBlocked) ...[
              _BlockedBanner(
                prereq: result.blockedByPrereq!,
                onGoToPrereq: () {
                  // Fire-and-forget; the banner just switches focus
                  // to treating the prerequisite as the drawn task.
                  _focusOnPrereq();
                },
                onMarkDone: () async {
                  final messenger = ScaffoldMessenger.of(context);
                  final nav = GoRouter.of(context);
                  final repo = ref.read(taskRepoProvider);
                  await repo.markComplete(result.blockedByPrereq!.id);
                  messenger.showSnackBar(
                    SnackBar(
                      content: Text(
                        '"${result.blockedByPrereq!.title}" marked complete',
                      ),
                    ),
                  );
                  ref.read(currentDrawProvider.notifier).state = null;
                  nav.pop();
                },
              ),
              const SizedBox(height: 10),
            ],

            // Task card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _BurnerChips(task: task),
                    const SizedBox(height: 10),
                    Text(
                      task.title,
                      style: TextStyle(
                        color: cs.onSurface,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                      ),
                    ),
                    if (task.deferralCount > 0) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Deferred ${task.deferralCount} time${task.deferralCount == 1 ? '' : 's'}',
                        style: TextStyle(
                          color: cs.error.withAlpha(200),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const Spacer(),

            // Actions
            _DrawActions(task: task),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _BlockedBanner extends StatelessWidget {
  final TaskModel prereq;
  final VoidCallback onGoToPrereq;
  final VoidCallback onMarkDone;

  const _BlockedBanner({
    required this.prereq,
    required this.onGoToPrereq,
    required this.onMarkDone,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cs.error.withAlpha(30),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.error.withAlpha(80)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lock_rounded, size: 16, color: cs.error),
              const SizedBox(width: 6),
              Text(
                'Needs something first',
                style: TextStyle(
                  color: cs.error,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            prereq.title,
            style: TextStyle(color: cs.onSurface, fontSize: 14),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onGoToPrereq,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                    side: BorderSide(color: cs.error),
                    foregroundColor: cs.error,
                  ),
                  child: const Text('Go to prerequisite'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: onMarkDone,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                    side: BorderSide(color: cs.secondary),
                    foregroundColor: cs.secondary,
                  ),
                  child: const Text('Already done'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BurnerChips extends ConsumerWidget {
  final TaskModel task;
  const _BurnerChips({required this.task});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;

    return Wrap(
      spacing: 6,
      children: TaskState.values.map((s) {
        final selected = task.state == s;
        return ChoiceChip(
          label: Text(s.label),
          selected: selected,
          onSelected: (_) async {
            final repo = ref.read(taskRepoProvider);
            final updated = await repo.getById(task.id);
            if (updated == null) return;
            await repo.update(updated.copyWith(state: s));
            // Refresh draw result in memory
            final current = ref.read(currentDrawProvider);
            if (current != null) {
              ref.read(currentDrawProvider.notifier).state = DrawResultHelper.withUpdatedTask(
                current,
                updated.copyWith(state: s),
              );
            }
          },
          selectedColor: cs.primary.withAlpha(40),
          labelStyle: TextStyle(
            color: selected ? cs.primary : cs.onSurface.withAlpha(160),
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
          ),
        );
      }).toList(),
    );
  }
}

class _DrawActions extends ConsumerWidget {
  final TaskModel task;
  const _DrawActions({required this.task});

  Future<void> _complete(BuildContext context, WidgetRef ref) async {
    final taskRepo = ref.read(taskRepoProvider);
    final yardRepo = ref.read(yardRepoProvider);
    final shopRepo = ref.read(shopRepoProvider);
    final messenger = ScaffoldMessenger.of(context);
    final nav = GoRouter.of(context);

    await taskRepo.markComplete(task.id);
    await shopRepo.addCoins(1);

    final t = await taskRepo.getById(task.id);
    if (t != null) {
      await yardRepo.createBlock(
        taskId: task.id,
        sizeWeight: t.blockSizeWeight,
      );
    }

    // Check if parent project is now complete
    if (task.parentId != null) {
      final allDone = await taskRepo.allChildrenComplete(task.parentId!);
      if (allDone) {
        final children = await taskRepo.getChildren(task.parentId!);
        final totalWeight = children.fold<double>(
          0,
          (sum, c) => sum + c.blockSizeWeight,
        );
        final childIds = children.map((c) => c.id).toList();
        await yardRepo.deleteBlocksForTasks(childIds);
        await taskRepo.markComplete(task.parentId!);
        await yardRepo.createBlock(
          taskId: task.parentId!,
          sizeWeight: totalWeight,
          type: BlockType.composite,
        );
        await shopRepo.setLastCompletedProject(task.parentId);
      }
    }

    ref.read(currentDrawProvider.notifier).state = null;
    messenger.showSnackBar(const SnackBar(content: Text('Done! +1 🪙')));
    nav.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton.icon(
          onPressed: () => _complete(context, ref),
          icon: const Icon(Icons.check_rounded, size: 16),
          label: const Text('Mark Complete'),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed:
                    () => SplitTaskSheet.show(
                      context,
                      ref,
                      taskId: task.id,
                      taskTitle: task.title,
                    ),
                icon: const Icon(Icons.call_split_rounded, size: 14),
                label: const Text('Split'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () async {
                  final until = await ShelveModal.show(
                    context,
                    taskTitle: task.title,
                  );
                  if (until == null) return;
                  await ref.read(taskRepoProvider).shelve(task.id, until);
                  ref.read(currentDrawProvider.notifier).state = null;
                  if (context.mounted) context.pop();
                },
                icon: const Icon(Icons.bedtime_rounded, size: 14),
                label: const Text('Shelve'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () async {
            await ref.read(taskRepoProvider).incrementDeferral(task.id);
            if (context.mounted) context.pop();
          },
          icon: Icon(
            Icons.shuffle_rounded,
            size: 18,
            color: cs.onSurface.withAlpha(160),
          ),
          label: Text(
            'Draw Again',
            style: TextStyle(color: cs.onSurface.withAlpha(160)),
          ),
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: cs.outline),
          ),
        ),
      ],
    );
  }
}

class DrawResultHelper {
  static DrawResult withUpdatedTask(DrawResult r, TaskModel updated) {
    return DrawResult(
      task: updated,
      blockedByPrereq: r.blockedByPrereq,
    );
  }
}
