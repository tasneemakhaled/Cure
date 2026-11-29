import 'package:cure_app/core/routing/app_routers.dart';
import 'package:cure_app/core/routing/app_routes.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRouters.onGenerateRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}
