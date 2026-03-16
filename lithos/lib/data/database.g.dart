// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $TasksTable extends Tasks with TableInfo<$TasksTable, TaskEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('normal'),
  );
  static const VerificationMeta _isProjectMeta = const VerificationMeta(
    'isProject',
  );
  @override
  late final GeneratedColumn<bool> isProject = GeneratedColumn<bool>(
    'is_project',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_project" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _prerequisiteIdMeta = const VerificationMeta(
    'prerequisiteId',
  );
  @override
  late final GeneratedColumn<String> prerequisiteId = GeneratedColumn<String>(
    'prerequisite_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deferralCountMeta = const VerificationMeta(
    'deferralCount',
  );
  @override
  late final GeneratedColumn<int> deferralCount = GeneratedColumn<int>(
    'deferral_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<int> completedAt = GeneratedColumn<int>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _shelvedUntilMeta = const VerificationMeta(
    'shelvedUntil',
  );
  @override
  late final GeneratedColumn<int> shelvedUntil = GeneratedColumn<int>(
    'shelved_until',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    parentId,
    state,
    isProject,
    prerequisiteId,
    deferralCount,
    createdAt,
    completedAt,
    shelvedUntil,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<TaskEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    }
    if (data.containsKey('is_project')) {
      context.handle(
        _isProjectMeta,
        isProject.isAcceptableOrUnknown(data['is_project']!, _isProjectMeta),
      );
    }
    if (data.containsKey('prerequisite_id')) {
      context.handle(
        _prerequisiteIdMeta,
        prerequisiteId.isAcceptableOrUnknown(
          data['prerequisite_id']!,
          _prerequisiteIdMeta,
        ),
      );
    }
    if (data.containsKey('deferral_count')) {
      context.handle(
        _deferralCountMeta,
        deferralCount.isAcceptableOrUnknown(
          data['deferral_count']!,
          _deferralCountMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('shelved_until')) {
      context.handle(
        _shelvedUntilMeta,
        shelvedUntil.isAcceptableOrUnknown(
          data['shelved_until']!,
          _shelvedUntilMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TaskEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaskEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      isProject: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_project'],
      )!,
      prerequisiteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prerequisite_id'],
      ),
      deferralCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deferral_count'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_at'],
      ),
      shelvedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}shelved_until'],
      ),
    );
  }

  @override
  $TasksTable createAlias(String alias) {
    return $TasksTable(attachedDatabase, alias);
  }
}

class TaskEntry extends DataClass implements Insertable<TaskEntry> {
  final String id;
  final String title;
  final String? parentId;
  final String state;
  final bool isProject;
  final String? prerequisiteId;
  final int deferralCount;
  final int createdAt;
  final int? completedAt;
  final int? shelvedUntil;
  const TaskEntry({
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    map['state'] = Variable<String>(state);
    map['is_project'] = Variable<bool>(isProject);
    if (!nullToAbsent || prerequisiteId != null) {
      map['prerequisite_id'] = Variable<String>(prerequisiteId);
    }
    map['deferral_count'] = Variable<int>(deferralCount);
    map['created_at'] = Variable<int>(createdAt);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<int>(completedAt);
    }
    if (!nullToAbsent || shelvedUntil != null) {
      map['shelved_until'] = Variable<int>(shelvedUntil);
    }
    return map;
  }

