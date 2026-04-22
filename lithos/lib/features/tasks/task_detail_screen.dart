import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/models/task_model.dart';
import '../../domain/models/block_model.dart';
import '../../providers/providers.dart';
import 'shelve_modal.dart';
import 'split_task_sheet.dart';

class TaskDetailScreen extends ConsumerWidget {
  final String taskId;
  const TaskDetailScreen({super.key, required this.taskId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allTasksAsync = ref.watch(allTasksProvider);

    return allTasksAsync.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('$e'))),
      data: (allTasks) {
        final taskIndex = {for (final t in allTasks) t.id: t};
        final task = taskIndex[taskId];
        if (task == null) {
          return const Scaffold(
            body: Center(child: Text('Task not found')),
          );
        }
        final children = allTasks.where((t) => t.parentId == taskId).toList();
        final prereqs = task.prerequisiteIds
            .map((id) => taskIndex[id])
            .whereType<TaskModel>()
            .toList();
        final dependents = allTasks
            .where((t) => t.prerequisiteIds.contains(taskId))
            .toList();
        final siblings =
            task.parentId == null
                ? const <TaskModel>[]
                : (allTasks
                        .where((t) => t.parentId == task.parentId)
                        .toList()
                      ..sort(
                        (a, b) => a.createdAt.compareTo(b.createdAt),
                      ));

        return _TaskDetailView(
          task: task,
          children: children,
          prereqs: prereqs,
          dependents: dependents,
          siblings: siblings,
          taskIndex: taskIndex,
        );
      },
    );
  }
}

class _TaskDetailView extends ConsumerStatefulWidget {
  final TaskModel task;
  final List<TaskModel> children;
  final List<TaskModel> prereqs;
  final List<TaskModel> dependents;
  final List<TaskModel> siblings;
  final Map<String, TaskModel> taskIndex;

  const _TaskDetailView({
    required this.task,
    required this.children,
    required this.prereqs,
    required this.dependents,
    required this.siblings,
    required this.taskIndex,
  });

  @override
  ConsumerState<_TaskDetailView> createState() => _TaskDetailViewState();
}

