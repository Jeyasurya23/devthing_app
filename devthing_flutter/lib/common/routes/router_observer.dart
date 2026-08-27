import 'package:flutter/material.dart';

class AppRouterObserver extends NavigatorObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    debugPrint(
      "PUSH   -> ${route.settings.name} (${route.settings.arguments})",
    );
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    debugPrint(
      "POP    -> ${route.settings.name}",
    );
    super.didPop(route, previousRoute);
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    debugPrint(
      "REPLACE -> ${oldRoute?.settings.name} -> ${newRoute?.settings.name}",
    );
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
  }

  @override
  void didRemove(Route route, Route? previousRoute) {
    debugPrint(
      "REMOVE -> ${route.settings.name}",
    );
    super.didRemove(route, previousRoute);
  }
}