import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

import '../../../Core/Colors/app_colors.dart';
import '../../Categories/View/categories_view.dart';
import '../../Orders/View/orders_view.dart';

import '../../Profile/View/profile_view.dart';
import '../../Report/View/report_view.dart';
import '../BLoC/home_bloc.dart';
import '../BLoC/home_event.dart';
import '../BLoC/home_state.dart';

class MainHomePage extends StatelessWidget {
  MainHomePage({super.key});

  final List<Widget> _pages = [
    OrdersPage(),
    CategoriesPage(),
    ReportsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, homeState) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            backgroundColor: AppColors.scaffoldBackground,
            body: SafeArea(
              child: _pages[homeState.currentIndex],
            ),
            bottomNavigationBar: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(
                    color: Colors.white.withOpacity(0.05),
                    width: 1,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: SalomonBottomBar(
                  currentIndex: homeState.currentIndex,
                  onTap: (index) {
                    context.read<HomeBloc>().add(ChangeTabEvent(index));
                  },
                  selectedItemColor: AppColors.primaryBlue,
                  unselectedItemColor: AppColors.textSecondary,
                  items: [
                    SalomonBottomBarItem(
                      icon: const Icon(Icons.sensors_rounded),
                      title: const Text("الطلبات", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                      selectedColor: AppColors.primaryBlue,
                    ),

                    SalomonBottomBarItem(
                      icon: const Icon(Icons.account_balance_wallet_outlined),
                      title: const Text("المنتجات", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                      selectedColor: AppColors.primaryBlue,
                    ),

                    SalomonBottomBarItem(
                      icon: const Icon(Icons.explore_outlined),
                      title: const Text("التقارير", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                      selectedColor: AppColors.primaryBlue,
                    ),

                    SalomonBottomBarItem(
                      icon: const Icon(Icons.person_outline_rounded),
                      title: const Text("حسابي", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Cairo')),
                      selectedColor: AppColors.primaryBlue,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}