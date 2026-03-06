import 'package:flutter/material.dart';
import 'package:hm1_month3/router/app_router.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter().config(),
      debugShowCheckedModeBanner: false,
      
    );
  }
}
