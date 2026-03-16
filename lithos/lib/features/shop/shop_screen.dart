import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/shop_models.dart';
import '../../providers/providers.dart';

class ShopScreen extends ConsumerWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final economyAsync = ref.watch(economyProvider);
    final ownedAsync = ref.watch(_ownedProvider);
    final cs = Theme.of(context).colorScheme;

    final coins = economyAsync.valueOrNull?.coinBalance ?? 0;
    final owned = ownedAsync.valueOrNull ?? <String>{};

    final categories = ShopCategory.values;

    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Shop'),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: cs.primary.withAlpha(30),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '🪙 $coins',
                  style: TextStyle(
                    color: cs.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          bottom: TabBar(
            isScrollable: true,
            indicatorColor: cs.primary,
            labelColor: cs.primary,
            unselectedLabelColor: cs.onSurface.withAlpha(140),
            tabs: categories.map((c) => Tab(text: _catLabel(c))).toList(),
          ),
        ),
        body: TabBarView(
          children: categories.map((cat) {
            final items = kShopCatalog.where((i) => i.category == cat).toList();
            return ListView.separated(
              padding: const EdgeInsets.all(10),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, i) {
                final item = items[i];
                final isOwned = owned.contains(item.id);
                return _ShopItemCard(
                  item: item,
                  isOwned: isOwned,
                  coins: coins,
                  onBuy: () async {
                    final ok = await ref
                        .read(shopRepoProvider)
                        .purchase(item.id, item.price);
                    if (!ok && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Not enough coins.'),
                        ),
                      );
                    }
                  },
                );
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  String _catLabel(ShopCategory cat) => switch (cat) {
    ShopCategory.destructionTool => 'Tools',
    ShopCategory.structurePreset => 'Structures',
    ShopCategory.blockSkin => 'Skins',
    ShopCategory.environment => 'Environment',
  };
}

final _ownedProvider = StreamProvider<Set<String>>((ref) {
  return ref.watch(shopRepoProvider).watchOwnedItemIds();
});

class _ShopItemCard extends StatelessWidget {
  final ShopItem item;
  final bool isOwned;
  final int coins;
  final VoidCallback onBuy;

  const _ShopItemCard({
    required this.item,
    required this.isOwned,
    required this.coins,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final canAfford = coins >= item.price;
    final isFree = item.price == 0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Text(item.emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: TextStyle(
                      color: cs.onSurface,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.description,
                    style: TextStyle(
                      color: cs.onSurface.withAlpha(140),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            if (isOwned)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: cs.secondary.withAlpha(30),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Owned',
                  style: TextStyle(
                    color: cs.secondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            else
              ElevatedButton(
                onPressed: (canAfford || isFree) ? onBuy : null,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(0, 36),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  textStyle: const TextStyle(fontSize: 13),
                ),
                child: Text(
                  isFree ? 'Free' : '🪙 ${item.price}',
                ),
              ),
          ],
        ),
      ),
    );
  }
}
