import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/src/auth/presentation/login/login_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/birthdate/register_birthdate_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/email/register_email_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/name/register_name_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/nickname/register_nickname_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/password/register_password_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/register_root_page.dart';
import 'package:revit_mobile/src/home/presentation/home_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.login,
    routes: [
      // login page
      GoRoute(path: Routes.login, builder: (context, state) => LoginPage()),

      // register page flux
      ShellRoute(
        builder: (_, _, child) =>
            ProviderScope(child: RegisterRootPage(child: child)),
        routes: [
          GoRoute(
            path: Routes.registerName,
            builder: (context, state) => RegisterNamePage(),
          ),
          GoRoute(
            path: Routes.registerNickname,
            builder: (context, state) => RegisterNicknamePage(),
          ),
          GoRoute(
            path: Routes.registerEmail,
            builder: (context, state) => RegisterEmailPage(),
          ),
          GoRoute(
            path: Routes.registerBirthdate,
            builder: (context, state) => RegisterBirthdatePage(),
          ),
          GoRoute(
            path: Routes.registerPassword,
            builder: (context, state) => RegisterPasswordPage(),
          ),
        ],
      ),

      GoRoute(path: Routes.home, builder: (context, state) => HomePage()),
    ],
  );
}
