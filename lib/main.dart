import 'package:flutter/material.dart';
import 'package:blood_care/theme/app_theme.dart';
import 'package:blood_care/router/app_router.dart';

void main() {
  runApp(const BloodCareApp());
}

class BloodCareApp extends StatelessWidget {
  const BloodCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'BloodCare PMI',
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
