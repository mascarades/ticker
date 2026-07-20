import 'package:custom_library/domain/entities/achievements/achievement_short_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'achievements_state.freezed.dart';

@freezed
sealed class AchievementsState with _$AchievementsState {
  const AchievementsState._();

  const factory AchievementsState.loading({
    @Default([]) List<AchievementShortEntity> achievements,
  }) = AchievementsLoading;

  const factory AchievementsState.refreshing({
    @Default([]) List<AchievementShortEntity> achievements,
  }) = AchievementsRefreshing;

  const factory AchievementsState.loaded({
    @Default([]) List<AchievementShortEntity> achievements,
  }) = AchievementsLoaded;

  const factory AchievementsState.error({
    required String message,
    @Default([]) List<AchievementShortEntity> achievements,
  }) = AchievementsError;

  bool get isFirstLoading => this is AchievementsLoading && achievements.isEmpty;
  bool get hasInitError => this is AchievementsError && achievements.isEmpty;
}
