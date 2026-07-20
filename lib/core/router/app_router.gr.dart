// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i9;
import 'package:custom_library/domain/entities/ticker/ticker_entity.dart'
    as _i10;
import 'package:custom_library/presentation/achievements/achievement_page.dart'
    as _i1;
import 'package:custom_library/presentation/auth/pages/auth_page.dart' as _i4;
import 'package:custom_library/presentation/auth/pages/login_page.dart' as _i6;
import 'package:custom_library/presentation/auth/pages/welcome_page.dart'
    as _i8;
import 'package:custom_library/presentation/home/pages/active_ticker_page.dart'
    as _i2;
import 'package:custom_library/presentation/home/pages/home_page.dart' as _i5;
import 'package:custom_library/presentation/splash/splash_screen.dart' as _i7;
import 'package:custom_library/presentation/tickers/pages/add_ticker_page.dart'
    as _i3;
import 'package:flutter/material.dart' as _i11;

/// generated route for
/// [_i1.AchievementPage]
class AchievementRoute extends _i9.PageRouteInfo<void> {
  const AchievementRoute({List<_i9.PageRouteInfo>? children})
      : super(AchievementRoute.name, initialChildren: children);

  static const String name = 'AchievementRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i1.AchievementPage();
    },
  );
}

/// generated route for
/// [_i2.ActiveTickerPage]
class ActiveTickerRoute extends _i9.PageRouteInfo<ActiveTickerRouteArgs> {
  ActiveTickerRoute({
    required _i10.TickerEntity entity,
    _i11.Key? key,
    List<_i9.PageRouteInfo>? children,
  }) : super(
          ActiveTickerRoute.name,
          args: ActiveTickerRouteArgs(entity: entity, key: key),
          initialChildren: children,
        );

  static const String name = 'ActiveTickerRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ActiveTickerRouteArgs>();
      return _i2.ActiveTickerPage(entity: args.entity, key: args.key);
    },
  );
}

class ActiveTickerRouteArgs {
  const ActiveTickerRouteArgs({required this.entity, this.key});

  final _i10.TickerEntity entity;

  final _i11.Key? key;

  @override
  String toString() {
    return 'ActiveTickerRouteArgs{entity: $entity, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ActiveTickerRouteArgs) return false;
    return entity == other.entity && key == other.key;
  }

  @override
  int get hashCode => entity.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i3.AddTickerPage]
class AddTickerRoute extends _i9.PageRouteInfo<void> {
  const AddTickerRoute({List<_i9.PageRouteInfo>? children})
      : super(AddTickerRoute.name, initialChildren: children);

  static const String name = 'AddTickerRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i3.AddTickerPage();
    },
  );
}

/// generated route for
/// [_i4.AuthPage]
class AuthRoute extends _i9.PageRouteInfo<void> {
  const AuthRoute({List<_i9.PageRouteInfo>? children})
      : super(AuthRoute.name, initialChildren: children);

  static const String name = 'AuthRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i4.AuthPage();
    },
  );
}

/// generated route for
/// [_i5.HomePage]
class HomeRoute extends _i9.PageRouteInfo<void> {
  const HomeRoute({List<_i9.PageRouteInfo>? children})
      : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i5.HomePage();
    },
  );
}

/// generated route for
/// [_i6.LoginPage]
class LoginRoute extends _i9.PageRouteInfo<void> {
  const LoginRoute({List<_i9.PageRouteInfo>? children})
      : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i6.LoginPage();
    },
  );
}

/// generated route for
/// [_i7.SplashScreen]
class SplashRoute extends _i9.PageRouteInfo<void> {
  const SplashRoute({List<_i9.PageRouteInfo>? children})
      : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i7.SplashScreen();
    },
  );
}

/// generated route for
/// [_i8.WelcomePage]
class WelcomeRoute extends _i9.PageRouteInfo<void> {
  const WelcomeRoute({List<_i9.PageRouteInfo>? children})
      : super(WelcomeRoute.name, initialChildren: children);

  static const String name = 'WelcomeRoute';

  static _i9.PageInfo page = _i9.PageInfo(
    name,
    builder: (data) {
      return const _i8.WelcomePage();
    },
  );
}
