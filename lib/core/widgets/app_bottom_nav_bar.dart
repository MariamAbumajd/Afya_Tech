import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class NavItemData {
  final IconData icon;
  final String label;
  const NavItemData({required this.icon, required this.label});
}

/// Reusable bottom navigation bar.
class AppBottomNavBar extends StatelessWidget {
  final List<NavItemData> items;
  final int currentIndex;
  final void Function(int) onTap;

  const AppBottomNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      selectedItemColor: AppColors.darkTeal,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      items: items.map((e) => BottomNavigationBarItem(
        icon: Icon(e.icon),
        label: e.label,
      )).toList(),
    );
  }
}
