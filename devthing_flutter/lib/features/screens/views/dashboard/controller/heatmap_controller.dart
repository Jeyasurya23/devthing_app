import 'package:devthing/features/auth/repository/auth_repo.dart';
import 'package:devthing/features/screens/views/dashboard/models/heatmap_day_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'heatmap_controller.g.dart';

@Riverpod(keepAlive: true)
class HeatmapController extends _$HeatmapController {
  @override
  Future<List<HeatmapDayModel>> build() {
    final now = DateTime.now();
    return _fetch(now.year, now.month);
  }

  Future<List<HeatmapDayModel>> _fetch(int year, int month) async {
    final result = await ref.read(authRepoProvider).getMyHeatmap(year: year, month: month);
    return result.match((failure) => throw failure, (data) => data);
  }

  Future<void> refresh() async {
    final now = DateTime.now();
    final result = await AsyncValue.guard(() => _fetch(now.year, now.month));
    if (!ref.mounted) return;
    state = result;
  }
}