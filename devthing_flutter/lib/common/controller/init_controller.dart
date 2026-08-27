import 'package:devthing/common/provider/auth.dart';
import 'package:devthing/common/service/flutter_secure_storage_service.dart';
import 'package:devthing/features/auth/controller/auth_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'init_controller.g.dart';

@Riverpod(keepAlive: true)
InitController initController(Ref ref) => InitController(ref: ref);

class InitController {
  final Ref _ref;

  InitController({required this._ref});

  Future<void> init() async {

    final auth = await _ref
        .read(flutterSecureStorageServiceProvider)
        .getAuth();

    if (auth == null) {
      return;
    }

    _ref.read(currentAuthProvider.notifier).setAuth(auth);

    await _ref.read(authControllerProvider.notifier).me();
  }
}