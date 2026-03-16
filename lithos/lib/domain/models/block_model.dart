import '../../data/database.dart';

enum BlockType { standard, composite }

class BlockModel {
  final String id;
  final String taskId;
  final DateTime completedAt;
  final BlockType type;
  final double sizeWeight;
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
      skinId: skinId ?? this.skinId,
      poseX: poseX ?? this.poseX,
      poseY: poseY ?? this.poseY,
      poseAngle: poseAngle ?? this.poseAngle,
      isSettled: isSettled ?? this.isSettled,
    );
  }

  static BlockModel fromEntry(BlockEntry e) => BlockModel(
    id: e.id,
    taskId: e.taskId,
    completedAt: DateTime.fromMillisecondsSinceEpoch(e.completedAt),
    type: e.type == 'composite' ? BlockType.composite : BlockType.standard,
    sizeWeight: e.sizeWeight,
    skinId: e.skinId,
    poseX: e.poseX,
    poseY: e.poseY,
    poseAngle: e.poseAngle,
    isSettled: e.isSettled,
  );
}
