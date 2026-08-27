import 'package:devthing/features/auth/repository/auth_repo.dart';
import 'package:devthing/features/screens/views/dashboard/models/weekly_activity_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'weekly_activity_controller.g.dart';

@Riverpod(keepAlive: true)
class WeeklyActivityController extends _$WeeklyActivityController {
  @override
  Future<List<WeeklyActivity>> build() => _fetch();

  Future<List<WeeklyActivity>> _fetch() async {
    final result = await ref.read(authRepoProvider).getMyWeeklyActivity();
    return result.match((failure) => throw failure, (data) => data);
  }

  Future<void> refresh() async {
    final result = await AsyncValue.guard(_fetch);
    if (!ref.mounted) return;
    state = result;
  }
}