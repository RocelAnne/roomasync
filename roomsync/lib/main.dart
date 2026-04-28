import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/schedule_screen.dart';
import 'screens/conflicts_screen.dart';
import 'screens/faculty_screen.dart';
import 'screens/report_screen.dart';
import 'screens/admin_screen.dart';

void main() {
  runApp(const SmartSchedulerApp());
}

class SmartSchedulerApp extends StatelessWidget {
  const SmartSchedulerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Smart Scheduler',

      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),

      home: const LoginScreen(),

      routes: {
        '/dashboard': (_) => const DashboardScreen(),

        '/schedule': (_) => const ScheduleScreen(),

        '/conflicts': (_) => const ConflictScreen(),

        '/faculty': (_) => const FacultyScreen(),

        '/reports': (_) => const ReportsScreen(),

        '/admin': (_) => const AdminScreen(),
      },
    );
  }
}
