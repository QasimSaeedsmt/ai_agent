import 'package:flutter/material.dart';

/// Observer to monitor navigation events.
/// Can be used to log, track analytics, or trigger side effects.
class AppRouteObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);

    final routeName = route.settings.name ?? route.runtimeType.toString();
    final previousRouteName = previousRoute?.settings.name ?? previousRoute?.runtimeType.toString();

    debugPrint('Route pushed: $routeName');
    debugPrint('From route: $previousRouteName');

    // Example: Analytics tracking when a new screen is pushed
    /*
    AnalyticsService.trackScreenView(routeName);
    */

    // Additional custom logic here...
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);

    final routeName = route.settings.name ?? route.runtimeType.toString();
    final previousRouteName = previousRoute?.settings.name ?? previousRoute?.runtimeType.toString();

    debugPrint('Route popped: $routeName');
    debugPrint('Back to route: $previousRouteName');

    // Example: Track when user navigates back
    /*
    AnalyticsService.trackScreenView(previousRouteName ?? 'Unknown');
    */

    // Additional custom logic here...
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);

    final newRouteName = newRoute?.settings.name ?? newRoute?.runtimeType.toString();
    final oldRouteName = oldRoute?.settings.name ?? oldRoute?.runtimeType.toString();

    debugPrint('Route replaced: $oldRouteName with $newRouteName');

    // Example: Analytics or state update on route replacement
    /*
    AnalyticsService.trackScreenView(newRouteName ?? 'Unknown');
    */

    // Additional custom logic here...
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);

    final removedRouteName = route.settings.name ?? route.runtimeType.toString();
    final previousRouteName = previousRoute?.settings.name ?? previousRoute?.runtimeType.toString();

    debugPrint('Route removed: $removedRouteName');
    debugPrint('Previous route after removal: $previousRouteName');

    // Additional custom logic here...
  }
}
