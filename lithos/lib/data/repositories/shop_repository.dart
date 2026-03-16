import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../database.dart';

class ShopRepository {
  final AppDatabase _db;
  static const _uuid = Uuid();

  ShopRepository(this._db);

  Future<EconomyEntry> getEconomy() async {
    return await (_db.select(_db.economy)
      ..where((e) => e.id.equals(1))).getSingle();
  }

  Stream<EconomyEntry> watchEconomy() {
    return (_db.select(_db.economy)..where((e) => e.id.equals(1))).watchSingle();
  }

  Future<int> getCoinBalance() async {
    final e = await getEconomy();
    return e.coinBalance;
  }

  Future<void> addCoins(int amount) async {
    await _db.customUpdate(
      'UPDATE economy SET coin_balance = coin_balance + ? WHERE id = 1',
      variables: [Variable.withInt(amount)],
    );
  }

  Future<bool> purchase(String itemId, int price) async {
    final balance = await getCoinBalance();
    if (balance < price) return false;
    await _db.transaction(() async {
      await _db.customUpdate(
        'UPDATE economy SET coin_balance = coin_balance - ? WHERE id = 1',
        variables: [Variable.withInt(price)],
      );
      await _db.into(_db.ownedItems).insertOnConflictUpdate(
        OwnedItemsCompanion.insert(
          id: _uuid.v4(),
          itemId: itemId,
          purchasedAt: DateTime.now().millisecondsSinceEpoch,
        ),
      );
    });
    return true;
  }

  Future<Set<String>> getOwnedItemIds() async {
    final rows = await _db.select(_db.ownedItems).get();
    return rows.map((r) => r.itemId).toSet();
  }

  Stream<Set<String>> watchOwnedItemIds() {
    return _db.select(_db.ownedItems).watch().map(
      (rows) => rows.map((r) => r.itemId).toSet(),
    );
  }

  Future<void> setTheme(String themeKey) async {
    await (_db.update(_db.economy)..where((e) => e.id.equals(1))).write(
      EconomyCompanion(selectedTheme: Value(themeKey)),
    );
  }

  Future<void> setProjectSequenceMode(String mode) async {
    await (_db.update(_db.economy)..where((e) => e.id.equals(1))).write(
      EconomyCompanion(projectSequenceMode: Value(mode)),
    );
  }

  Future<void> setLastCompletedProject(String? projectId) async {
    await (_db.update(_db.economy)..where((e) => e.id.equals(1))).write(
      EconomyCompanion(lastCompletedProjectId: Value(projectId)),
    );
  }
}
