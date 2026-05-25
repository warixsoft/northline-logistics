import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:northline/theme.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        backgroundColor: black,
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: navigationShell.goBranch,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.local_shipping_outlined), label: 'JOBS'), NavigationDestination(icon: Icon(Icons.add), label: 'BOOK'), NavigationDestination(icon: Icon(Icons.person_outline), label: 'YOU'),
        ],
      ),
    );
  }
}
