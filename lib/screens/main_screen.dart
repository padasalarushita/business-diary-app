import 'package:flutter/material.dart'; // આ સૌથી મહત્વનું ઈમ્પોર્ટ છે
import 'package:flutter_bloc/flutter_bloc.dart';

// તમારા પ્રોજેક્ટના સાચા પાથ મુજબ નીચેના ઈમ્પોર્ટ ચેક કરી લેવા
import 'package:business_diary/bloc/dashboard_bloc.dart';
import 'package:business_diary/bloc/dashboard_event.dart'; // જો હોત તો
import 'package:business_diary/bloc/dashboard_state.dart';
import 'package:business_diary/screens/dashboard_screen.dart';
import 'package:business_diary/screens/analytics_screen.dart';
import 'package:business_diary/screens/history_screen.dart';
import 'package:business_diary/screens/profile_screen.dart';

import '../bloc/nav_bloc.dart';

class MainScreen extends StatelessWidget {
   MainScreen({super.key});

  // ટેબ્સની યાદી
  final List<Widget> pages = [
    const DashboardView(),   // Index 0
    const AnalyticsView(),   // Index 1
    const SizedBox(),        // Index 2 (વચ્ચેના '+' બટન માટે ખાલી જગ્યા)
    const HistoryView(),     // Index 3
    const ProfileView(),     // Index 4
  ];

  @override
  Widget build(BuildContext context) {
    // NavBloc ના સ્ટેટ મુજબ UI બદલાશે
    return BlocBuilder<NavBloc, NavState>(
      builder: (context, state) {
        return Scaffold(
          // IndexedStack વાપરવાથી જ્યારે તમે ટેબ બદલશો ત્યારે જૂનો ડેટા ગાયબ નહીં થાય
          body: IndexedStack(
            index: state?.index,
            children: pages,
          ),

          // ફિગ્મા ડિઝાઇન મુજબ વચમાં બ્લુ '+' બટન
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              // અહીં નવો વ્યવહાર ઉમેરવાનું લોજિક આવશે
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
            shape: const CircularNotchedRectangle(), // બટન માટે વળાંક પાડશે
            notchMargin: 10,
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                // Home Button
                _buildNavItem(context, Icons.home, "Home", 0, state.index),
                // Analytics Button
                _buildNavItem(context, Icons.analytics_outlined, "Analytics", 1, state.index),

                const SizedBox(width: 40), // વચ્ચે '+' બટન માટે જગ્યા

                // History Button
                _buildNavItem(context, Icons.history, "History", 3, state.index),
                // Profile Button
                _buildNavItem(context, Icons.person_outline, "Profile", 4, state.index),
              ],
            ),
          ),
        );
      },
    );
  }

  // નાનું વિજેટ જે ટેબ આઇકન અને નામ બનાવશે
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