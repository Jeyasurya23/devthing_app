import 'package:devthing/features/auth/model/user_model.dart';
import 'package:devthing/common/provider/auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'current_user.g.dart';

@Riverpod(keepAlive: true)
User? currentUser(Ref ref) {
  return ref.watch(currentAuthProvider)?.user;
}