import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'database.g.dart';

@DataClassName('TaskEntry')
class Tasks extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get parentId => text().nullable()();
  // frontBurner | normal | backBurner | shelved
  TextColumn get state => text().withDefault(const Constant('normal'))();
  BoolColumn get isProject => boolean().withDefault(const Constant(false))();
  TextColumn get prerequisiteId => text().nullable()();
  IntColumn get deferralCount => integer().withDefault(const Constant(0))();
  IntColumn get createdAt => integer()();
  IntColumn get completedAt => integer().nullable()();
  IntColumn get shelvedUntil => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BlockEntry')
class Blocks extends Table {
  TextColumn get id => text()();
  TextColumn get taskId => text()();
  IntColumn get completedAt => integer()();
  // standard | composite
  TextColumn get type => text().withDefault(const Constant('standard'))();
  RealColumn get sizeWeight => real()();
  TextColumn get skinId => text().nullable()();
  RealColumn get poseX => real().withDefault(const Constant(0.0))();
  RealColumn get poseY => real().withDefault(const Constant(0.0))();
  RealColumn get poseAngle => real().withDefault(const Constant(0.0))();
  BoolColumn get isSettled => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('EconomyEntry')
class Economy extends Table {
  IntColumn get id => integer()();
  IntColumn get coinBalance => integer().withDefault(const Constant(0))();
  // lithos | nord
  TextColumn get selectedTheme => text().withDefault(const Constant('lithos'))();
  // random | weighted
  TextColumn get projectSequenceMode =>
      text().withDefault(const Constant('random'))();
  TextColumn get lastCompletedProjectId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('OwnedItemEntry')
class OwnedItems extends Table {
  TextColumn get id => text()();
  TextColumn get itemId => text()();
  IntColumn get purchasedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Tasks, Blocks, Economy, OwnedItems])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await into(economy).insert(
        EconomyCompanion.insert(id: const Value(1)),
      );
    },
  );

  /// Danger zone: wipe all user data (tasks, blocks, owned items, economy)
  /// and recreate the default economy row. Intended for testing / reset.
  Future<void> resetAll() async {
    await transaction(() async {
      await delete(tasks).go();
      await delete(blocks).go();
      await delete(ownedItems).go();
      await delete(economy).go();
      await into(economy).insert(
        EconomyCompanion.insert(id: const Value(1)),
      );
    });
  }

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'lithos');
  }
}
