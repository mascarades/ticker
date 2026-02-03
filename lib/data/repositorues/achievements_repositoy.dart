import 'package:custom_library/core/utils/result.dart';
import 'package:custom_library/domain/entities/achievements/achievement_short_entity.dart';
import 'package:custom_library/domain/repositories/achievement_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AchievementRepository)
class AchievementsRepositoryImpl implements AchievementRepository {
  @override
  Future<ResultOrF<List<AchievementShortEntity>>> getAchievementsShorts({int page = 0, int limit = 10}) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    return Future.value(
      Result.success(
        [
          AchievementShortEntity(name: 'Achievement 1', description: 'Description 1'),
          AchievementShortEntity(name: 'Achievement 2', description: 'Description 2'),
          AchievementShortEntity(name: 'Achievement 3', description: 'Description 3'),
          AchievementShortEntity(name: 'Achievement 4', description: 'Description 4'),
          AchievementShortEntity(name: 'Achievement 5', description: 'Description 5'),
          AchievementShortEntity(name: 'Achievement 6', description: 'Description 6'),
          AchievementShortEntity(name: 'Achievement 7', description: 'Description 7'),
          AchievementShortEntity(name: 'Achievement 8', description: 'Description 8'),
          AchievementShortEntity(name: 'Achievement 9', description: 'Description 9'),
          AchievementShortEntity(name: 'Achievement 10', description: 'Description 10'),
        ],
      ),
    );
  }
}
