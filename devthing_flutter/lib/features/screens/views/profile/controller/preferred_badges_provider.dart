import 'package:devthing/common/provider/auth.dart';
import 'package:devthing/common/provider/current_user.dart';
import 'package:devthing/features/auth/repository/auth_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'preferred_badges_provider.g.dart';

const int maxFeaturedBadges = 5;

@Riverpod(keepAlive: true)
class PreferredBadges extends _$PreferredBadges {
  @override
  Future<List<String>> build() async {
    final user = ref.watch(currentUserProvider);
    return user?.pinnedBadges ?? [];
  }

  Future<void> addBadge(String code) async {
    final current = state.value ?? [];
    if (current.contains(code) || current.length >= maxFeaturedBadges) return;
    final updated = [...current, code];
    state = AsyncData(updated);
    await _syncToServer(updated);
  }

  Future<void> removeBadge(String code) async {
    final current = state.value ?? [];
    final updated = current.where((c) => c != code).toList();
    state = AsyncData(updated);
    await _syncToServer(updated);
  }

  Future<void> reorder(List<String> newOrder) async {
    final trimmed = newOrder.take(maxFeaturedBadges).toList();
    state = AsyncData(trimmed);
    await _syncToServer(trimmed);
  }

  Future<void> _syncToServer(List<String> codes) async {
    await ref.read(authRepoProvider).updatePinnedBadges(codes);
    await ref.read(currentAuthProvider.notifier).fetchUser();
  }
}