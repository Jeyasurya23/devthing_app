import 'package:devthing/features/auth/model/user_model.dart';
import 'package:devthing/features/auth/repository/auth_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'viewed_user.g.dart';

@riverpod
class ViewedUser extends _$ViewedUser {
  @override
  Future<User?> build(int userId) async {
    final result = await ref.read(authRepoProvider).getUserById(userId);
    return result.fold((failure) => null, (user) => user);
  }
}