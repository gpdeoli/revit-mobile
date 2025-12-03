import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/src/auth/presentation/login/login_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/birthdate/register_birthdate_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/email/register_email_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/name/register_name_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/nickname/register_nickname_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/password/register_password_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/register_root_page.dart';
import 'package:revit_mobile/src/group/presentation/create_group/create_group_form_page.dart';
import 'package:revit_mobile/src/group/presentation/groups/groups_page.dart';
import 'package:revit_mobile/src/maps/presentation/maps_page.dart';
import 'package:revit_mobile/src/shared/widgets/base_layout.dart';
import 'package:revit_mobile/src/explore/explore_page_layout.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.login,
    redirect: _redirectIfNotAuthenticated,
    routes: [
      // login page
      GoRoute(path: Routes.login, builder: (context, state) => LoginPage()),

      // register page flux
      ShellRoute(
        builder: (_, _, child) => RegisterRootPage(child: child),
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

      ShellRoute(
        builder: (context, state, child) => BaseLayout(child: child),
        routes: [
          GoRoute(path: Routes.home, builder: (context, state) => MapsPage()),
          ShellRoute(
            builder: (context, state, child) => ExplorePageLayout(child: child),
            routes: [
              GoRoute(
                path: Routes.groups,
                builder: (context, state) => GroupsPage(),
              ),
            ],
          ),
          GoRoute(
            path: Routes.createGroup,
            builder: (context, state) => CreateGroupFormPage(),
          ),
        ],
      ),
    ],
  );

  static Future<String?> _redirectIfNotAuthenticated(
    BuildContext context,
    GoRouterState state,
  ) async {
    final container = ProviderScope.containerOf(context);
    final bool isAuthenticated = await container
        .read(secureStorageProvider)
        .isAuthenticated;

    final String requestedLocation = state.uri.path;
    const List<String> authPages = [
      Routes.login,
      Routes.registerEmail,
      Routes.registerName,
      Routes.registerBirthdate,
      Routes.registerNickname,
      Routes.registerPassword,
    ];

    if (!isAuthenticated && !authPages.contains(requestedLocation)) {
      return Routes.login;
    }

    if (isAuthenticated && authPages.contains(requestedLocation)) {
      return Routes.home;
    }
    return null;
  }
}
