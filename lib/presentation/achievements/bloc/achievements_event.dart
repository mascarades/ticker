abstract class AchievementsEvent {
  const AchievementsEvent();
}

class InitAchievementsEvent extends AchievementsEvent {
  const InitAchievementsEvent();
}

class RefreshAchievementsEvent extends AchievementsEvent {
  const RefreshAchievementsEvent();
}

class LoadAchievementsEvent extends AchievementsEvent {
  final int page;
  final int limit;

  const LoadAchievementsEvent({this.page = 0, this.limit = 10});
}
