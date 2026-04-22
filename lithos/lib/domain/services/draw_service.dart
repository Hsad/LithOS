import 'dart:math';
import '../models/task_model.dart';
import '../../core/constants.dart';

class DrawResult {
  final TaskModel task;
  final TaskModel? blockedByPrereq;

  const DrawResult({required this.task, this.blockedByPrereq});

  bool get isBlocked => blockedByPrereq != null;
}

class DrawService {
  final Random _rng = Random();

  /// Returns a DrawResult with the drawn task.
  /// If the task has an unmet prerequisite, [DrawResult.blockedByPrereq]
  /// holds the prerequisite task so the UI can show it.
  DrawResult? draw({
    required List<TaskModel> eligibleTasks,
    required Map<String, TaskModel> taskIndex,
    required bool projectSequenceWeighted,
    required String? lastCompletedProjectId,
  }) {
    if (eligibleTasks.isEmpty) return null;

    final weights = <int, double>{};
    for (var i = 0; i < eligibleTasks.length; i++) {
      final task = eligibleTasks[i];
      double w = task.state.drawWeight;
      if (projectSequenceWeighted &&
          lastCompletedProjectId != null &&
          task.parentId == lastCompletedProjectId) {
        w *= kProjectSequenceBoost;
      }
      weights[i] = w;
    }

    final total = weights.values.fold(0.0, (a, b) => a + b);
    if (total <= 0) return null;

    var roll = _rng.nextDouble() * total;
    int picked = eligibleTasks.length - 1;
    for (final entry in weights.entries) {
      roll -= entry.value;
      if (roll <= 0) {
        picked = entry.key;
        break;
      }
    }

    final task = eligibleTasks[picked];

    // Check for unmet prerequisites (returning the first unmet one, if any).
    for (final prereqId in task.prerequisiteIds) {
      final prereq = taskIndex[prereqId];
      if (prereq != null && !prereq.isCompleted) {
        return DrawResult(task: task, blockedByPrereq: prereq);
      }
    }

    return DrawResult(task: task);
  }
}
