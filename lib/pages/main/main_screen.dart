import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_theme.dart';
import '../home/home_screen.dart';
import '../profile/profile_screen.dart';
import '../transfer/transfer_history_page.dart';
import '../transfer/transfer_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Liste des écrans
  late final List<Widget> _screens = [
    HomeScreen(
      onProfileTap: () => _onTabTapped(3),
      onHistoryTap: () => _onTabTapped(2),
    ),
    TransferPage(),
    TransferHistoryPage(),
    ProfileScreen(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onTabTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: isDark ? const Color(0xff1a1a1a) : Colors.white,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: Colors.grey[400],
          selectedFontSize: 12.sp,
          unselectedFontSize: 11.sp,
          selectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12.sp,
          ),
          unselectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 11.sp,
          ),
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, size: 24.w),
              activeIcon: Icon(Icons.home, size: 24.w),
              label: 'Accueil',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.swap_horiz_outlined, size: 24.w),
              activeIcon: Icon(Icons.swap_horiz, size: 24.w),
              label: 'Transfert',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history_outlined, size: 24.w),
              activeIcon: Icon(Icons.history, size: 24.w),
              label: 'Historique',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline, size: 24.w),
              activeIcon: Icon(Icons.person, size: 24.w),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}
