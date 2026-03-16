enum ShopCategory { destructionTool, structurePreset, blockSkin, environment }

class ShopItem {
  final String id;
  final ShopCategory category;
  final String name;
  final String description;
  final int price;
  final String emoji;

  const ShopItem({
    required this.id,
    required this.category,
    required this.name,
    required this.description,
    required this.price,
    required this.emoji,
  });
}

// Seeded catalog
const List<ShopItem> kShopCatalog = [
  // Destruction tools
  ShopItem(
    id: 'tool_wrecking_ball',
    category: ShopCategory.destructionTool,
    name: 'Wrecking Ball',
    description: 'Drop a massive steel sphere onto your blocks.',
    price: 10,
    emoji: '🔵',
  ),
  ShopItem(
    id: 'tool_explosion',
    category: ShopCategory.destructionTool,
    name: 'Explosion',
    description: 'Detonate a charge at the base of the pile.',
    price: 15,
    emoji: '💥',
  ),
  ShopItem(
    id: 'tool_bowling_ball',
    category: ShopCategory.destructionTool,
    name: 'Bowling Ball',
    description: 'Roll a heavy ball through the yard.',
    price: 8,
    emoji: '🎳',
  ),
  // Structure presets
  ShopItem(
    id: 'preset_tower',
    category: ShopCategory.structurePreset,
    name: 'Tower',
    description: 'Stack your blocks into a tall tower.',
    price: 12,
    emoji: '🏰',
  ),
  ShopItem(
    id: 'preset_domino',
    category: ShopCategory.structurePreset,
    name: 'Domino Line',
    description: 'Arrange blocks in a toppling line.',
    price: 12,
    emoji: '🁣',
  ),
  // Block skins
  ShopItem(
    id: 'skin_stone',
    category: ShopCategory.blockSkin,
    name: 'Stone',
    description: 'Default rough stone texture.',
    price: 0,
    emoji: '🪨',
  ),
  ShopItem(
    id: 'skin_wood',
    category: ShopCategory.blockSkin,
    name: 'Wood',
    description: 'Warm wooden planks.',
    price: 5,
    emoji: '🪵',
  ),
  ShopItem(
    id: 'skin_glass',
    category: ShopCategory.blockSkin,
    name: 'Glass',
    description: 'Translucent shimmering glass.',
    price: 10,
    emoji: '🫙',
  ),
  ShopItem(
    id: 'skin_gold',
    category: ShopCategory.blockSkin,
    name: 'Gold',
    description: 'Gleaming gold. Unlock at 100 tasks.',
    price: 0,
    emoji: '🥇',
  ),
  // Environment
  ShopItem(
    id: 'env_low_gravity',
    category: ShopCategory.environment,
    name: 'Low Gravity',
    description: 'Blocks float and drift lazily.',
    price: 20,
    emoji: '🌙',
  ),
  ShopItem(
    id: 'env_wind',
    category: ShopCategory.environment,
    name: 'Wind',
    description: 'A persistent horizontal force disturbs the yard.',
    price: 20,
    emoji: '💨',
  ),
];