class _TaskDetailViewState extends ConsumerState<_TaskDetailView> {
  late TextEditingController _titleCtrl;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.task.title);
  }

  @override
  void didUpdateWidget(covariant _TaskDetailView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.task.id != widget.task.id) {
      _titleCtrl.text = widget.task.title;
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveTitle() async {
    if (!mounted) return;
    final newTitle = _titleCtrl.text.trim();
    if (newTitle.isEmpty || newTitle == widget.task.title) return;
    await ref.read(taskRepoProvider).update(
      widget.task.copyWith(title: newTitle),
    );
  }

  Future<void> _pickPrerequisite(BuildContext context) async {
    final allTasks = ref.read(allTasksProvider).valueOrNull ?? [];
    final candidates = allTasks.where(
      (t) => t.id != widget.task.id && !t.isProject && !t.isCompleted,
    ).toList();

    final picked = await showModalBottomSheet<List<TaskModel>>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (_) => _PrerequisitePicker(
                candidates: candidates,
                currentParentId: widget.task.parentId,
                initiallySelectedIds: widget.task.prerequisiteIds,
                onCreateNew: () async {
                  Navigator.of(context).pop();
                  await _createNewPrerequisite(context);
                },
              ),
    );

    if (picked != null && picked.isNotEmpty) {
      final existing = widget.task.prerequisiteIds;
      final newIds = {
        ...existing,
        ...picked.map((t) => t.id),
      }.toList();
      await ref.read(taskRepoProvider).setPrerequisites(
            widget.task.id,
            newIds,
          );
    }
  }

  Future<void> _createNewPrerequisite(BuildContext context) async {
    final ctrl = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            title: const Text('New prerequisite'),
            content: TextField(
              controller: ctrl,
              autofocus: true,
              decoration: const InputDecoration(hintText: 'Task title…'),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: const Text('Create'),
              ),
            ],
          ),
    );
    if (confirmed == true && ctrl.text.trim().isNotEmpty) {
      final repo = ref.read(taskRepoProvider);
      final newTask = await repo.create(title: ctrl.text.trim());
      await repo.addPrerequisites(widget.task.id, [newTask.id]);
    }
  }

  static const double _kSiblingNavSize = 52;
  static const double _kSiblingIconSize = 28;

  Widget _buildTitleAndIdSection(
    BuildContext context,
    ColorScheme cs,
    TaskModel task,
  ) {
    final siblings = widget.siblings;
    final siblingIndex = siblings.indexWhere((t) => t.id == task.id);
    final showSiblingNav =
        siblings.length > 1 && siblingIndex >= 0;

    final titleField = TextField(
      controller: _titleCtrl,
      textInputAction: TextInputAction.done,
      onSubmitted: (_) {
        _saveTitle();
        FocusScope.of(context).unfocus();
      },
      onEditingComplete: () {
        _saveTitle();
        FocusScope.of(context).unfocus();
      },
      onTapOutside: (_) {
        _saveTitle();
        FocusScope.of(context).unfocus();
      },
      style: TextStyle(
        color: cs.onSurface,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      decoration: const InputDecoration(labelText: 'Title'),
    );

    final idText = SelectableText(
      task.id,
      style: TextStyle(
        fontFamily: 'monospace',
        fontSize: 11,
        height: 1.35,
        color: cs.onSurface.withAlpha(130),
      ),
    );

    if (!showSiblingNav) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          titleField,
          const SizedBox(height: 8),
          idText,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SiblingNavButton(
          icon: Icons.chevron_left_rounded,
          enabled: siblingIndex > 0,
          iconSize: _kSiblingIconSize,
          size: _kSiblingNavSize,
          colorScheme: cs,
          onNavigate: () async {
            await _saveTitle();
            if (!context.mounted) return;
            context.pushReplacement(
              '/tasks/${siblings[siblingIndex - 1].id}',
            );
          },
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              titleField,
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(siblings.length, (i) {
                  final active = i == siblingIndex;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeOut,
                      width: active ? 8 : 5,
                      height: active ? 8 : 5,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color:
                            active
                                ? cs.primary
                                : cs.outline.withAlpha(120),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 8),
              idText,
            ],
          ),
        ),
        _SiblingNavButton(
          icon: Icons.chevron_right_rounded,
          enabled: siblingIndex < siblings.length - 1,
          iconSize: _kSiblingIconSize,
          size: _kSiblingNavSize,
          colorScheme: cs,
          onNavigate: () async {
            await _saveTitle();
            if (!context.mounted) return;
            context.pushReplacement(
              '/tasks/${siblings[siblingIndex + 1].id}',
            );
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final task = widget.task;

    Future<void> _markComplete() async {
      final taskRepo = ref.read(taskRepoProvider);
      final yardRepo = ref.read(yardRepoProvider);
      final shopRepo = ref.read(shopRepoProvider);
      final messenger = ScaffoldMessenger.of(context);

      await taskRepo.markComplete(task.id);
      await shopRepo.addCoins(1);

      final t = await taskRepo.getById(task.id);
      if (t != null) {
        await yardRepo.createBlock(
          taskId: task.id,
          sizeWeight: t.blockSizeWeight,
        );
      }

      // If this task is a child, propagate project completion the same
      // way the draw screen does.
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

      if (mounted) {
        messenger.showSnackBar(
          const SnackBar(content: Text('Task marked complete')),
        );
      }
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
        title: Text(task.isProject ? 'Project' : 'Task'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          _buildTitleAndIdSection(context, cs, task),

          const SizedBox(height: 20),

          // State
          Text(
            'Priority',
            style: TextStyle(
              color: cs.onSurface.withAlpha(160),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            children: TaskState.values.map((s) {
              final selected = task.state == s;
              return ChoiceChip(
                label: Text(s.label),
                selected: selected,
                onSelected: (_) async {
                  if (s == TaskState.shelved) {
                    final until = await ShelveModal.show(
                      context,
                      taskTitle: task.title,
                    );
                    if (until == null) return;
                    await ref.read(taskRepoProvider).shelve(task.id, until);
                  } else {
                    await ref.read(taskRepoProvider).update(
                      task.copyWith(state: s),
                    );
                  }
                },
                selectedColor: cs.primary.withAlpha(40),
                labelStyle: TextStyle(
                  color:
                      selected ? cs.primary : cs.onSurface.withAlpha(160),
                  fontSize: 12,
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),

          // Prerequisite
          Row(
            children: [
              Icon(
                Icons.link_rounded,
                size: 16,
                color: cs.onSurface.withAlpha(160),
              ),
              const SizedBox(width: 6),
              Text(
                'Prerequisite',
                style: TextStyle(
                  color: cs.onSurface.withAlpha(160),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          if (widget.prereqs.isNotEmpty) ...[
            const SizedBox(height: 6),
            ...widget.prereqs.map(
              (p) => InkWell(
                onTap: () => context.push('/tasks/${p.id}'),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      Icon(
                        p.isCompleted
                            ? Icons.check_circle_rounded
                            : Icons.radio_button_unchecked,
                        size: 18,
                        color: p.isCompleted
                            ? cs.secondary
                            : cs.onSurface.withAlpha(160),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          p.title,
                          style: TextStyle(
                            color: cs.onSurface,
                            fontSize: 14,
                            decoration: p.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.close_rounded,
                          size: 16,
                          color: cs.onSurface.withAlpha(120),
                        ),
                        tooltip: 'Remove',
                        onPressed: () async {
                          await ref
                              .read(taskRepoProvider)
                              .removePrerequisite(task.id, p.id);
                        },
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: cs.onSurface.withAlpha(80),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _pickPrerequisite(context),
                  icon: const Icon(Icons.search_rounded, size: 16),
                  label: const Text('Link existing'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _createNewPrerequisite(context),
                  icon: const Icon(Icons.add_rounded, size: 16),
                  label: const Text('Create new'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                  ),
                ),
              ),
            ],
          ),

          // Dependents (tasks that rely on this one)
          if (widget.dependents.isNotEmpty) ...[
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(
                  Icons.lock_rounded,
                  size: 16,
                  color: cs.onSurface.withAlpha(160),
                ),
                const SizedBox(width: 6),
                Text(
                  'Blocked tasks',
                  style: TextStyle(
                    color: cs.onSurface.withAlpha(160),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ...widget.dependents.map(
              (t) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  t.isCompleted
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked,
                  size: 18,
                  color: t.isCompleted
                      ? cs.secondary
                      : cs.onSurface.withAlpha(160),
                ),
                title: Text(
                  t.title,
                  style: TextStyle(
                    color: cs.onSurface,
                    fontSize: 14,
                    decoration:
                        t.isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(
                  t.state.label,
                  style: TextStyle(
                    color: cs.onSurface.withAlpha(130),
                    fontSize: 11,
                  ),
                ),
                onTap: () => context.push('/tasks/${t.id}'),
              ),
            ),
          ],

          // Subtasks / Split
          if (task.isProject || widget.children.isNotEmpty) ...[
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(
                  Icons.account_tree_rounded,
                  size: 16,
                  color: cs.onSurface.withAlpha(160),
                ),
                const SizedBox(width: 6),
                Text(
                  'Subtasks',
                  style: TextStyle(
                    color: cs.onSurface.withAlpha(160),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed:
                      () => SplitTaskSheet.show(
                        context,
                        ref,
                        taskId: task.id,
                        taskTitle: task.title,
                      ),
                  icon: const Icon(Icons.add_rounded, size: 16),
                  label: const Text('Add'),
                ),
              ],
            ),
            ...widget.children.map(
              (child) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  child.isCompleted
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked,
                  size: 18,
                  color:
                      child.isCompleted ? cs.secondary : cs.onSurface.withAlpha(160),
                ),
                title: Text(
                  child.title,
                  style: TextStyle(
                    color: cs.onSurface,
                    fontSize: 14,
                    decoration:
                        child.isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                onTap: () => context.push('/tasks/${child.id}'),
              ),
            ),
          ] else ...[
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed:
                  () => SplitTaskSheet.show(
                    context,
                    ref,
                    taskId: task.id,
                    taskTitle: task.title,
                  ),
              icon: const Icon(Icons.call_split_rounded, size: 16),
              label: const Text('Split into subtasks'),
            ),
          ],

          const SizedBox(height: 24),

          if (!task.isCompleted)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _markComplete,
                icon: const Icon(Icons.check_rounded, size: 16),
                label: const Text('Mark complete'),
              ),
            ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _SiblingNavButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final double iconSize;
  final double size;
  final ColorScheme colorScheme;
  final Future<void> Function() onNavigate;

  const _SiblingNavButton({
    required this.icon,
    required this.enabled,
    required this.iconSize,
    required this.size,
    required this.colorScheme,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final fg =
        enabled
            ? colorScheme.primary
            : colorScheme.onSurface.withAlpha(50);
    return SizedBox(
      width: size,
      height: size,
      child: IconButton(
        padding: EdgeInsets.zero,
        icon: Icon(icon, size: iconSize),
        style: IconButton.styleFrom(
          minimumSize: Size(size, size),
          fixedSize: Size(size, size),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          foregroundColor: fg,
        ),
        onPressed:
            enabled
                ? () async {
                  await onNavigate();
                }
                : null,
      ),
    );
  }
}

class _PrerequisitePicker extends StatefulWidget {
  final List<TaskModel> candidates;
  final String? currentParentId;
  final VoidCallback onCreateNew;
  final List<String> initiallySelectedIds;

  const _PrerequisitePicker({
    required this.candidates,
    required this.currentParentId,
    required this.onCreateNew,
    required this.initiallySelectedIds,
  });

  @override
  State<_PrerequisitePicker> createState() => _PrerequisitePickerState();
}

class _PrerequisitePickerState extends State<_PrerequisitePicker> {
  final _searchCtrl = TextEditingController();
  String _query = '';
  late Set<String> _selectedIds = {};

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    // Same project tasks first, then everything else
    final sameProject = widget.candidates
        .where(
          (t) =>
              widget.currentParentId != null &&
              t.parentId == widget.currentParentId,
        )
        .toList();
    final others = widget.candidates
        .where(
          (t) =>
              widget.currentParentId == null ||
              t.parentId != widget.currentParentId,
        )
        .toList();

    bool matches(TaskModel t) =>
        _query.isEmpty ||
        t.title.toLowerCase().contains(_query.toLowerCase());

    final filteredSame = sameProject.where(matches).toList();
    final filteredOthers = others.where(matches).toList();

    _selectedIds = _selectedIds.isEmpty
        ? widget.initiallySelectedIds.toSet()
        : _selectedIds;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.75,
      minChildSize: 0.4,
      builder: (_, scrollCtrl) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            children: [
              // Handle + title
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
                child: Column(
                  children: [
                    Container(
                      width: 36,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: cs.outline,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Text(
                      'Pick a prerequisite',
                      style: TextStyle(
                        color: cs.onSurface,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              // Search box
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: TextField(
                  controller: _searchCtrl,
                  autofocus: false,
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: 'Search tasks…',
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      size: 18,
                      color: cs.onSurface.withAlpha(140),
                    ),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close, size: 16),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _query = '');
                            },
                          )
                        : null,
                  ),
                ),
              ),
              const SizedBox(height: 6),

              // Create new
              ListTile(
                leading: Icon(Icons.add_circle_rounded, color: cs.primary, size: 20),
                title: Text(
                  'Create new task as prerequisite',
                  style: TextStyle(color: cs.primary, fontSize: 13),
                ),
                onTap: widget.onCreateNew,
              ),
              const Divider(height: 1),

              // List
              Expanded(
                child: ListView(
                  controller: scrollCtrl,
                  padding: const EdgeInsets.only(bottom: 12),
                  children: [
                    if (filteredSame.isNotEmpty) ...[
                      _PickerSection(label: 'Same Project'),
                      ...filteredSame.map(
                        (t) => _PickerTile(
                          task: t,
                          selected: _selectedIds.contains(t.id),
                          onTap: () {
                            setState(() {
                              if (_selectedIds.contains(t.id)) {
                                _selectedIds.remove(t.id);
                              } else {
                                _selectedIds.add(t.id);
                              }
                            });
                          },
                        ),
                      ),
                    ],
                    if (filteredOthers.isNotEmpty) ...[
                      if (filteredSame.isNotEmpty)
                        const Divider(height: 8),
                      _PickerSection(
                        label: filteredSame.isNotEmpty
                            ? 'Other Tasks'
                            : 'All Tasks',
                      ),
                      ...filteredOthers.map(
                        (t) => _PickerTile(
                          task: t,
                          selected: _selectedIds.contains(t.id),
                          onTap: () {
                            setState(() {
                              if (_selectedIds.contains(t.id)) {
                                _selectedIds.remove(t.id);
                              } else {
                                _selectedIds.add(t.id);
                              }
                            });
                          },
                        ),
                      ),
                    ],
                    if (filteredSame.isEmpty && filteredOthers.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Center(
                          child: Text(
                            _query.isEmpty
                                ? 'No other tasks'
                                : 'No matches for "$_query"',
                            style: TextStyle(
                              color: cs.onSurface.withAlpha(120),
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _selectedIds.isEmpty
                              ? null
                              : () {
                                  final selected = [
                                    ...filteredSame,
                                    ...filteredOthers,
                                  ].where((t) => _selectedIds.contains(t.id))
                                      .toList();
                                  Navigator.of(context).pop(selected);
                                },
                          child: Text(
                            _selectedIds.isEmpty
                                ? 'Select prerequisites'
                                : 'Link ${_selectedIds.length} '
                                    'prerequisite${_selectedIds.length == 1 ? '' : 's'}',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PickerSection extends StatelessWidget {
  final String label;
  const _PickerSection({required this.label});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 4),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: cs.onSurface.withAlpha(140),
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.0,
        ),
      ),
    );
  }
}

class _PickerTile extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onTap;
  final bool selected;
  const _PickerTile({
    required this.task,
    required this.onTap,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(
        selected
            ? Icons.check_circle_rounded
            : Icons.radio_button_unchecked,
        size: 18,
        color: selected ? cs.primary : cs.onSurface.withAlpha(140),
      ),
      title: Text(
        task.title,
        style: TextStyle(color: cs.onSurface, fontSize: 13),
      ),
      subtitle: Text(
        task.state.label,
        style: TextStyle(color: cs.onSurface.withAlpha(110), fontSize: 11),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        size: 16,
        color: cs.onSurface.withAlpha(80),
      ),
      onTap: onTap,
    );
  }
}
