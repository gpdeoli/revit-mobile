import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/src/auth/presentation/login/login_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.login,
    routes: [
      GoRoute(path: Routes.login, builder: (context, state) => LoginPage()),
    ],
  );
}
