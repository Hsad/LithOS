import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/home/home_screen.dart';
import '../features/draw/draw_screen.dart';
import '../features/tasks/task_detail_screen.dart';
import '../features/tasks/task_list_screen.dart';
import '../features/yard/yard_screen.dart';
import '../features/shop/shop_screen.dart';
import '../features/settings/settings_screen.dart';

final appShellKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      navigatorKey: appShellKey,
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(path: '/', builder: (_, __) => const HomeScreen()),
        GoRoute(path: '/yard', builder: (_, __) => const YardScreen()),
        GoRoute(path: '/shop', builder: (_, __) => const ShopScreen()),
      ],
    ),
    GoRoute(path: '/draw', builder: (_, __) => const DrawScreen()),
    GoRoute(
      path: '/tasks/:id',
      builder: (_, state) =>
          TaskDetailScreen(taskId: state.pathParameters['id']!),
    ),
    GoRoute(path: '/tasks', builder: (_, __) => const TaskListScreen()),
    GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
  ],
);

class AppShell extends StatelessWidget {
  final Widget child;
  const AppShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final index = switch (location) {
      '/' => 0,
      '/yard' => 1,
      '/shop' => 2,
      _ => 0,
    };

    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) {
          switch (i) {
            case 0:
              context.go('/');
            case 1:
              context.go('/yard');
            case 2:
              context.go('/shop');
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.layers_rounded),
            label: 'Lithoyard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront_rounded),
            label: 'Shop',
          ),
        ],
      ),
    );
  }
}
