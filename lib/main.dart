import 'package:focus_time/core/bloc/bloc_providers.dart';
import 'package:focus_time/core/navigation/presentation/widgets/app_router.dart';
import 'package:focus_time/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  BlocProviders.setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Focus Time',
      theme: AppTheme.dark,
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}