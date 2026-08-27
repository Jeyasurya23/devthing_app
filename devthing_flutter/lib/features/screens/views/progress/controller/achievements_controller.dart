import 'package:devthing/common/provider/current_user.dart';
import 'package:devthing/features/screens/views/progress/models/achievement_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'achievements_controller.g.dart';

@Riverpod(keepAlive: true)
class AchievementsController extends _$AchievementsController {
  @override
  Future<List<AchievementModel>> build() async {
    final user = ref.watch(currentUserProvider);
    return user?.achievements ?? [];
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}