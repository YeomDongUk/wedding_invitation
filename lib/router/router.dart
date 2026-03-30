import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/widgets.dart';
import 'package:wedding_invitation/feature/bread_map/bread_map_view.dart';
import 'package:wedding_invitation/feature/wedding_info/wedding_info_view.dart';

part 'router.g.dart';

final router = GoRouter(
  routes: $appRoutes,
);

@TypedGoRoute<WeddingInfoRoute>(path: '/')
class WeddingInfoRoute extends GoRouteData with $WeddingInfoRoute {
  const WeddingInfoRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return const NoTransitionPage(child: WeddingInfoView());
  }
}

@TypedGoRoute<BreadMapRoute>(path: '/bread-map')
class BreadMapRoute extends GoRouteData with $BreadMapRoute {
  const BreadMapRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return const NoTransitionPage(child: BreadMapView());
  }
}
