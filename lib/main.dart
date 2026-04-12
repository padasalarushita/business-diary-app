import 'package:business_diary/src/features/home/presentation/pages/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:business_diary/src/features/home/bloc/dashboard_bloc.dart';
import 'package:business_diary/src/features/home/bloc/dashboard_event.dart';
import 'src/features/home/bloc/nav_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NavBloc>(
          create: (context) => NavBloc(),
        ),


        BlocProvider<DashboardBloc>(
          create: (context) => DashboardBloc()..add(LoadDashboardData()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home:  MainScreen(),
      ),
    );
  }
}