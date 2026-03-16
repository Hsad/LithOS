import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/models/task_model.dart';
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
        final prereq =
            task.prerequisiteId != null
                ? taskIndex[task.prerequisiteId]
                : null;

        return _TaskDetailView(
          task: task,
          children: children,
          prereq: prereq,
          taskIndex: taskIndex,
        );
      },
    );
  }
}

class _TaskDetailView extends ConsumerStatefulWidget {
  final TaskModel task;
  final List<TaskModel> children;
  final TaskModel? prereq;
  final Map<String, TaskModel> taskIndex;

  const _TaskDetailView({
    required this.task,
    required this.children,
    required this.prereq,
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
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveTitle() async {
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

    final picked = await showModalBottomSheet<TaskModel?>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (_) => _PrerequisitePicker(
            candidates: candidates,
            currentParentId: widget.task.parentId,
            onCreateNew: () async {
              Navigator.of(context).pop();
              await _createNewPrerequisite(context);
            },
          ),
    );

    if (picked != null) {
      await ref.read(taskRepoProvider).setPrerequisite(
        widget.task.id,
        picked.id,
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
      await repo.setPrerequisite(widget.task.id, newTask.id);
    }
    ctrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final task = widget.task;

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
          // Title
          TextField(
            controller: _titleCtrl,
            onEditingComplete: _saveTitle,
            onTapOutside: (_) => _saveTitle(),
            style: TextStyle(
              color: cs.onSurface,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
            decoration: const InputDecoration(labelText: 'Title'),
          ),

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
              const Spacer(),
              if (widget.prereq != null)
                TextButton(
                  onPressed: () async {
                    await ref.read(taskRepoProvider).clearPrerequisite(
                      task.id,
                    );
                  },
                  child: const Text('Clear'),
                ),
            ],
          ),
          if (widget.prereq != null) ...[
            const SizedBox(height: 6),
            InkWell(
              onTap: () => context.push('/tasks/${widget.prereq!.id}'),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Icon(
                      widget.prereq!.isCompleted
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked,
                      size: 18,
                      color: widget.prereq!.isCompleted
                          ? cs.secondary
                          : cs.onSurface.withAlpha(160),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        widget.prereq!.title,
                        style: TextStyle(
                          color: cs.onSurface,
                          fontSize: 14,
                          decoration: widget.prereq!.isCompleted
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: cs.onSurface.withAlpha(80),
                    ),
                  ],
                ),
              ),
            ),
          ] else ...[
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

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _PrerequisitePicker extends StatefulWidget {
  final List<TaskModel> candidates;
  final String? currentParentId;
  final VoidCallback onCreateNew;

  const _PrerequisitePicker({
    required this.candidates,
    required this.currentParentId,
    required this.onCreateNew,
  });

  @override
  State<_PrerequisitePicker> createState() => _PrerequisitePickerState();
}

class _PrerequisitePickerState extends State<_PrerequisitePicker> {
  final _searchCtrl = TextEditingController();
  String _query = '';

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
                          onTap: () => Navigator.of(context).pop(t),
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
                          onTap: () => Navigator.of(context).pop(t),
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
  const _PickerTile({required this.task, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListTile(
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
