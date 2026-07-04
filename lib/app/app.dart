import 'package:flutter/material.dart';

import '../config/router/app_router.dart';
import '../core/theme/app_theme.dart';

class SushFynApp extends StatelessWidget {
  const SushFynApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SushFyn ERP',
      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      initialRoute: '/',

      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}