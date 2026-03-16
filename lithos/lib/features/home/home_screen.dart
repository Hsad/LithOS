import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/providers.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _addTask() async {
    final title = _controller.text.trim();
    if (title.isEmpty) return;
    final repo = ref.read(taskRepoProvider);
    await repo.unshelveExpired();
    await repo.create(title: title);
    _controller.clear();
    _focusNode.requestFocus();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Added: $title'),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  Future<void> _draw() async {
    final taskRepo = ref.read(taskRepoProvider);
    await taskRepo.unshelveExpired();

    final eligible = await taskRepo.getEligibleLeafTasks();
    if (eligible.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No tasks in the pile. Add something!')),
        );
      }
      return;
    }

    final allTasks = await taskRepo.getAll();
    final taskIndex = {for (final t in allTasks) t.id: t};
    final economy = await ref.read(shopRepoProvider).getEconomy();

    final service = ref.read(drawServiceProvider);
    final result = service.draw(
      eligibleTasks: eligible,
      taskIndex: taskIndex,
      projectSequenceWeighted:
          economy.projectSequenceMode == 'weighted',
      lastCompletedProjectId: economy.lastCompletedProjectId,
    );

    if (result == null) return;

    // Increment deferral on previous draw if there was one
    final previous = ref.read(currentDrawProvider);
    if (previous != null) {
      await taskRepo.incrementDeferral(previous.task.id);
    }

    ref.read(currentDrawProvider.notifier).state = result;
    if (mounted) context.push('/draw');
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final economy = ref.watch(economyProvider).valueOrNull;
    final coins = economy?.coinBalance ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('LithOS'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton.icon(
              onPressed: () => context.push('/settings'),
              icon: Icon(Icons.settings_rounded, size: 18, color: cs.onSurface.withAlpha(160)),
              label: Text(
                '🪙 $coins',
                style: TextStyle(
                  color: cs.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            children: [
              const Spacer(),
              Text(
                'LithOS',
                style: TextStyle(
                  color: cs.primary,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'one small thing at a time',
                style: TextStyle(
                  color: cs.onSurface.withAlpha(140),
                  fontSize: 12,
                ),
              ),
              const Spacer(),
              TextField(
                controller: _controller,
                focusNode: _focusNode,
                autofocus: false,
                minLines: 1,
                maxLines: 3,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _addTask(),
                style: TextStyle(color: cs.onSurface, fontSize: 14),
                decoration: const InputDecoration(
                  hintText: "what's on your mind?",
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _addTask,
                      child: const Text('Add'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: _draw,
                      child: const Text('Draw'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              TextButton.icon(
                onPressed: () => context.push('/tasks'),
                icon: Icon(
                  Icons.list_rounded,
                  size: 14,
                  color: cs.onSurface.withAlpha(120),
                ),
                label: Text(
                  'view pile',
                  style: TextStyle(
                    color: cs.onSurface.withAlpha(120),
                    fontSize: 12,
                  ),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
