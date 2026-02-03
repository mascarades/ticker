import 'package:custom_library/core/utils/result.dart';
import 'package:custom_library/domain/entities/achievements/achievement_short_entity.dart';

abstract class AchievementRepository {
  Future<ResultOrF<List<AchievementShortEntity>>> getAchievementsShorts({int page = 0, int limit = 10});
}
