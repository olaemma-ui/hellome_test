import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hellome_test/core/theme/app_theme.dart';
import 'package:hellome_test/presentation/pages/dashboard/dashboard_page.dart';
import 'package:hellome_test/router/app_router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Hellome Test',
      theme: AppTheme.themeData,

      routerConfig: AppRouter.routes,
    );
  }
}
