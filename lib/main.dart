import 'package:flutter/material.dart';
import 'views/auth_view.dart';
import 'views/dashboard_view.dart';
import 'views/analysis_view.dart';

void main() => runApp(const AppUnexFinance());

class AppUnexFinance extends StatelessWidget {
  const AppUnexFinance({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => AuthView(),
        '/dashboard': (context) => DashboardView(),
        '/analysis': (context) => AnalysisView(),
      },
    );
  }
}