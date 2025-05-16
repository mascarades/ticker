import 'package:custom_library/core/router/app_router.dart';
import 'package:custom_library/core/theme/custom_app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      splitScreenMode: true,
      designSize: const Size(393, 852),
      builder: (_, child) {
        return MaterialApp.router(
          theme: CustomAppTheme.customLightAppTheme,
          routerConfig: _appRouter.config(),
        );
      },
    );
  }
}
