class RouteAnnotation {
  final String path;
  final String name;

  /// If true, prevents the route from being added to the app_routes.g route list,
  /// as subroutes are included within other routes.
  final bool subRoute;

  const RouteAnnotation({
    required this.path,
    required this.name,
    this.subRoute = false,
  });
}
