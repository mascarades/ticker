// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../data/data_sources/ticker_fire_data_source.dart' as _i719;
import '../../data/repositorues/achievements_repositoy.dart' as _i759;
import '../../data/repositorues/auth_repository.dart' as _i675;
import '../../data/repositorues/ticker_repository.dart' as _i443;
import '../../domain/repositories/achievement_repository.dart' as _i816;
import '../../domain/repositories/auth_repository.dart' as _i1073;
import '../../domain/repositories/ticker_repositpry.dart' as _i948;
import '../../presentation/achievements/bloc/achievements_bloc.dart' as _i67;
import '../../presentation/auth/bloc/auth/auth_bloc.dart' as _i329;
import '../../presentation/auth/bloc/welcome_bloc/welcome_bloc.dart' as _i727;
import '../../presentation/home/cubit/home_cubit.dart' as _i288;
import '../../presentation/splash/cubit/splash_cubit.dart' as _i762;
import '../../presentation/tickers/cubit/add_ticker_cubit.dart' as _i909;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    await gh.singletonAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.singleton<_i59.FirebaseAuth>(() => registerModule.firebaseAuth);
    gh.singleton<_i974.FirebaseFirestore>(
        () => registerModule.firebaseFirestore);
    gh.lazySingleton<_i816.AchievementRepository>(
        () => _i759.AchievementsRepositoryImpl());
    gh.lazySingleton<_i719.TickerFireDataSource>(
        () => _i719.TickerFireDataSource(
              gh<_i974.FirebaseFirestore>(),
              gh<_i59.FirebaseAuth>(),
            ));
    gh.factory<_i67.AchievementsBloc>(() => _i67.AchievementsBloc(
        achievementRepository: gh<_i816.AchievementRepository>()));
    gh.lazySingleton<_i948.TickerRepository>(
        () => _i443.TickerRepositoryImpl(gh<_i719.TickerFireDataSource>()));
    gh.lazySingleton<_i1073.AuthRepository>(() => _i675.AuthRepositoryImpl());
    gh.factory<_i762.SplashCubit>(
        () => _i762.SplashCubit(gh<_i1073.AuthRepository>()));
    gh.factory<_i288.HomeCubit>(
        () => _i288.HomeCubit(gh<_i948.TickerRepository>()));
    gh.factory<_i909.AddTickerCubit>(
        () => _i909.AddTickerCubit(gh<_i948.TickerRepository>()));
    gh.factory<_i329.AuthBloc>(
        () => _i329.AuthBloc(authRepository: gh<_i1073.AuthRepository>()));
    gh.factory<_i727.WelcomeBloc>(
        () => _i727.WelcomeBloc(authRepository: gh<_i1073.AuthRepository>()));
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
