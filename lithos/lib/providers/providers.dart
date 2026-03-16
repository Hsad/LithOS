import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/database.dart';
import '../data/repositories/task_repository.dart';
import '../data/repositories/yard_repository.dart';
import '../data/repositories/shop_repository.dart';
import '../domain/models/task_model.dart';
import '../domain/models/block_model.dart';
import '../domain/services/draw_service.dart';

// ── Database ──────────────────────────────────────────────────────────────────

final dbProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

// ── Repositories ──────────────────────────────────────────────────────────────

final taskRepoProvider = Provider<TaskRepository>((ref) {
  return TaskRepository(ref.watch(dbProvider));
});

final yardRepoProvider = Provider<YardRepository>((ref) {
  return YardRepository(ref.watch(dbProvider));
});

final shopRepoProvider = Provider<ShopRepository>((ref) {
  return ShopRepository(ref.watch(dbProvider));
});

// ── Tasks ─────────────────────────────────────────────────────────────────────

final allTasksProvider = StreamProvider<List<TaskModel>>((ref) {
  return ref.watch(taskRepoProvider).watchAll();
});

final eligibleTasksProvider = FutureProvider<List<TaskModel>>((ref) {
  return ref.watch(taskRepoProvider).getEligibleLeafTasks();
});

// ── Economy ───────────────────────────────────────────────────────────────────

final economyProvider = StreamProvider((ref) {
  return ref.watch(shopRepoProvider).watchEconomy();
});

// ── Blocks ────────────────────────────────────────────────────────────────────

final allBlocksProvider = StreamProvider<List<BlockModel>>((ref) {
  return ref.watch(yardRepoProvider).watchBlocks();
});

// ── Draw state ────────────────────────────────────────────────────────────────

final drawServiceProvider = Provider<DrawService>((ref) => DrawService());

final currentDrawProvider = StateProvider<DrawResult?>((ref) => null);

// ── Theme ─────────────────────────────────────────────────────────────────────

final themeKeyProvider = StateProvider<String>((ref) => 'lithos');
