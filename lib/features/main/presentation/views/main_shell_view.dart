import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hesba/Core/routes/app_routes.dart';
import 'package:hesba/features/main/presentation/views/widgets/app_bottom_nav_bar.dart';

class MainShellView extends StatelessWidget {
  const MainShellView({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final currentIndex = navigationShell.currentIndex;

    return PopScope(
      canPop: currentIndex == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) navigationShell.goBranch(0);
      },
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: AppBottomNavBar(
          currentIndex: currentIndex,
          onTap: (index) => navigationShell.goBranch(
            index,
            initialLocation: index == currentIndex,
          ),
          onAddTap: () => context.push(AppRoutes.addTransactionView),
        ),
      ),
    );
  }
}
