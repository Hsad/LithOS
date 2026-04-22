import '../../data/database.dart';

enum BlockType { standard, composite }

class BlockModel {
  final String id;
  final String taskId;
  final DateTime completedAt;
  final BlockType type;
  final double sizeWeight;
  /// Approximate number of component parts this block represents.
  /// For composite blocks created from projects, this is the number of
  /// child tasks merged. For older data it is approximated from sizeWeight.
  final int partCount;
  final String? skinId;
  final double poseX;
  final double poseY;
  final double poseAngle;
  final bool isSettled;

  const BlockModel({
    required this.id,
    required this.taskId,
    required this.completedAt,
    required this.type,
    required this.sizeWeight,
    required this.partCount,
    this.skinId,
    required this.poseX,
    required this.poseY,
    required this.poseAngle,
    required this.isSettled,
  });

  BlockModel copyWith({
    double? poseX,
    double? poseY,
    double? poseAngle,
    bool? isSettled,
    String? skinId,
  }) {
    return BlockModel(
      id: id,
      taskId: taskId,
      completedAt: completedAt,
      type: type,
      sizeWeight: sizeWeight,
      partCount: partCount,
      skinId: skinId ?? this.skinId,
      poseX: poseX ?? this.poseX,
      poseY: poseY ?? this.poseY,
      poseAngle: poseAngle ?? this.poseAngle,
      isSettled: isSettled ?? this.isSettled,
    );
  }

  static BlockModel fromEntry(BlockEntry e) {
    final type =
        e.type == 'composite' ? BlockType.composite : BlockType.standard;
    // Fallback: approximate part count from sizeWeight so existing blocks
    // get a reasonable subdivision. Standard blocks count as 1.
    final approxParts = type == BlockType.standard
        ? 1
        : (e.sizeWeight / kBlockBase).round().clamp(1, 64);

    return BlockModel(
      id: e.id,
      taskId: e.taskId,
      completedAt: DateTime.fromMillisecondsSinceEpoch(e.completedAt),
      type: type,
      sizeWeight: e.sizeWeight,
      partCount: approxParts,
      skinId: e.skinId,
      poseX: e.poseX,
      poseY: e.poseY,
      poseAngle: e.poseAngle,
      isSettled: e.isSettled,
    );
  }
}
