import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';

class SplitTaskSheet extends ConsumerStatefulWidget {
  final String taskId;
  final String taskTitle;

  const SplitTaskSheet({
    super.key,
    required this.taskId,
    required this.taskTitle,
  });

  static Future<void> show(
    BuildContext context,
    WidgetRef ref, {
    required String taskId,
    required String taskTitle,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (_) => SplitTaskSheet(taskId: taskId, taskTitle: taskTitle),
    );
  }

  @override
  ConsumerState<SplitTaskSheet> createState() => _SplitTaskSheetState();
}

class _SplitTaskSheetState extends ConsumerState<SplitTaskSheet> {
  final _controller = TextEditingController();
  final List<String> _subtasks = [];

  void _add() {
    final t = _controller.text.trim();
    if (t.isEmpty) return;
    setState(() => _subtasks.add(t));
    _controller.clear();
  }

  Future<void> _confirm() async {
    _add();
    if (_subtasks.isEmpty) return;
    final repo = ref.read(taskRepoProvider);
    await repo.splitIntoProject(widget.taskId, _subtasks);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        top: 24,
        left: 24,
        right: 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: cs.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Split into subtasks',
            style: TextStyle(
              color: cs.onSurface,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            widget.taskTitle,
            style: TextStyle(color: cs.onSurface.withAlpha(160), fontSize: 14),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 16),
          if (_subtasks.isNotEmpty) ...[
            ...List.generate(
              _subtasks.length,
              (i) => ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  Icons.radio_button_unchecked,
                  size: 16,
                  color: cs.primary,
                ),
                title: Text(
                  _subtasks[i],
                  style: TextStyle(color: cs.onSurface, fontSize: 14),
                ),
                trailing: IconButton(
                  icon: Icon(
                    Icons.close,
                    size: 16,
                    color: cs.onSurface.withAlpha(120),
                  ),
                  onPressed:
                      () => setState(() => _subtasks.removeAt(i)),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _add(),
                  decoration: const InputDecoration(
                    hintText: 'Add a subtask…',
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: _add,
                icon: Icon(Icons.add_circle_rounded, color: cs.primary),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _subtasks.isEmpty ? null : _confirm,
              child: const Text('Create Project'),
            ),
          ),
        ],
      ),
    );
  }
}
