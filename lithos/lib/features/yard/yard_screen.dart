import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../domain/models/block_model.dart';
import '../../domain/models/task_model.dart';
import '../../providers/providers.dart';
import 'yard_widget.dart';

class YardScreen extends ConsumerStatefulWidget {
  const YardScreen({super.key});

  @override
  ConsumerState<YardScreen> createState() => _YardScreenState();
}

class _YardScreenState extends ConsumerState<YardScreen> {
  final GlobalKey<YardPhysicsWidgetState> _yardKey = GlobalKey();
  BlockModel? _selectedBlock;

  void _onBlockTap(BlockModel block) {
    setState(() {
      _selectedBlock = _selectedBlock?.id == block.id ? null : block;
    });
  }

  @override
  Widget build(BuildContext context) {
    final blocksAsync = ref.watch(allBlocksProvider);
    final allTasksAsync = ref.watch(allTasksProvider);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lithoyard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline_rounded),
            tooltip: 'Drag and flick blocks to play',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Drag blocks to move them. Flick to send them flying.'),
                ),
              );
            },
          ),
        ],
      ),
      body: blocksAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (blocks) {
          if (blocks.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.layers_outlined,
                    size: 64,
                    color: cs.onSurface.withAlpha(60),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Your Lithoyard is empty.',
                    style: TextStyle(
                      color: cs.onSurface.withAlpha(120),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Complete tasks to build your monument.',
                    style: TextStyle(
                      color: cs.onSurface.withAlpha(80),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            );
          }

          return Stack(
            children: [
              // Physics yard
              Positioned.fill(
                child: YardPhysicsWidget(
                  key: _yardKey,
                  blocks: blocks,
                  onBlockTap: _onBlockTap,
                ),
              ),

              // Block identity card
              if (_selectedBlock != null)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: _BlockCard(
                    block: _selectedBlock!,
                    allTasksAsync: allTasksAsync,
                    onClose: () => setState(() => _selectedBlock = null),
                    onTaskTap: (taskId) => context.push('/tasks/$taskId'),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _BlockCard extends ConsumerWidget {
  final BlockModel block;
  final AsyncValue<List<TaskModel>> allTasksAsync;
  final VoidCallback onClose;
  final void Function(String taskId) onTaskTap;

  const _BlockCard({
    required this.block,
    required this.allTasksAsync,
    required this.onClose,
    required this.onTaskTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final taskIndex = {
      for (final t in allTasksAsync.valueOrNull ?? <TaskModel>[]) t.id: t,
    };
    final task = taskIndex[block.taskId];
    final fmt = DateFormat('d MMM yyyy');

    return Card(
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(
                  block.type == BlockType.composite
                      ? Icons.layers_rounded
                      : Icons.crop_square_rounded,
                  size: 16,
                  color: cs.primary,
                ),
                const SizedBox(width: 6),
                Text(
                  block.type == BlockType.composite ? 'Project' : 'Task',
                  style: TextStyle(
                    color: cs.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close, size: 18),
                  onPressed: onClose,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  color: cs.onSurface.withAlpha(120),
                ),
              ],
            ),
            const SizedBox(height: 6),
            InkWell(
              onTap: task != null ? () => onTaskTap(task.id) : null,
              child: Text(
                task?.title ?? 'Unknown task',
                style: TextStyle(
                  color: cs.onSurface,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Text(
                  'Completed ${fmt.format(block.completedAt)}',
                  style: TextStyle(
                    color: cs.onSurface.withAlpha(140),
                    fontSize: 12,
                  ),
                ),
                if (task != null && task.deferralCount > 0) ...[
                  const SizedBox(width: 12),
                  Text(
                    'Deferred ${task.deferralCount}×',
                    style: TextStyle(
                      color: cs.error.withAlpha(180),
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
