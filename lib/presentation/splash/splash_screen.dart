import 'package:auto_route/auto_route.dart';
import 'package:custom_library/core/di/locator.dart';
import 'package:custom_library/core/router/app_router.gr.dart';
import 'package:custom_library/presentation/splash/cubit/splash_cubit.dart';
import 'package:custom_library/presentation/splash/cubit/splash_state.dart';
import 'package:custom_library/presentation/widgets/custom_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final SplashCubit cubit = locator<SplashCubit>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cubit.init();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<SplashCubit, SplashState>(
        bloc: cubit,
        listener: (context, state) {
          if (state is! SplashSuccess) {
            return;
          }
          if (state.isAuthed) {
            // context.router.replace(HomeRoute());
            context.router.replace(AchievementRoute());
          } else {
            context.router.replace(AuthRoute());
          }
        },
        child: CustomProgressIndicator(),
      ),
    );
  }
}
