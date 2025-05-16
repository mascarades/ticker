import 'package:custom_library/app.dart';
import 'package:custom_library/core/di/locator.dart';
import 'package:custom_library/core/theme/custom_app_theme.dart';
import 'package:custom_library/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await configureDependencies();

  runApp(const MainApp());
}

class AppWrapper extends StatelessWidget {
  const AppWrapper({
    required this.child,
    super.key,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      splitScreenMode: false,
      designSize: const Size(393, 852),
      child: child,
      builder: (_, child) {
        return MaterialApp(
          theme: CustomAppTheme.customLightAppTheme,
          home: GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: child,
          ),
        );
      },
    );
  }
}
