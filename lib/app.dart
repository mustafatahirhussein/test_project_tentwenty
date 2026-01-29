import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:test_project_tentwenty/core/routing/app_router.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orienation, screenType) {
        return MaterialApp.router(
          routerConfig: AppRouter.router,
        );
      },
    );
  }

}
