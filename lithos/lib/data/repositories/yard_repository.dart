import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../database.dart';
import '../../domain/models/block_model.dart';

class YardRepository {
  final AppDatabase _db;
  static const _uuid = Uuid();

  YardRepository(this._db);

  Future<List<BlockModel>> getAllBlocks() async {
    final rows = await _db.select(_db.blocks).get();
    return rows.map(BlockModel.fromEntry).toList();
  }

  Stream<List<BlockModel>> watchBlocks() {
    return _db.select(_db.blocks).watch().map(
      (rows) => rows.map(BlockModel.fromEntry).toList(),
    );
  }

  Future<BlockModel?> getBlockForTask(String taskId) async {
    final row =
        await (_db.select(_db.blocks)
          ..where((b) => b.taskId.equals(taskId))).getSingleOrNull();
    return row != null ? BlockModel.fromEntry(row) : null;
  }

  Future<BlockModel> createBlock({
    required String taskId,
    required double sizeWeight,
    BlockType type = BlockType.standard,
    String? skinId,
  }) async {
    final id = _uuid.v4();
    final now = DateTime.now().millisecondsSinceEpoch;
    await _db.into(_db.blocks).insert(
      BlocksCompanion.insert(
        id: id,
        taskId: taskId,
        completedAt: now,
        type: Value(type == BlockType.composite ? 'composite' : 'standard'),
        sizeWeight: sizeWeight,
        skinId: Value(skinId),
      ),
    );
    return (await _getById(id))!;
  }

  Future<void> savePose(
    String blockId, {
    required double x,
    required double y,
    required double angle,
    required bool settled,
  }) async {
    await (_db.update(_db.blocks)
      ..where((b) => b.id.equals(blockId))).write(
      BlocksCompanion(
        poseX: Value(x),
        poseY: Value(y),
        poseAngle: Value(angle),
        isSettled: Value(settled),
      ),
    );
  }

  Future<void> deleteBlocksForTasks(List<String> taskIds) async {
    await (_db.delete(_db.blocks)
      ..where((b) => b.taskId.isIn(taskIds))).go();
  }

  Future<BlockModel?> _getById(String id) async {
    final row =
        await (_db.select(_db.blocks)..where((b) => b.id.equals(id)))
            .getSingleOrNull();
    return row != null ? BlockModel.fromEntry(row) : null;
  }
}
