// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'router.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $weddingInfoRoute,
  $breadMapRoute,
  $busInfoRoute,
  $guestBookRoute,
];

RouteBase get $weddingInfoRoute =>
    GoRouteData.$route(path: '/', factory: $WeddingInfoRoute._fromState);

mixin $WeddingInfoRoute on GoRouteData {
  static WeddingInfoRoute _fromState(GoRouterState state) =>
      const WeddingInfoRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $breadMapRoute =>
    GoRouteData.$route(path: '/bread-map', factory: $BreadMapRoute._fromState);

mixin $BreadMapRoute on GoRouteData {
  static BreadMapRoute _fromState(GoRouterState state) => const BreadMapRoute();

  @override
  String get location => GoRouteData.$location('/bread-map');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $busInfoRoute =>
    GoRouteData.$route(path: '/bus-info', factory: $BusInfoRoute._fromState);

mixin $BusInfoRoute on GoRouteData {
  static BusInfoRoute _fromState(GoRouterState state) => const BusInfoRoute();

  @override
  String get location => GoRouteData.$location('/bus-info');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $guestBookRoute => GoRouteData.$route(
  path: '/guest-book',
  factory: $GuestBookRoute._fromState,
);

mixin $GuestBookRoute on GoRouteData {
  static GuestBookRoute _fromState(GoRouterState state) =>
      const GuestBookRoute();

  @override
  String get location => GoRouteData.$location('/guest-book');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
