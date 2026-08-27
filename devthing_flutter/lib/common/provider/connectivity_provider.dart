import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final connectivityNotifierProvider =
    NotifierProvider<ConnectivityNotifier, bool>(ConnectivityNotifier.new);

class ConnectivityNotifier extends Notifier<bool> {
  StreamSubscription? _subscription;

  @override
  bool build() {
    _init();
    ref.onDispose(() => _subscription?.cancel());
    return true;
  }

  Future<void> _init() async {
    final result = await Connectivity().checkConnectivity();
    state = result.any((r) => r != ConnectivityResult.none);

    _subscription = Connectivity().onConnectivityChanged.listen((results) {
      state = results.any((r) => r != ConnectivityResult.none);
    });
  }

  Future<void> retry() async {
    final result = await Connectivity().checkConnectivity();
    state = result.any((r) => r != ConnectivityResult.none);
  }
}