import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/router.dart';
import 'core/theme/lithos_theme.dart';
import 'providers/providers.dart';

void main() {
  runApp(const ProviderScope(child: LithOSApp()));
}

class LithOSApp extends ConsumerWidget {
  const LithOSApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeKey = ref.watch(themeKeyProvider);

    // Sync theme key from DB on first load
    ref.listen(economyProvider, (_, next) {
      next.whenData((economy) {
        final stored = economy.selectedTheme;
        if (ref.read(themeKeyProvider) != stored) {
          ref.read(themeKeyProvider.notifier).state = stored;
        }
      });
    });

    return MaterialApp.router(
      title: 'LithOS',
      theme: themeKey == 'nord' ? nordTheme() : lithosTheme(),
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
