import '../../data/database.dart';
import '../../core/constants.dart';

enum TaskState { frontBurner, normal, backBurner, shelved }

extension TaskStateExt on TaskState {
  String get key => switch (this) {
    TaskState.frontBurner => 'frontBurner',
    TaskState.normal => 'normal',
    TaskState.backBurner => 'backBurner',
    TaskState.shelved => 'shelved',
  };

  String get label => switch (this) {
    TaskState.frontBurner => 'Front Burner',
    TaskState.normal => 'Normal',
    TaskState.backBurner => 'Back Burner',
    TaskState.shelved => 'Shelved',
  };

  double get drawWeight => kBurnerWeights[key] ?? 1.0;

  static TaskState fromKey(String key) => switch (key) {
    'frontBurner' => TaskState.frontBurner,
    'backBurner' => TaskState.backBurner,
    'shelved' => TaskState.shelved,
    _ => TaskState.normal,
  };
}

class TaskModel {
  final String id;
  final String title;
  final String? parentId;
  final TaskState state;
  final bool isProject;
  final String? prerequisiteId;
  final int deferralCount;
  final DateTime createdAt;
  final DateTime? completedAt;
  final DateTime? shelvedUntil;

  const TaskModel({
    required this.id,
    required this.title,
    this.parentId,
    required this.state,
    required this.isProject,
    this.prerequisiteId,
    required this.deferralCount,
    required this.createdAt,
    this.completedAt,
    this.shelvedUntil,
  });

  bool get isCompleted => completedAt != null;

  bool get isShelvedActive {
    if (state != TaskState.shelved) return false;
    if (shelvedUntil == null) return true;
    return DateTime.now().isBefore(shelvedUntil!);
  }

  double get blockSizeWeight => kBlockBase + (deferralCount * kDeferralScale);

  TaskModel copyWith({
    String? title,
    String? parentId,
    TaskState? state,
    bool? isProject,
    String? prerequisiteId,
    int? deferralCount,
    DateTime? completedAt,
    DateTime? shelvedUntil,
    bool clearPrerequisite = false,
    bool clearParent = false,
    bool clearShelvedUntil = false,
    bool clearCompleted = false,
  }) {
    return TaskModel(
      id: id,
      title: title ?? this.title,
      parentId: clearParent ? null : (parentId ?? this.parentId),
      state: state ?? this.state,
      isProject: isProject ?? this.isProject,
      prerequisiteId:
          clearPrerequisite
              ? null
              : (prerequisiteId ?? this.prerequisiteId),
      deferralCount: deferralCount ?? this.deferralCount,
      createdAt: createdAt,
      completedAt:
          clearCompleted ? null : (completedAt ?? this.completedAt),
      shelvedUntil:
          clearShelvedUntil ? null : (shelvedUntil ?? this.shelvedUntil),
    );
  }

  static TaskModel fromEntry(TaskEntry e) => TaskModel(
    id: e.id,
    title: e.title,
    parentId: e.parentId,
    state: TaskStateExt.fromKey(e.state),
    isProject: e.isProject,
    prerequisiteId: e.prerequisiteId,
    deferralCount: e.deferralCount,
    createdAt: DateTime.fromMillisecondsSinceEpoch(e.createdAt),
    completedAt:
        e.completedAt != null
            ? DateTime.fromMillisecondsSinceEpoch(e.completedAt!)
            : null,
    shelvedUntil:
        e.shelvedUntil != null
            ? DateTime.fromMillisecondsSinceEpoch(e.shelvedUntil!)
            : null,
  );
}
