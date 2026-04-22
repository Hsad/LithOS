import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final economyAsync = ref.watch(economyProvider);
    final cs = Theme.of(context).colorScheme;
    final economy = economyAsync.valueOrNull;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          // Theme
          _Section(label: 'Appearance'),
          Card(
            child: Column(
              children: [
                _ThemeTile(
                  label: 'LithOS',
                  description: 'Warm earthy stone palette',
                  value: 'lithos',
                  current: economy?.selectedTheme ?? 'lithos',
                  onSelect: (v) {
                    ref.read(shopRepoProvider).setTheme(v);
                    ref.read(themeKeyProvider.notifier).state = v;
                  },
                ),
                const Divider(height: 1),
                _ThemeTile(
                  label: 'Nord',
                  description: 'Cold blue-grey stone aesthetic',
                  value: 'nord',
                  current: economy?.selectedTheme ?? 'lithos',
                  onSelect: (v) {
                    ref.read(shopRepoProvider).setTheme(v);
                    ref.read(themeKeyProvider.notifier).state = v;
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Draw mode
          _Section(label: 'Draw Behaviour'),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    'Project sequence mode',
                    style: TextStyle(
                      color: cs.onSurface,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'When weighted, the next step of your last completed project gets a draw boost.',
                    style: TextStyle(
                      color: cs.onSurface.withAlpha(140),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (economy != null)
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'random', label: Text('Random')),
                        ButtonSegment(
                          value: 'weighted',
                          label: Text('Project-weighted'),
                        ),
                      ],
                      selected: {economy.projectSequenceMode},
                      onSelectionChanged: (v) {
                        ref.read(shopRepoProvider).setProjectSequenceMode(
                          v.first,
                        );
                      },
                      style: ButtonStyle(
                        textStyle: WidgetStateProperty.all(
                          const TextStyle(fontSize: 13),
                        ),
                      ),
                    ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Stats
          _Section(label: 'Stats'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  _StatChip(
                    label: 'Coins',
                    value: '${economy?.coinBalance ?? 0}',
                    emoji: '🪙',
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Danger zone
          _Section(label: 'Danger zone'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reset all data',
                    style: TextStyle(
                      color: cs.error,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Delete all tasks, blocks, coins, and purchases. '
                    'Useful for testing a fresh start.',
                    style: TextStyle(
                      color: cs.onSurface.withAlpha(150),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: FilledButton.tonalIcon(
                      icon: const Icon(Icons.delete_forever_rounded, size: 18),
                      label: const Text('Reset everything'),
                      style: FilledButton.styleFrom(
                        foregroundColor: cs.onErrorContainer,
                        backgroundColor: cs.errorContainer,
                      ),
                      onPressed: () async {
                        final confirmed = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Reset all data?'),
                            content: const Text(
                              'This will permanently delete all tasks, blocks, '
                              'coins, and shop purchases. This cannot be undone.',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(ctx).pop(false),
                                child: const Text('Cancel'),
                              ),
                              FilledButton(
                                onPressed: () => Navigator.of(ctx).pop(true),
                                child: const Text('Yes, reset'),
                              ),
                            ],
                          ),
                        );
                        if (confirmed == true) {
                          await ref.read(dbProvider).resetAll();
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('All data reset'),
                              ),
                            );
                          }
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String label;
  const _Section({required this.label});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: cs.onSurface.withAlpha(140),
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _ThemeTile extends StatelessWidget {
  final String label;
  final String description;
  final String value;
  final String current;
  final void Function(String) onSelect;

  const _ThemeTile({
    required this.label,
    required this.description,
    required this.value,
    required this.current,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final selected = current == value;
    return ListTile(
      title: Text(
        label,
        style: TextStyle(
          color: cs.onSurface,
          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      subtitle: Text(
        description,
        style: TextStyle(color: cs.onSurface.withAlpha(120), fontSize: 12),
      ),
      trailing: selected
          ? Icon(Icons.check_circle_rounded, color: cs.primary)
          : Icon(
              Icons.radio_button_unchecked,
              color: cs.onSurface.withAlpha(120),
            ),
      onTap: () => onSelect(value),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final String emoji;

  const _StatChip({
    required this.label,
    required this.value,
    required this.emoji,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 28)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: cs.primary,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: cs.onSurface.withAlpha(140), fontSize: 12),
        ),
      ],
    );
  }
}
