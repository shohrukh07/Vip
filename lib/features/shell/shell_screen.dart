import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../core/theme/app_colors.dart';

class ShellScreen extends StatelessWidget {
  final Widget child;

  const ShellScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _calculateSelectedIndex(context),
        onTap: (int idx) => _onItemTapped(idx, context),
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.secondary,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(PhosphorIcons.chatCircle(PhosphorIconsStyle.regular)),
            activeIcon: Icon(PhosphorIcons.chatCircle(PhosphorIconsStyle.fill)),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: Icon(PhosphorIcons.magnifyingGlass(PhosphorIconsStyle.regular)),
            activeIcon: Icon(PhosphorIcons.magnifyingGlass(PhosphorIconsStyle.fill)),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(PhosphorIcons.user(PhosphorIconsStyle.regular)),
            activeIcon: Icon(PhosphorIcons.user(PhosphorIconsStyle.fill)),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  static int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/app/chats')) return 0;
    if (location.startsWith('/app/search')) return 1;
    if (location.startsWith('/app/profile')) return 2;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/app/chats');
        break;
      case 1:
        // context.go('/app/search'); // TODO: Implement search
        break;
      case 2:
        context.go('/app/profile');
        break;
    }
  }
}
