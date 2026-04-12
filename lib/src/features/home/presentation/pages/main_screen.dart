import 'package:flutter/material.dart'; // આ સૌથી મહત્વનું ઈમ્પોર્ટ છે
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:business_diary/src/features/home/presentation/pages/dashboard_screen.dart';
import 'package:business_diary/src/features/analytics/presentation/pages/analytics_screen.dart';
import 'package:business_diary/src/features/history/presentation/pages/history_screen.dart';
import 'package:business_diary/src/features/profile/presentation/pages/profile_screen.dart';

import '../../bloc/nav_bloc.dart';


class MainScreen extends StatelessWidget {
  MainScreen({super.key});

  final List<Widget> pages = [
    const DashboardView(),
    const AnalyticsView(),
    const SizedBox(),
    const HistoryView(),
    const ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavBloc, NavState>(
      builder: (context, state) {
        return Scaffold(
          body: IndexedStack(
            index: state.index,
            children: pages,
          ),

          floatingActionButton: FloatingActionButton(
            onPressed: () {
            },
            backgroundColor: const Color(0xFF1A56D8),
            shape: const CircleBorder(),
            child: const Icon(Icons.add, color: Colors.white, size: 30),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

          bottomNavigationBar: BottomAppBar(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            height: 65,
            color: Colors.white,
            shape: const CircularNotchedRectangle(),
            notchMargin: 10,
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                _buildNavItem(context, Icons.home, "Home", 0, state.index),
                _buildNavItem(context, Icons.analytics_outlined, "Analytics", 1, state.index),

                const SizedBox(width: 40),

                _buildNavItem(context, Icons.history, "History", 3, state.index),
                _buildNavItem(context, Icons.person_outline, "Profile", 4, state.index),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem(BuildContext context, IconData icon, String label, int index, int currentIndex) {
    bool isSelected = index == currentIndex;
    return InkWell(
      onTap: () => context.read<NavBloc>().add(TabChanged(index)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected ? const Color(0xFF1A56D8) : Colors.grey,
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? const Color(0xFF1A56D8) : Colors.grey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}