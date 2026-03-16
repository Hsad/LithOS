import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../database.dart';
import '../../domain/models/task_model.dart';

class TaskRepository {
  final AppDatabase _db;
  static const _uuid = Uuid();

  TaskRepository(this._db);

  Future<List<TaskModel>> getAll() async {
    final rows = await _db.select(_db.tasks).get();
    return rows.map(TaskModel.fromEntry).toList();
  }

  Stream<List<TaskModel>> watchAll() {
    return (_db.select(_db.tasks)).watch().map(
      (rows) => rows.map(TaskModel.fromEntry).toList(),
    );
  }

  Future<TaskModel?> getById(String id) async {
    final row =
        await (_db.select(_db.tasks)..where((t) => t.id.equals(id)))
            .getSingleOrNull();
    return row != null ? TaskModel.fromEntry(row) : null;
  }

  Future<List<TaskModel>> getChildren(String parentId) async {
    final rows =
        await (_db.select(_db.tasks)
          ..where((t) => t.parentId.equals(parentId))).get();
    return rows.map(TaskModel.fromEntry).toList();
  }

  /// Leaf tasks that are eligible for drawing (not completed, not shelved).
  Future<List<TaskModel>> getEligibleLeafTasks() async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final rows =
        await (_db.select(_db.tasks)
          ..where(
            (t) =>
                t.completedAt.isNull() &
                t.isProject.equals(false) &
                (t.state.equals('shelved').not() |
                    t.shelvedUntil.isSmallerOrEqualValue(now)),
          )).get();
    return rows.map(TaskModel.fromEntry).toList();
  }

  Future<TaskModel> create({
    required String title,
    String? parentId,
    TaskState state = TaskState.normal,
  }) async {
    final id = _uuid.v4();
    final now = DateTime.now().millisecondsSinceEpoch;
    await _db.into(_db.tasks).insert(
      TasksCompanion.insert(
        id: id,
        title: title,
        parentId: Value(parentId),
        state: Value(state.key),
        createdAt: now,
      ),
    );
    return (await getById(id))!;
  }

  Future<void> update(TaskModel task) async {
    await (_db.update(_db.tasks)..where((t) => t.id.equals(task.id))).write(
      TasksCompanion(
        title: Value(task.title),
        parentId: Value(task.parentId),
        state: Value(task.state.key),
        isProject: Value(task.isProject),
        prerequisiteId: Value(task.prerequisiteId),
        deferralCount: Value(task.deferralCount),
        completedAt: Value(
          task.completedAt?.millisecondsSinceEpoch,
        ),
        shelvedUntil: Value(
          task.shelvedUntil?.millisecondsSinceEpoch,
        ),
      ),
    );
  }

  Future<void> markComplete(String id) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await (_db.update(_db.tasks)..where((t) => t.id.equals(id))).write(
      TasksCompanion(completedAt: Value(now)),
    );
  }

  Future<void> incrementDeferral(String id) async {
    await _db.customUpdate(
      'UPDATE tasks SET deferral_count = deferral_count + 1 WHERE id = ?',
      variables: [Variable.withString(id)],
    );
  }

  Future<void> shelve(String id, DateTime until) async {
    await (_db.update(_db.tasks)..where((t) => t.id.equals(id))).write(
      TasksCompanion(
        state: const Value('shelved'),
        shelvedUntil: Value(until.millisecondsSinceEpoch),
      ),
    );
  }

  Future<void> unshelveExpired() async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await (_db.update(_db.tasks)
      ..where(
        (t) =>
            t.state.equals('shelved') &
            t.shelvedUntil.isSmallerOrEqualValue(now),
      )).write(
      const TasksCompanion(
        state: Value('normal'),
        shelvedUntil: Value(null),
      ),
    );
  }

  /// Convert leaf task to project and add first subtask.
  Future<TaskModel> splitIntoProject(
    String parentId,
    List<String> subtaskTitles,
  ) async {
    await (_db.update(_db.tasks)
      ..where((t) => t.id.equals(parentId))).write(
      const TasksCompanion(isProject: Value(true)),
    );
    TaskModel? last;
    for (final title in subtaskTitles) {
      last = await create(title: title, parentId: parentId);
    }
    return last ?? (await getById(parentId))!;
  }

  Future<void> setPrerequisite(String taskId, String prereqId) async {
    await (_db.update(_db.tasks)..where((t) => t.id.equals(taskId))).write(
      TasksCompanion(prerequisiteId: Value(prereqId)),
    );
  }

  Future<void> clearPrerequisite(String taskId) async {
    await (_db.update(_db.tasks)..where((t) => t.id.equals(taskId))).write(
      const TasksCompanion(prerequisiteId: Value(null)),
    );
  }

  Future<bool> isPrerequisiteMet(String? prereqId) async {
    if (prereqId == null) return true;
    final prereq = await getById(prereqId);
    return prereq == null || prereq.isCompleted;
  }

  /// Check if all children of a project are complete.
  Future<bool> allChildrenComplete(String projectId) async {
    final children = await getChildren(projectId);
    if (children.isEmpty) return false;
    return children.every((c) => c.isCompleted);
  }
}
