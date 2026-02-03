import 'package:custom_library/domain/repositories/achievement_repository.dart';
import 'package:custom_library/presentation/achievements/bloc/achievements_event.dart';
import 'package:custom_library/presentation/achievements/bloc/achievements_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AchievementsBloc extends Bloc<AchievementsEvent, AchievementsState> {
  AchievementsBloc({required AchievementRepository achievementRepository})
      : _achievementRepository = achievementRepository,
        super(AchievementsState.loading()) {
    on<LoadAchievementsEvent>(_onLoadAchievementsEvent);
    on<RefreshAchievementsEvent>(_onRefreshAchievementsEvent);
  }

  final AchievementRepository _achievementRepository;

  static const _limit = 10;

  Future<void> _onLoadAchievementsEvent(
    LoadAchievementsEvent event,
    Emitter<AchievementsState> emit,
  ) async {
    emit(AchievementsState.loading(achievements: state.achievements));

    final achievements = await _achievementRepository.getAchievementsShorts(
      page: event.page,
      limit: _limit,
    );

    achievements.when(
      failure: (_) => emit(
        AchievementsState.error(
          achievements: state.achievements,
          message: 'Ошибка подгрузки достижений',
        ),
      ),
      success: (achievements) => emit(
        AchievementsState.loaded(achievements: [...state.achievements, ...achievements]),
      ),
    );
  }

  Future<void> _onRefreshAchievementsEvent(
    RefreshAchievementsEvent event,
    Emitter<AchievementsState> emit,
  ) async {
    emit(AchievementsState.refreshing(achievements: state.achievements));

    final achievements = await _achievementRepository.getAchievementsShorts(
      page: 0,
      limit: _limit,
    );

    achievements.when(
      success: (achievements) => emit(
        AchievementsState.loaded(achievements: achievements),
      ),
      failure: (_) => emit(
        AchievementsState.error(
          achievements: state.achievements,
          message: 'Ошибка подгрузки достижений',
        ),
      ),
    );
  }
}
