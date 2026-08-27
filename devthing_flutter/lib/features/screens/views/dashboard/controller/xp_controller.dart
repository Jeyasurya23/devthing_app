import 'package:devthing/features/auth/repository/auth_repo.dart';
import 'package:devthing/features/screens/views/dashboard/models/xp_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'xp_controller.g.dart';

@Riverpod(keepAlive: true)
class XpController extends _$XpController {
  @override
  Future<XpModel?> build() => _fetch();

  Future<XpModel?> _fetch() async {
    final result = await ref.read(authRepoProvider).getMyXp();
    return result.match(
      (failure) => null,
      (data) => data,
    );
  }

  Future<void> refresh() async {
    final result = await AsyncValue.guard(_fetch);
    if (!ref.mounted) return;
    state = result;
  }
}