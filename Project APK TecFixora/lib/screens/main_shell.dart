import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../theme/app_colors.dart';
import '../widgets/app_bottom_nav.dart';
import 'chat_list_screen.dart';
import 'home_screen.dart';
import 'orders_screen.dart';
import 'profile_screen.dart';

/// Kerangka utama aplikasi: konten + bottom navigation.
class MainShell extends StatelessWidget {
  const MainShell({super.key});

  static const double _maxContentWidth = 440;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth > _maxContentWidth
                ? _maxContentWidth
                : constraints.maxWidth;
            return Align(
              alignment: Alignment.topCenter,
              child: SizedBox(
                width: width,
                height: constraints.maxHeight,
                child: IndexedStack(
                  index: state.tabIndex,
                  children: const [
                    HomeScreen(),
                    OrdersScreen(),
                    ChatListScreen(),
                    ProfileScreen(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: state.tabIndex,
        onTap: state.setTab,
      ),
    );
  }
}
