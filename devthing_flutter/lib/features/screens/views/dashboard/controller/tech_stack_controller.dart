import 'package:devthing/features/auth/repository/auth_repo.dart';
import 'package:devthing/features/screens/views/dashboard/models/tech_stack_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'tech_stack_controller.g.dart';

@Riverpod(keepAlive: true)
class TechStackController extends _$TechStackController {
  @override
  Future<List<TechStackModel>> build() => _fetch();

  Future<List<TechStackModel>> _fetch() async {
    final result = await ref.read(authRepoProvider).getMyTechStacks();
    return result.match(
      (failure) => throw failure,
      (data) => data,
    );
  }

  Future<void> refresh() async {
    final result = await AsyncValue.guard(_fetch);
    if (!ref.mounted) return;
    state = result;
  }
}