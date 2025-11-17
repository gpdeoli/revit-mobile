import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/main.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.home,
    routes: [
      GoRoute(path: Routes.home, builder: (context, state) => MyHomePage()),
    ],
  );
}