  TasksCompanion toCompanion(bool nullToAbsent) {
    return TasksCompanion(
      id: Value(id),
      title: Value(title),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      state: Value(state),
      isProject: Value(isProject),
      prerequisiteId: prerequisiteId == null && nullToAbsent
          ? const Value.absent()
          : Value(prerequisiteId),
      deferralCount: Value(deferralCount),
      createdAt: Value(createdAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      shelvedUntil: shelvedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(shelvedUntil),
    );
  }

  factory TaskEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaskEntry(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      state: serializer.fromJson<String>(json['state']),
      isProject: serializer.fromJson<bool>(json['isProject']),
      prerequisiteId: serializer.fromJson<String?>(json['prerequisiteId']),
      deferralCount: serializer.fromJson<int>(json['deferralCount']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      completedAt: serializer.fromJson<int?>(json['completedAt']),
      shelvedUntil: serializer.fromJson<int?>(json['shelvedUntil']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'parentId': serializer.toJson<String?>(parentId),
      'state': serializer.toJson<String>(state),
      'isProject': serializer.toJson<bool>(isProject),
      'prerequisiteId': serializer.toJson<String?>(prerequisiteId),
      'deferralCount': serializer.toJson<int>(deferralCount),
      'createdAt': serializer.toJson<int>(createdAt),
      'completedAt': serializer.toJson<int?>(completedAt),
      'shelvedUntil': serializer.toJson<int?>(shelvedUntil),
    };
  }

  TaskEntry copyWith({
    String? id,
    String? title,
    Value<String?> parentId = const Value.absent(),
    String? state,
    bool? isProject,
    Value<String?> prerequisiteId = const Value.absent(),
    int? deferralCount,
    int? createdAt,
    Value<int?> completedAt = const Value.absent(),
    Value<int?> shelvedUntil = const Value.absent(),
  }) => TaskEntry(
    id: id ?? this.id,
    title: title ?? this.title,
    parentId: parentId.present ? parentId.value : this.parentId,
    state: state ?? this.state,
    isProject: isProject ?? this.isProject,
    prerequisiteId: prerequisiteId.present
        ? prerequisiteId.value
        : this.prerequisiteId,
    deferralCount: deferralCount ?? this.deferralCount,
    createdAt: createdAt ?? this.createdAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    shelvedUntil: shelvedUntil.present ? shelvedUntil.value : this.shelvedUntil,
  );
  TaskEntry copyWithCompanion(TasksCompanion data) {
    return TaskEntry(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      state: data.state.present ? data.state.value : this.state,
      isProject: data.isProject.present ? data.isProject.value : this.isProject,
      prerequisiteId: data.prerequisiteId.present
          ? data.prerequisiteId.value
          : this.prerequisiteId,
      deferralCount: data.deferralCount.present
          ? data.deferralCount.value
          : this.deferralCount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      shelvedUntil: data.shelvedUntil.present
          ? data.shelvedUntil.value
          : this.shelvedUntil,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaskEntry(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('parentId: $parentId, ')
          ..write('state: $state, ')
          ..write('isProject: $isProject, ')
          ..write('prerequisiteId: $prerequisiteId, ')
          ..write('deferralCount: $deferralCount, ')
          ..write('createdAt: $createdAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('shelvedUntil: $shelvedUntil')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    parentId,
    state,
    isProject,
    prerequisiteId,
    deferralCount,
    createdAt,
    completedAt,
    shelvedUntil,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskEntry &&
          other.id == this.id &&
          other.title == this.title &&
          other.parentId == this.parentId &&
          other.state == this.state &&
          other.isProject == this.isProject &&
          other.prerequisiteId == this.prerequisiteId &&
          other.deferralCount == this.deferralCount &&
          other.createdAt == this.createdAt &&
          other.completedAt == this.completedAt &&
          other.shelvedUntil == this.shelvedUntil);
}

class TasksCompanion extends UpdateCompanion<TaskEntry> {
  final Value<String> id;
  final Value<String> title;
  final Value<String?> parentId;
  final Value<String> state;
  final Value<bool> isProject;
  final Value<String?> prerequisiteId;
  final Value<int> deferralCount;
  final Value<int> createdAt;
  final Value<int?> completedAt;
  final Value<int?> shelvedUntil;
  final Value<int> rowid;
  const TasksCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.parentId = const Value.absent(),
    this.state = const Value.absent(),
    this.isProject = const Value.absent(),
    this.prerequisiteId = const Value.absent(),
    this.deferralCount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.shelvedUntil = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TasksCompanion.insert({
    required String id,
    required String title,
    this.parentId = const Value.absent(),
    this.state = const Value.absent(),
    this.isProject = const Value.absent(),
    this.prerequisiteId = const Value.absent(),
    this.deferralCount = const Value.absent(),
    required int createdAt,
    this.completedAt = const Value.absent(),
    this.shelvedUntil = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       createdAt = Value(createdAt);
  static Insertable<TaskEntry> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? parentId,
    Expression<String>? state,
    Expression<bool>? isProject,
    Expression<String>? prerequisiteId,
    Expression<int>? deferralCount,
    Expression<int>? createdAt,
    Expression<int>? completedAt,
    Expression<int>? shelvedUntil,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (parentId != null) 'parent_id': parentId,
      if (state != null) 'state': state,
      if (isProject != null) 'is_project': isProject,
      if (prerequisiteId != null) 'prerequisite_id': prerequisiteId,
      if (deferralCount != null) 'deferral_count': deferralCount,
      if (createdAt != null) 'created_at': createdAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (shelvedUntil != null) 'shelved_until': shelvedUntil,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TasksCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String?>? parentId,
    Value<String>? state,
    Value<bool>? isProject,
    Value<String?>? prerequisiteId,
    Value<int>? deferralCount,
    Value<int>? createdAt,
    Value<int?>? completedAt,
    Value<int?>? shelvedUntil,
    Value<int>? rowid,
  }) {
    return TasksCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      parentId: parentId ?? this.parentId,
      state: state ?? this.state,
      isProject: isProject ?? this.isProject,
      prerequisiteId: prerequisiteId ?? this.prerequisiteId,
      deferralCount: deferralCount ?? this.deferralCount,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      shelvedUntil: shelvedUntil ?? this.shelvedUntil,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (isProject.present) {
      map['is_project'] = Variable<bool>(isProject.value);
    }
    if (prerequisiteId.present) {
      map['prerequisite_id'] = Variable<String>(prerequisiteId.value);
    }
    if (deferralCount.present) {
      map['deferral_count'] = Variable<int>(deferralCount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<int>(completedAt.value);
    }
    if (shelvedUntil.present) {
      map['shelved_until'] = Variable<int>(shelvedUntil.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TasksCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('parentId: $parentId, ')
          ..write('state: $state, ')
          ..write('isProject: $isProject, ')
          ..write('prerequisiteId: $prerequisiteId, ')
          ..write('deferralCount: $deferralCount, ')
          ..write('createdAt: $createdAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('shelvedUntil: $shelvedUntil, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BlocksTable extends Blocks with TableInfo<$BlocksTable, BlockEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BlocksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<String> taskId = GeneratedColumn<String>(
    'task_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<int> completedAt = GeneratedColumn<int>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('standard'),
  );
  static const VerificationMeta _sizeWeightMeta = const VerificationMeta(
    'sizeWeight',
  );
  @override
  late final GeneratedColumn<double> sizeWeight = GeneratedColumn<double>(
    'size_weight',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _skinIdMeta = const VerificationMeta('skinId');
  @override
  late final GeneratedColumn<String> skinId = GeneratedColumn<String>(
    'skin_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _poseXMeta = const VerificationMeta('poseX');
  @override
  late final GeneratedColumn<double> poseX = GeneratedColumn<double>(
    'pose_x',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _poseYMeta = const VerificationMeta('poseY');
  @override
  late final GeneratedColumn<double> poseY = GeneratedColumn<double>(
    'pose_y',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _poseAngleMeta = const VerificationMeta(
    'poseAngle',
  );
  @override
  late final GeneratedColumn<double> poseAngle = GeneratedColumn<double>(
    'pose_angle',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _isSettledMeta = const VerificationMeta(
    'isSettled',
  );
  @override
  late final GeneratedColumn<bool> isSettled = GeneratedColumn<bool>(
    'is_settled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_settled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    taskId,
    completedAt,
    type,
    sizeWeight,
    skinId,
    poseX,
    poseY,
    poseAngle,
    isSettled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'blocks';
  @override
  VerificationContext validateIntegrity(
    Insertable<BlockEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    } else if (isInserting) {
      context.missing(_taskIdMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    if (data.containsKey('size_weight')) {
      context.handle(
        _sizeWeightMeta,
        sizeWeight.isAcceptableOrUnknown(data['size_weight']!, _sizeWeightMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeWeightMeta);
    }
    if (data.containsKey('skin_id')) {
      context.handle(
        _skinIdMeta,
        skinId.isAcceptableOrUnknown(data['skin_id']!, _skinIdMeta),
      );
    }
    if (data.containsKey('pose_x')) {
      context.handle(
        _poseXMeta,
        poseX.isAcceptableOrUnknown(data['pose_x']!, _poseXMeta),
      );
    }
    if (data.containsKey('pose_y')) {
      context.handle(
        _poseYMeta,
        poseY.isAcceptableOrUnknown(data['pose_y']!, _poseYMeta),
      );
    }
    if (data.containsKey('pose_angle')) {
      context.handle(
        _poseAngleMeta,
        poseAngle.isAcceptableOrUnknown(data['pose_angle']!, _poseAngleMeta),
      );
    }
    if (data.containsKey('is_settled')) {
      context.handle(
        _isSettledMeta,
        isSettled.isAcceptableOrUnknown(data['is_settled']!, _isSettledMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BlockEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BlockEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_id'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_at'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      sizeWeight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}size_weight'],
      )!,
      skinId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skin_id'],
      ),
      poseX: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}pose_x'],
      )!,
      poseY: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}pose_y'],
      )!,
      poseAngle: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}pose_angle'],
      )!,
      isSettled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_settled'],
      )!,
    );
  }

  @override
  $BlocksTable createAlias(String alias) {
    return $BlocksTable(attachedDatabase, alias);
  }
}

class BlockEntry extends DataClass implements Insertable<BlockEntry> {
  final String id;
  final String taskId;
  final int completedAt;
  final String type;
  final double sizeWeight;
  final String? skinId;
  final double poseX;
  final double poseY;
  final double poseAngle;
  final bool isSettled;
  const BlockEntry({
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['task_id'] = Variable<String>(taskId);
    map['completed_at'] = Variable<int>(completedAt);
    map['type'] = Variable<String>(type);
    map['size_weight'] = Variable<double>(sizeWeight);
    if (!nullToAbsent || skinId != null) {
      map['skin_id'] = Variable<String>(skinId);
    }
    map['pose_x'] = Variable<double>(poseX);
    map['pose_y'] = Variable<double>(poseY);
    map['pose_angle'] = Variable<double>(poseAngle);
    map['is_settled'] = Variable<bool>(isSettled);
    return map;
  }

  BlocksCompanion toCompanion(bool nullToAbsent) {
    return BlocksCompanion(
      id: Value(id),
      taskId: Value(taskId),
      completedAt: Value(completedAt),
      type: Value(type),
      sizeWeight: Value(sizeWeight),
      skinId: skinId == null && nullToAbsent
          ? const Value.absent()
          : Value(skinId),
      poseX: Value(poseX),
      poseY: Value(poseY),
      poseAngle: Value(poseAngle),
      isSettled: Value(isSettled),
    );
  }

  factory BlockEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BlockEntry(
      id: serializer.fromJson<String>(json['id']),
      taskId: serializer.fromJson<String>(json['taskId']),
      completedAt: serializer.fromJson<int>(json['completedAt']),
      type: serializer.fromJson<String>(json['type']),
      sizeWeight: serializer.fromJson<double>(json['sizeWeight']),
      skinId: serializer.fromJson<String?>(json['skinId']),
      poseX: serializer.fromJson<double>(json['poseX']),
      poseY: serializer.fromJson<double>(json['poseY']),
      poseAngle: serializer.fromJson<double>(json['poseAngle']),
      isSettled: serializer.fromJson<bool>(json['isSettled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'taskId': serializer.toJson<String>(taskId),
      'completedAt': serializer.toJson<int>(completedAt),
      'type': serializer.toJson<String>(type),
      'sizeWeight': serializer.toJson<double>(sizeWeight),
      'skinId': serializer.toJson<String?>(skinId),
      'poseX': serializer.toJson<double>(poseX),
      'poseY': serializer.toJson<double>(poseY),
      'poseAngle': serializer.toJson<double>(poseAngle),
      'isSettled': serializer.toJson<bool>(isSettled),
    };
  }

  BlockEntry copyWith({
    String? id,
    String? taskId,
    int? completedAt,
    String? type,
    double? sizeWeight,
    Value<String?> skinId = const Value.absent(),
    double? poseX,
    double? poseY,
    double? poseAngle,
    bool? isSettled,
  }) => BlockEntry(
    id: id ?? this.id,
    taskId: taskId ?? this.taskId,
    completedAt: completedAt ?? this.completedAt,
    type: type ?? this.type,
    sizeWeight: sizeWeight ?? this.sizeWeight,
    skinId: skinId.present ? skinId.value : this.skinId,
    poseX: poseX ?? this.poseX,
    poseY: poseY ?? this.poseY,
    poseAngle: poseAngle ?? this.poseAngle,
    isSettled: isSettled ?? this.isSettled,
  );
  BlockEntry copyWithCompanion(BlocksCompanion data) {
    return BlockEntry(
      id: data.id.present ? data.id.value : this.id,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      type: data.type.present ? data.type.value : this.type,
      sizeWeight: data.sizeWeight.present
          ? data.sizeWeight.value
          : this.sizeWeight,
      skinId: data.skinId.present ? data.skinId.value : this.skinId,
      poseX: data.poseX.present ? data.poseX.value : this.poseX,
      poseY: data.poseY.present ? data.poseY.value : this.poseY,
      poseAngle: data.poseAngle.present ? data.poseAngle.value : this.poseAngle,
      isSettled: data.isSettled.present ? data.isSettled.value : this.isSettled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BlockEntry(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('completedAt: $completedAt, ')
          ..write('type: $type, ')
          ..write('sizeWeight: $sizeWeight, ')
          ..write('skinId: $skinId, ')
          ..write('poseX: $poseX, ')
          ..write('poseY: $poseY, ')
          ..write('poseAngle: $poseAngle, ')
          ..write('isSettled: $isSettled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    taskId,
    completedAt,
    type,
    sizeWeight,
    skinId,
    poseX,
    poseY,
    poseAngle,
    isSettled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BlockEntry &&
          other.id == this.id &&
          other.taskId == this.taskId &&
          other.completedAt == this.completedAt &&
          other.type == this.type &&
          other.sizeWeight == this.sizeWeight &&
          other.skinId == this.skinId &&
          other.poseX == this.poseX &&
          other.poseY == this.poseY &&
          other.poseAngle == this.poseAngle &&
          other.isSettled == this.isSettled);
}

class BlocksCompanion extends UpdateCompanion<BlockEntry> {
  final Value<String> id;
  final Value<String> taskId;
  final Value<int> completedAt;
  final Value<String> type;
  final Value<double> sizeWeight;
  final Value<String?> skinId;
  final Value<double> poseX;
  final Value<double> poseY;
  final Value<double> poseAngle;
  final Value<bool> isSettled;
  final Value<int> rowid;
  const BlocksCompanion({
    this.id = const Value.absent(),
    this.taskId = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.type = const Value.absent(),
    this.sizeWeight = const Value.absent(),
    this.skinId = const Value.absent(),
    this.poseX = const Value.absent(),
    this.poseY = const Value.absent(),
    this.poseAngle = const Value.absent(),
    this.isSettled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BlocksCompanion.insert({
    required String id,
    required String taskId,
    required int completedAt,
    this.type = const Value.absent(),
    required double sizeWeight,
    this.skinId = const Value.absent(),
    this.poseX = const Value.absent(),
    this.poseY = const Value.absent(),
    this.poseAngle = const Value.absent(),
    this.isSettled = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       taskId = Value(taskId),
       completedAt = Value(completedAt),
       sizeWeight = Value(sizeWeight);
  static Insertable<BlockEntry> custom({
    Expression<String>? id,
    Expression<String>? taskId,
    Expression<int>? completedAt,
    Expression<String>? type,
    Expression<double>? sizeWeight,
    Expression<String>? skinId,
    Expression<double>? poseX,
    Expression<double>? poseY,
    Expression<double>? poseAngle,
    Expression<bool>? isSettled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (taskId != null) 'task_id': taskId,
      if (completedAt != null) 'completed_at': completedAt,
      if (type != null) 'type': type,
      if (sizeWeight != null) 'size_weight': sizeWeight,
      if (skinId != null) 'skin_id': skinId,
      if (poseX != null) 'pose_x': poseX,
      if (poseY != null) 'pose_y': poseY,
      if (poseAngle != null) 'pose_angle': poseAngle,
      if (isSettled != null) 'is_settled': isSettled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BlocksCompanion copyWith({
    Value<String>? id,
    Value<String>? taskId,
    Value<int>? completedAt,
    Value<String>? type,
    Value<double>? sizeWeight,
    Value<String?>? skinId,
    Value<double>? poseX,
    Value<double>? poseY,
    Value<double>? poseAngle,
    Value<bool>? isSettled,
    Value<int>? rowid,
  }) {
    return BlocksCompanion(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      completedAt: completedAt ?? this.completedAt,
      type: type ?? this.type,
      sizeWeight: sizeWeight ?? this.sizeWeight,
      skinId: skinId ?? this.skinId,
      poseX: poseX ?? this.poseX,
      poseY: poseY ?? this.poseY,
      poseAngle: poseAngle ?? this.poseAngle,
      isSettled: isSettled ?? this.isSettled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<String>(taskId.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<int>(completedAt.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (sizeWeight.present) {
      map['size_weight'] = Variable<double>(sizeWeight.value);
    }
    if (skinId.present) {
      map['skin_id'] = Variable<String>(skinId.value);
    }
    if (poseX.present) {
      map['pose_x'] = Variable<double>(poseX.value);
    }
    if (poseY.present) {
      map['pose_y'] = Variable<double>(poseY.value);
    }
    if (poseAngle.present) {
      map['pose_angle'] = Variable<double>(poseAngle.value);
    }
    if (isSettled.present) {
      map['is_settled'] = Variable<bool>(isSettled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BlocksCompanion(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('completedAt: $completedAt, ')
          ..write('type: $type, ')
          ..write('sizeWeight: $sizeWeight, ')
          ..write('skinId: $skinId, ')
          ..write('poseX: $poseX, ')
          ..write('poseY: $poseY, ')
          ..write('poseAngle: $poseAngle, ')
          ..write('isSettled: $isSettled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EconomyTable extends Economy
    with TableInfo<$EconomyTable, EconomyEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EconomyTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _coinBalanceMeta = const VerificationMeta(
    'coinBalance',
  );
  @override
  late final GeneratedColumn<int> coinBalance = GeneratedColumn<int>(
    'coin_balance',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _selectedThemeMeta = const VerificationMeta(
    'selectedTheme',
  );
  @override
  late final GeneratedColumn<String> selectedTheme = GeneratedColumn<String>(
    'selected_theme',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('lithos'),
  );
  static const VerificationMeta _projectSequenceModeMeta =
      const VerificationMeta('projectSequenceMode');
  @override
  late final GeneratedColumn<String> projectSequenceMode =
      GeneratedColumn<String>(
        'project_sequence_mode',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('random'),
      );
  static const VerificationMeta _lastCompletedProjectIdMeta =
      const VerificationMeta('lastCompletedProjectId');
  @override
  late final GeneratedColumn<String> lastCompletedProjectId =
      GeneratedColumn<String>(
        'last_completed_project_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    coinBalance,
    selectedTheme,
    projectSequenceMode,
    lastCompletedProjectId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'economy';
  @override
  VerificationContext validateIntegrity(
    Insertable<EconomyEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('coin_balance')) {
      context.handle(
        _coinBalanceMeta,
        coinBalance.isAcceptableOrUnknown(
          data['coin_balance']!,
          _coinBalanceMeta,
        ),
      );
    }
    if (data.containsKey('selected_theme')) {
      context.handle(
        _selectedThemeMeta,
        selectedTheme.isAcceptableOrUnknown(
          data['selected_theme']!,
          _selectedThemeMeta,
        ),
      );
    }
    if (data.containsKey('project_sequence_mode')) {
      context.handle(
        _projectSequenceModeMeta,
        projectSequenceMode.isAcceptableOrUnknown(
          data['project_sequence_mode']!,
          _projectSequenceModeMeta,
        ),
      );
    }
    if (data.containsKey('last_completed_project_id')) {
      context.handle(
        _lastCompletedProjectIdMeta,
        lastCompletedProjectId.isAcceptableOrUnknown(
          data['last_completed_project_id']!,
          _lastCompletedProjectIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EconomyEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EconomyEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      coinBalance: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}coin_balance'],
      )!,
      selectedTheme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}selected_theme'],
      )!,
      projectSequenceMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_sequence_mode'],
      )!,
      lastCompletedProjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_completed_project_id'],
      ),
    );
  }

  @override
  $EconomyTable createAlias(String alias) {
    return $EconomyTable(attachedDatabase, alias);
  }
}

class EconomyEntry extends DataClass implements Insertable<EconomyEntry> {
  final int id;
  final int coinBalance;
  final String selectedTheme;
  final String projectSequenceMode;
  final String? lastCompletedProjectId;
  const EconomyEntry({
    required this.id,
    required this.coinBalance,
    required this.selectedTheme,
    required this.projectSequenceMode,
    this.lastCompletedProjectId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['coin_balance'] = Variable<int>(coinBalance);
    map['selected_theme'] = Variable<String>(selectedTheme);
    map['project_sequence_mode'] = Variable<String>(projectSequenceMode);
    if (!nullToAbsent || lastCompletedProjectId != null) {
      map['last_completed_project_id'] = Variable<String>(
        lastCompletedProjectId,
      );
    }
    return map;
  }

  EconomyCompanion toCompanion(bool nullToAbsent) {
    return EconomyCompanion(
      id: Value(id),
      coinBalance: Value(coinBalance),
      selectedTheme: Value(selectedTheme),
      projectSequenceMode: Value(projectSequenceMode),
      lastCompletedProjectId: lastCompletedProjectId == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCompletedProjectId),
    );
  }

  factory EconomyEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EconomyEntry(
      id: serializer.fromJson<int>(json['id']),
      coinBalance: serializer.fromJson<int>(json['coinBalance']),
      selectedTheme: serializer.fromJson<String>(json['selectedTheme']),
      projectSequenceMode: serializer.fromJson<String>(
        json['projectSequenceMode'],
      ),
      lastCompletedProjectId: serializer.fromJson<String?>(
        json['lastCompletedProjectId'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'coinBalance': serializer.toJson<int>(coinBalance),
      'selectedTheme': serializer.toJson<String>(selectedTheme),
      'projectSequenceMode': serializer.toJson<String>(projectSequenceMode),
      'lastCompletedProjectId': serializer.toJson<String?>(
        lastCompletedProjectId,
      ),
    };
  }

  EconomyEntry copyWith({
    int? id,
    int? coinBalance,
    String? selectedTheme,
    String? projectSequenceMode,
    Value<String?> lastCompletedProjectId = const Value.absent(),
  }) => EconomyEntry(
    id: id ?? this.id,
    coinBalance: coinBalance ?? this.coinBalance,
    selectedTheme: selectedTheme ?? this.selectedTheme,
    projectSequenceMode: projectSequenceMode ?? this.projectSequenceMode,
    lastCompletedProjectId: lastCompletedProjectId.present
        ? lastCompletedProjectId.value
        : this.lastCompletedProjectId,
  );
  EconomyEntry copyWithCompanion(EconomyCompanion data) {
    return EconomyEntry(
      id: data.id.present ? data.id.value : this.id,
      coinBalance: data.coinBalance.present
          ? data.coinBalance.value
          : this.coinBalance,
      selectedTheme: data.selectedTheme.present
          ? data.selectedTheme.value
          : this.selectedTheme,
      projectSequenceMode: data.projectSequenceMode.present
          ? data.projectSequenceMode.value
          : this.projectSequenceMode,
      lastCompletedProjectId: data.lastCompletedProjectId.present
          ? data.lastCompletedProjectId.value
          : this.lastCompletedProjectId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EconomyEntry(')
          ..write('id: $id, ')
          ..write('coinBalance: $coinBalance, ')
          ..write('selectedTheme: $selectedTheme, ')
          ..write('projectSequenceMode: $projectSequenceMode, ')
          ..write('lastCompletedProjectId: $lastCompletedProjectId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    coinBalance,
    selectedTheme,
    projectSequenceMode,
    lastCompletedProjectId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EconomyEntry &&
          other.id == this.id &&
          other.coinBalance == this.coinBalance &&
          other.selectedTheme == this.selectedTheme &&
          other.projectSequenceMode == this.projectSequenceMode &&
          other.lastCompletedProjectId == this.lastCompletedProjectId);
}

class EconomyCompanion extends UpdateCompanion<EconomyEntry> {
  final Value<int> id;
  final Value<int> coinBalance;
  final Value<String> selectedTheme;
  final Value<String> projectSequenceMode;
  final Value<String?> lastCompletedProjectId;
  const EconomyCompanion({
    this.id = const Value.absent(),
    this.coinBalance = const Value.absent(),
    this.selectedTheme = const Value.absent(),
    this.projectSequenceMode = const Value.absent(),
    this.lastCompletedProjectId = const Value.absent(),
  });
  EconomyCompanion.insert({
    this.id = const Value.absent(),
    this.coinBalance = const Value.absent(),
    this.selectedTheme = const Value.absent(),
    this.projectSequenceMode = const Value.absent(),
    this.lastCompletedProjectId = const Value.absent(),
  });
  static Insertable<EconomyEntry> custom({
    Expression<int>? id,
    Expression<int>? coinBalance,
    Expression<String>? selectedTheme,
    Expression<String>? projectSequenceMode,
    Expression<String>? lastCompletedProjectId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (coinBalance != null) 'coin_balance': coinBalance,
      if (selectedTheme != null) 'selected_theme': selectedTheme,
      if (projectSequenceMode != null)
        'project_sequence_mode': projectSequenceMode,
      if (lastCompletedProjectId != null)
        'last_completed_project_id': lastCompletedProjectId,
    });
  }

  EconomyCompanion copyWith({
    Value<int>? id,
    Value<int>? coinBalance,
    Value<String>? selectedTheme,
    Value<String>? projectSequenceMode,
    Value<String?>? lastCompletedProjectId,
  }) {
    return EconomyCompanion(
      id: id ?? this.id,
      coinBalance: coinBalance ?? this.coinBalance,
      selectedTheme: selectedTheme ?? this.selectedTheme,
      projectSequenceMode: projectSequenceMode ?? this.projectSequenceMode,
      lastCompletedProjectId:
          lastCompletedProjectId ?? this.lastCompletedProjectId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (coinBalance.present) {
      map['coin_balance'] = Variable<int>(coinBalance.value);
    }
    if (selectedTheme.present) {
      map['selected_theme'] = Variable<String>(selectedTheme.value);
    }
    if (projectSequenceMode.present) {
      map['project_sequence_mode'] = Variable<String>(
        projectSequenceMode.value,
      );
    }
    if (lastCompletedProjectId.present) {
      map['last_completed_project_id'] = Variable<String>(
        lastCompletedProjectId.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EconomyCompanion(')
          ..write('id: $id, ')
          ..write('coinBalance: $coinBalance, ')
          ..write('selectedTheme: $selectedTheme, ')
          ..write('projectSequenceMode: $projectSequenceMode, ')
          ..write('lastCompletedProjectId: $lastCompletedProjectId')
          ..write(')'))
        .toString();
  }
}

class $OwnedItemsTable extends OwnedItems
    with TableInfo<$OwnedItemsTable, OwnedItemEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OwnedItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchasedAtMeta = const VerificationMeta(
    'purchasedAt',
  );
  @override
  late final GeneratedColumn<int> purchasedAt = GeneratedColumn<int>(
    'purchased_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, itemId, purchasedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'owned_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<OwnedItemEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('purchased_at')) {
      context.handle(
        _purchasedAtMeta,
        purchasedAt.isAcceptableOrUnknown(
          data['purchased_at']!,
          _purchasedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchasedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OwnedItemEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OwnedItemEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      purchasedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}purchased_at'],
      )!,
    );
  }

  @override
  $OwnedItemsTable createAlias(String alias) {
    return $OwnedItemsTable(attachedDatabase, alias);
  }
}

class OwnedItemEntry extends DataClass implements Insertable<OwnedItemEntry> {
  final String id;
  final String itemId;
  final int purchasedAt;
  const OwnedItemEntry({
    required this.id,
    required this.itemId,
    required this.purchasedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['item_id'] = Variable<String>(itemId);
    map['purchased_at'] = Variable<int>(purchasedAt);
    return map;
  }

  OwnedItemsCompanion toCompanion(bool nullToAbsent) {
    return OwnedItemsCompanion(
      id: Value(id),
      itemId: Value(itemId),
      purchasedAt: Value(purchasedAt),
    );
  }

  factory OwnedItemEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OwnedItemEntry(
      id: serializer.fromJson<String>(json['id']),
      itemId: serializer.fromJson<String>(json['itemId']),
      purchasedAt: serializer.fromJson<int>(json['purchasedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'itemId': serializer.toJson<String>(itemId),
      'purchasedAt': serializer.toJson<int>(purchasedAt),
    };
  }

  OwnedItemEntry copyWith({String? id, String? itemId, int? purchasedAt}) =>
      OwnedItemEntry(
        id: id ?? this.id,
        itemId: itemId ?? this.itemId,
        purchasedAt: purchasedAt ?? this.purchasedAt,
      );
  OwnedItemEntry copyWithCompanion(OwnedItemsCompanion data) {
    return OwnedItemEntry(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      purchasedAt: data.purchasedAt.present
          ? data.purchasedAt.value
          : this.purchasedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OwnedItemEntry(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('purchasedAt: $purchasedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, itemId, purchasedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OwnedItemEntry &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.purchasedAt == this.purchasedAt);
}

class OwnedItemsCompanion extends UpdateCompanion<OwnedItemEntry> {
  final Value<String> id;
  final Value<String> itemId;
  final Value<int> purchasedAt;
  final Value<int> rowid;
  const OwnedItemsCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.purchasedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OwnedItemsCompanion.insert({
    required String id,
    required String itemId,
    required int purchasedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       itemId = Value(itemId),
       purchasedAt = Value(purchasedAt);
  static Insertable<OwnedItemEntry> custom({
    Expression<String>? id,
    Expression<String>? itemId,
    Expression<int>? purchasedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (purchasedAt != null) 'purchased_at': purchasedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OwnedItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? itemId,
    Value<int>? purchasedAt,
    Value<int>? rowid,
  }) {
    return OwnedItemsCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      purchasedAt: purchasedAt ?? this.purchasedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (purchasedAt.present) {
      map['purchased_at'] = Variable<int>(purchasedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OwnedItemsCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('purchasedAt: $purchasedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TasksTable tasks = $TasksTable(this);
  late final $BlocksTable blocks = $BlocksTable(this);
  late final $EconomyTable economy = $EconomyTable(this);
  late final $OwnedItemsTable ownedItems = $OwnedItemsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    tasks,
    blocks,
    economy,
    ownedItems,
  ];
}

typedef $$TasksTableCreateCompanionBuilder =
    TasksCompanion Function({
      required String id,
      required String title,
      Value<String?> parentId,
      Value<String> state,
      Value<bool> isProject,
      Value<String?> prerequisiteId,
      Value<int> deferralCount,
      required int createdAt,
      Value<int?> completedAt,
      Value<int?> shelvedUntil,
      Value<int> rowid,
    });
typedef $$TasksTableUpdateCompanionBuilder =
    TasksCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String?> parentId,
      Value<String> state,
      Value<bool> isProject,
      Value<String?> prerequisiteId,
      Value<int> deferralCount,
      Value<int> createdAt,
      Value<int?> completedAt,
      Value<int?> shelvedUntil,
      Value<int> rowid,
    });

class $$TasksTableFilterComposer extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isProject => $composableBuilder(
    column: $table.isProject,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prerequisiteId => $composableBuilder(
    column: $table.prerequisiteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deferralCount => $composableBuilder(
    column: $table.deferralCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get shelvedUntil => $composableBuilder(
    column: $table.shelvedUntil,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TasksTableOrderingComposer
    extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isProject => $composableBuilder(
    column: $table.isProject,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prerequisiteId => $composableBuilder(
    column: $table.prerequisiteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deferralCount => $composableBuilder(
    column: $table.deferralCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get shelvedUntil => $composableBuilder(
    column: $table.shelvedUntil,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<bool> get isProject =>
      $composableBuilder(column: $table.isProject, builder: (column) => column);

  GeneratedColumn<String> get prerequisiteId => $composableBuilder(
    column: $table.prerequisiteId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deferralCount => $composableBuilder(
    column: $table.deferralCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get shelvedUntil => $composableBuilder(
    column: $table.shelvedUntil,
    builder: (column) => column,
  );
}

class $$TasksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TasksTable,
          TaskEntry,
          $$TasksTableFilterComposer,
          $$TasksTableOrderingComposer,
          $$TasksTableAnnotationComposer,
          $$TasksTableCreateCompanionBuilder,
          $$TasksTableUpdateCompanionBuilder,
          (TaskEntry, BaseReferences<_$AppDatabase, $TasksTable, TaskEntry>),
          TaskEntry,
          PrefetchHooks Function()
        > {
  $$TasksTableTableManager(_$AppDatabase db, $TasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<bool> isProject = const Value.absent(),
                Value<String?> prerequisiteId = const Value.absent(),
                Value<int> deferralCount = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int?> completedAt = const Value.absent(),
                Value<int?> shelvedUntil = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TasksCompanion(
                id: id,
                title: title,
                parentId: parentId,
                state: state,
                isProject: isProject,
                prerequisiteId: prerequisiteId,
                deferralCount: deferralCount,
                createdAt: createdAt,
                completedAt: completedAt,
                shelvedUntil: shelvedUntil,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String?> parentId = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<bool> isProject = const Value.absent(),
                Value<String?> prerequisiteId = const Value.absent(),
                Value<int> deferralCount = const Value.absent(),
                required int createdAt,
                Value<int?> completedAt = const Value.absent(),
                Value<int?> shelvedUntil = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TasksCompanion.insert(
                id: id,
                title: title,
                parentId: parentId,
                state: state,
                isProject: isProject,
                prerequisiteId: prerequisiteId,
                deferralCount: deferralCount,
                createdAt: createdAt,
                completedAt: completedAt,
                shelvedUntil: shelvedUntil,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TasksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TasksTable,
      TaskEntry,
      $$TasksTableFilterComposer,
      $$TasksTableOrderingComposer,
      $$TasksTableAnnotationComposer,
      $$TasksTableCreateCompanionBuilder,
      $$TasksTableUpdateCompanionBuilder,
      (TaskEntry, BaseReferences<_$AppDatabase, $TasksTable, TaskEntry>),
      TaskEntry,
      PrefetchHooks Function()
    >;
typedef $$BlocksTableCreateCompanionBuilder =
    BlocksCompanion Function({
      required String id,
      required String taskId,
      required int completedAt,
      Value<String> type,
      required double sizeWeight,
      Value<String?> skinId,
      Value<double> poseX,
      Value<double> poseY,
      Value<double> poseAngle,
      Value<bool> isSettled,
      Value<int> rowid,
    });
typedef $$BlocksTableUpdateCompanionBuilder =
    BlocksCompanion Function({
      Value<String> id,
      Value<String> taskId,
      Value<int> completedAt,
      Value<String> type,
      Value<double> sizeWeight,
      Value<String?> skinId,
      Value<double> poseX,
      Value<double> poseY,
      Value<double> poseAngle,
      Value<bool> isSettled,
      Value<int> rowid,
    });

class $$BlocksTableFilterComposer
    extends Composer<_$AppDatabase, $BlocksTable> {
  $$BlocksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taskId => $composableBuilder(
    column: $table.taskId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sizeWeight => $composableBuilder(
    column: $table.sizeWeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skinId => $composableBuilder(
    column: $table.skinId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get poseX => $composableBuilder(
    column: $table.poseX,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get poseY => $composableBuilder(
    column: $table.poseY,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get poseAngle => $composableBuilder(
    column: $table.poseAngle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSettled => $composableBuilder(
    column: $table.isSettled,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BlocksTableOrderingComposer
    extends Composer<_$AppDatabase, $BlocksTable> {
  $$BlocksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taskId => $composableBuilder(
    column: $table.taskId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sizeWeight => $composableBuilder(
    column: $table.sizeWeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skinId => $composableBuilder(
    column: $table.skinId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get poseX => $composableBuilder(
    column: $table.poseX,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get poseY => $composableBuilder(
    column: $table.poseY,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get poseAngle => $composableBuilder(
    column: $table.poseAngle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSettled => $composableBuilder(
    column: $table.isSettled,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BlocksTableAnnotationComposer
    extends Composer<_$AppDatabase, $BlocksTable> {
  $$BlocksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get taskId =>
      $composableBuilder(column: $table.taskId, builder: (column) => column);

  GeneratedColumn<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<double> get sizeWeight => $composableBuilder(
    column: $table.sizeWeight,
    builder: (column) => column,
  );

  GeneratedColumn<String> get skinId =>
      $composableBuilder(column: $table.skinId, builder: (column) => column);

  GeneratedColumn<double> get poseX =>
      $composableBuilder(column: $table.poseX, builder: (column) => column);

  GeneratedColumn<double> get poseY =>
      $composableBuilder(column: $table.poseY, builder: (column) => column);

  GeneratedColumn<double> get poseAngle =>
      $composableBuilder(column: $table.poseAngle, builder: (column) => column);

  GeneratedColumn<bool> get isSettled =>
      $composableBuilder(column: $table.isSettled, builder: (column) => column);
}

class $$BlocksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BlocksTable,
          BlockEntry,
          $$BlocksTableFilterComposer,
          $$BlocksTableOrderingComposer,
          $$BlocksTableAnnotationComposer,
          $$BlocksTableCreateCompanionBuilder,
          $$BlocksTableUpdateCompanionBuilder,
          (BlockEntry, BaseReferences<_$AppDatabase, $BlocksTable, BlockEntry>),
          BlockEntry,
          PrefetchHooks Function()
        > {
  $$BlocksTableTableManager(_$AppDatabase db, $BlocksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BlocksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BlocksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BlocksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> taskId = const Value.absent(),
                Value<int> completedAt = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<double> sizeWeight = const Value.absent(),
                Value<String?> skinId = const Value.absent(),
                Value<double> poseX = const Value.absent(),
                Value<double> poseY = const Value.absent(),
                Value<double> poseAngle = const Value.absent(),
                Value<bool> isSettled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BlocksCompanion(
                id: id,
                taskId: taskId,
                completedAt: completedAt,
                type: type,
                sizeWeight: sizeWeight,
                skinId: skinId,
                poseX: poseX,
                poseY: poseY,
                poseAngle: poseAngle,
                isSettled: isSettled,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String taskId,
                required int completedAt,
                Value<String> type = const Value.absent(),
                required double sizeWeight,
                Value<String?> skinId = const Value.absent(),
                Value<double> poseX = const Value.absent(),
                Value<double> poseY = const Value.absent(),
                Value<double> poseAngle = const Value.absent(),
                Value<bool> isSettled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BlocksCompanion.insert(
                id: id,
                taskId: taskId,
                completedAt: completedAt,
                type: type,
                sizeWeight: sizeWeight,
                skinId: skinId,
                poseX: poseX,
                poseY: poseY,
                poseAngle: poseAngle,
                isSettled: isSettled,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BlocksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BlocksTable,
      BlockEntry,
      $$BlocksTableFilterComposer,
      $$BlocksTableOrderingComposer,
      $$BlocksTableAnnotationComposer,
      $$BlocksTableCreateCompanionBuilder,
      $$BlocksTableUpdateCompanionBuilder,
      (BlockEntry, BaseReferences<_$AppDatabase, $BlocksTable, BlockEntry>),
      BlockEntry,
      PrefetchHooks Function()
    >;
typedef $$EconomyTableCreateCompanionBuilder =
    EconomyCompanion Function({
      Value<int> id,
      Value<int> coinBalance,
      Value<String> selectedTheme,
      Value<String> projectSequenceMode,
      Value<String?> lastCompletedProjectId,
    });
typedef $$EconomyTableUpdateCompanionBuilder =
    EconomyCompanion Function({
      Value<int> id,
      Value<int> coinBalance,
      Value<String> selectedTheme,
      Value<String> projectSequenceMode,
      Value<String?> lastCompletedProjectId,
    });

class $$EconomyTableFilterComposer
    extends Composer<_$AppDatabase, $EconomyTable> {
  $$EconomyTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get coinBalance => $composableBuilder(
    column: $table.coinBalance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get selectedTheme => $composableBuilder(
    column: $table.selectedTheme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectSequenceMode => $composableBuilder(
    column: $table.projectSequenceMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastCompletedProjectId => $composableBuilder(
    column: $table.lastCompletedProjectId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EconomyTableOrderingComposer
    extends Composer<_$AppDatabase, $EconomyTable> {
  $$EconomyTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get coinBalance => $composableBuilder(
    column: $table.coinBalance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get selectedTheme => $composableBuilder(
    column: $table.selectedTheme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectSequenceMode => $composableBuilder(
    column: $table.projectSequenceMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastCompletedProjectId => $composableBuilder(
    column: $table.lastCompletedProjectId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EconomyTableAnnotationComposer
    extends Composer<_$AppDatabase, $EconomyTable> {
  $$EconomyTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get coinBalance => $composableBuilder(
    column: $table.coinBalance,
    builder: (column) => column,
  );

  GeneratedColumn<String> get selectedTheme => $composableBuilder(
    column: $table.selectedTheme,
    builder: (column) => column,
  );

  GeneratedColumn<String> get projectSequenceMode => $composableBuilder(
    column: $table.projectSequenceMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastCompletedProjectId => $composableBuilder(
    column: $table.lastCompletedProjectId,
    builder: (column) => column,
  );
}

class $$EconomyTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EconomyTable,
          EconomyEntry,
          $$EconomyTableFilterComposer,
          $$EconomyTableOrderingComposer,
          $$EconomyTableAnnotationComposer,
          $$EconomyTableCreateCompanionBuilder,
          $$EconomyTableUpdateCompanionBuilder,
          (
            EconomyEntry,
            BaseReferences<_$AppDatabase, $EconomyTable, EconomyEntry>,
          ),
          EconomyEntry,
          PrefetchHooks Function()
        > {
  $$EconomyTableTableManager(_$AppDatabase db, $EconomyTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EconomyTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EconomyTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EconomyTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> coinBalance = const Value.absent(),
                Value<String> selectedTheme = const Value.absent(),
                Value<String> projectSequenceMode = const Value.absent(),
                Value<String?> lastCompletedProjectId = const Value.absent(),
              }) => EconomyCompanion(
                id: id,
                coinBalance: coinBalance,
                selectedTheme: selectedTheme,
                projectSequenceMode: projectSequenceMode,
                lastCompletedProjectId: lastCompletedProjectId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> coinBalance = const Value.absent(),
                Value<String> selectedTheme = const Value.absent(),
                Value<String> projectSequenceMode = const Value.absent(),
                Value<String?> lastCompletedProjectId = const Value.absent(),
              }) => EconomyCompanion.insert(
                id: id,
                coinBalance: coinBalance,
                selectedTheme: selectedTheme,
                projectSequenceMode: projectSequenceMode,
                lastCompletedProjectId: lastCompletedProjectId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EconomyTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EconomyTable,
      EconomyEntry,
      $$EconomyTableFilterComposer,
      $$EconomyTableOrderingComposer,
      $$EconomyTableAnnotationComposer,
      $$EconomyTableCreateCompanionBuilder,
      $$EconomyTableUpdateCompanionBuilder,
      (
        EconomyEntry,
        BaseReferences<_$AppDatabase, $EconomyTable, EconomyEntry>,
      ),
      EconomyEntry,
      PrefetchHooks Function()
    >;
typedef $$OwnedItemsTableCreateCompanionBuilder =
    OwnedItemsCompanion Function({
      required String id,
      required String itemId,
      required int purchasedAt,
      Value<int> rowid,
    });
typedef $$OwnedItemsTableUpdateCompanionBuilder =
    OwnedItemsCompanion Function({
      Value<String> id,
      Value<String> itemId,
      Value<int> purchasedAt,
      Value<int> rowid,
    });

class $$OwnedItemsTableFilterComposer
    extends Composer<_$AppDatabase, $OwnedItemsTable> {
  $$OwnedItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OwnedItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $OwnedItemsTable> {
  $$OwnedItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OwnedItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OwnedItemsTable> {
  $$OwnedItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<int> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => column,
  );
}

class $$OwnedItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OwnedItemsTable,
          OwnedItemEntry,
          $$OwnedItemsTableFilterComposer,
          $$OwnedItemsTableOrderingComposer,
          $$OwnedItemsTableAnnotationComposer,
          $$OwnedItemsTableCreateCompanionBuilder,
          $$OwnedItemsTableUpdateCompanionBuilder,
          (
            OwnedItemEntry,
            BaseReferences<_$AppDatabase, $OwnedItemsTable, OwnedItemEntry>,
          ),
          OwnedItemEntry,
          PrefetchHooks Function()
        > {
  $$OwnedItemsTableTableManager(_$AppDatabase db, $OwnedItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OwnedItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OwnedItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OwnedItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<int> purchasedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OwnedItemsCompanion(
                id: id,
                itemId: itemId,
                purchasedAt: purchasedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String itemId,
                required int purchasedAt,
                Value<int> rowid = const Value.absent(),
              }) => OwnedItemsCompanion.insert(
                id: id,
                itemId: itemId,
                purchasedAt: purchasedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OwnedItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OwnedItemsTable,
      OwnedItemEntry,
      $$OwnedItemsTableFilterComposer,
      $$OwnedItemsTableOrderingComposer,
      $$OwnedItemsTableAnnotationComposer,
      $$OwnedItemsTableCreateCompanionBuilder,
      $$OwnedItemsTableUpdateCompanionBuilder,
      (
        OwnedItemEntry,
        BaseReferences<_$AppDatabase, $OwnedItemsTable, OwnedItemEntry>,
      ),
      OwnedItemEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TasksTableTableManager get tasks =>
      $$TasksTableTableManager(_db, _db.tasks);
  $$BlocksTableTableManager get blocks =>
      $$BlocksTableTableManager(_db, _db.blocks);
  $$EconomyTableTableManager get economy =>
      $$EconomyTableTableManager(_db, _db.economy);
  $$OwnedItemsTableTableManager get ownedItems =>
      $$OwnedItemsTableTableManager(_db, _db.ownedItems);
}
