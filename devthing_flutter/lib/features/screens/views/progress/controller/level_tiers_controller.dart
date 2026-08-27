import 'package:devthing/common/provider/dio.dart';
import 'package:devthing/features/screens/views/progress/models/level_tier_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'level_tiers_controller.g.dart';

@Riverpod(keepAlive: true)
class LevelTiersController extends _$LevelTiersController {
  @override
  Future<List<LevelTierModel>> build() async {
    final dio = ref.read(dioProvider);
    final res = await dio.get('/api/levels/tiers');
    return (res.data as List)
        .map((e) => LevelTierModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}