import 'package:auto_route/auto_route.dart';
import 'package:custom_library/core/router/app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: SplashRoute.page, initial: true),
        AutoRoute(page: AuthRoute.page),
        AutoRoute(page: WelcomeRoute.page),
        AutoRoute(page: LoginRoute.page),
        AutoRoute(page: HomeRoute.page),
        AutoRoute(page: AddTickerRoute.page),
        AutoRoute(page: ActiveTickerRoute.page),
        AutoRoute(page: AchievementRoute.page),
      ];
}
