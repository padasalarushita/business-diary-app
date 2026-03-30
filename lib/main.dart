import 'package:business_diary/screens/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/dashboard_bloc.dart';
import 'bloc/dashboard_event.dart'; // આ ઈમ્પોર્ટ ચેક કરી લેવો
import 'bloc/nav_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // ૧. નેવિગેશન માટે
        BlocProvider<NavBloc>(
          create: (context) => NavBloc(),
        ),

        // ૨. ડેટા લોડ કરવા માટે (અહીં BlocProvider લખવું જરૂરી છે)
        BlocProvider<DashboardBloc>(
          create: (context) => DashboardBloc()..add(LoadDashboardData()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true, // નવી ડિઝાઇન માટે આ સારું રહેશે
        ),
        home:  MainScreen(),
      ),
    );
  }
}