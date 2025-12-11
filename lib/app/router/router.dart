import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/src/auth/presentation/forgot_password/forgot_password_page.dart';
import 'package:revit_mobile/src/auth/presentation/login/login_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/birthdate/register_birthdate_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/email/register_email_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/name/register_name_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/nickname/register_nickname_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/password/register_password_page.dart';
import 'package:revit_mobile/src/auth/presentation/register/register_root_page.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/group/presentation/create_group/create_group_form_page.dart';
import 'package:revit_mobile/src/group/presentation/group_details/group_details_page.dart';
import 'package:revit_mobile/src/group/presentation/groups/groups_page.dart';
import 'package:revit_mobile/src/group/presentation/members/members_page.dart';
import 'package:revit_mobile/src/maps/domain/route_creation_result.dart';
import 'package:revit_mobile/src/maps/presentation/maps_page.dart';
import 'package:revit_mobile/src/route/presentation/route_preview/route_preview_page.dart';
import 'package:revit_mobile/src/shared/widgets/base_layout.dart';
import 'package:revit_mobile/src/explore/explore_page_layout.dart';
import 'package:revit_mobile/src/event/presentation/events/events_page.dart';
import 'package:revit_mobile/src/event/presentation/create_event/create_event_form_page.dart';
import 'package:revit_mobile/src/event/presentation/event_details/event_details_page.dart';
import 'package:revit_mobile/src/event/presentation/event_subscribers/event_subscribers_page.dart';
import 'package:revit_mobile/src/event/domain/event.dart';
import 'package:revit_mobile/src/notification/presentation/notifications_page.dart';
import 'package:revit_mobile/src/profile/presentation/profile_page.dart';
import 'package:revit_mobile/src/user/presentation/search_users/search_users_page.dart';
import 'package:revit_mobile/src/user/presentation/user_details/user_details_page.dart';
import 'package:revit_mobile/src/vehicle/presentation/create_vehicle/create_vehicle_form_page.dart';
import 'package:revit_mobile/src/vehicle/presentation/vehicle_details/vehicle_details_page.dart';
import 'package:revit_mobile/src/vehicle/presentation/vehicles_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    redirect: _redirectIfNotAuthenticated,
    routes: [
      // login page
      GoRoute(
        name: Routes.login,
        path: '/login',
        builder: (context, state) => LoginPage(),
      ),

      // forgot password page
      GoRoute(
        name: Routes.forgotPassword,
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordPage(),
      ),

      // register page flux
      ShellRoute(
        builder: (_, _, child) => RegisterRootPage(child: child),
        routes: [
          GoRoute(
            name: Routes.registerName,
            path: '/name',
            builder: (context, state) => RegisterNamePage(),
          ),
          GoRoute(
            name: Routes.registerNickname,
            path: '/nickname',
            builder: (context, state) => RegisterNicknamePage(),
          ),
          GoRoute(
            name: Routes.registerEmail,
            path: '/email',
            builder: (context, state) => RegisterEmailPage(),
          ),
          GoRoute(
            name: Routes.registerBirthdate,
            path: '/birthdate',
            builder: (context, state) => RegisterBirthdatePage(),
          ),
          GoRoute(
            name: Routes.registerPassword,
            path: '/password',
            builder: (context, state) => RegisterPasswordPage(),
          ),
        ],
      ),

      ShellRoute(
        builder: (context, state, child) => BaseLayout(child: child),
        routes: [
          GoRoute(
            name: Routes.maps,
            path: '/',
            builder: (context, state) => MapsPage(),
          ),
          GoRoute(
            name: Routes.routePreview,
            path: '/route/preview',
            builder: (context, state) {
              final routeCreationResult = state.extra as RouteCreationResult;
              return RoutePreviewPage(
                routePath: routeCreationResult.routePath,
                routeId: routeCreationResult.routeId,
                isGuest: routeCreationResult.isGuest,
              );
            },
          ),
          ShellRoute(
            builder: (context, state, child) => ExplorePageLayout(child: child),
            routes: [
              GoRoute(
                name: Routes.groups,
                path: '/groups',
                builder: (context, state) => GroupsPage(),
              ),
              GoRoute(
                name: Routes.events,
                path: '/events',
                builder: (context, state) => EventsPage(),
              ),
            ],
          ),
          GoRoute(
            name: Routes.createGroup,
            path: '/group/create',
            builder: (context, state) => CreateGroupFormPage(),
          ),
          GoRoute(
            name: Routes.createEvent,
            path: '/event/create',
            builder: (context, state) => CreateEventFormPage(),
          ),
          GoRoute(
            name: Routes.eventDetails,
            path: '/event/:eventId',
            builder: (context, state) {
              final event = state.extra as Event;
              return EventDetailsPage(event: event);
            },
          ),
          GoRoute(
            name: Routes.eventSubscribers,
            path: '/event/:eventId/subscribers',
            builder: (context, state) {
              final eventId = state.pathParameters['eventId'] ?? '0';
              final currentUserRole = state.extra as MemberType?;
              return EventSubscribersPage(
                eventId: int.parse(eventId),
                currentUserRole: currentUserRole,
              );
            },
          ),
          GoRoute(
            name: Routes.groupDetails,
            path: '/group/:groupId',
            builder: (context, state) {
              final groupId = state.pathParameters['groupId'] ?? '0';
              return GroupDetailsPage(groupId: int.parse(groupId));
            },
          ),
          GoRoute(
            name: Routes.groupMembers,
            path: '/group/:groupId/members',
            builder: (context, state) {
              final groupId = state.pathParameters['groupId'] ?? '0';
              final currentUserRole = state.extra as MemberType?;
              return MembersPage(
                groupId: int.parse(groupId),
                currenteUserRole: currentUserRole,
              );
            },
          ),
          GoRoute(
            name: Routes.notifications,
            path: '/notifications',
            builder: (context, state) => const NotificationsPage(),
          ),
          GoRoute(
            name: Routes.profile,
            path: '/profile',
            builder: (context, state) => const ProfilePage(),
          ),
          GoRoute(
            name: Routes.vehicles,
            path: '/vehicles',
            builder: (context, state) => const VehiclesPage(),
          ),
          GoRoute(
            name: Routes.createVehicle,
            path: '/vehicle/create',
            builder: (context, state) => const CreateVehicleFormPage(),
          ),
          GoRoute(
            name: Routes.vehicleDetails,
            path: '/vehicle/:vehicleId',
            builder: (context, state) {
              final vehicleId = int.parse(
                state.pathParameters['vehicleId'] ?? '0',
              );
              return VehicleDetailsPage(vehicleId: vehicleId);
            },
          ),
          GoRoute(
            name: Routes.searchUsers,
            path: '/search-users',
            builder: (context, state) => const SearchUsersPage(),
          ),
          GoRoute(
            name: Routes.userDetails,
            path: '/user/:userId',
            builder: (context, state) {
              final userId = int.parse(state.pathParameters['userId'] ?? '0');
              return UserDetailsPage(userId: userId);
            },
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
      '/login',
      '/forgot-password',
      '/name',
      '/email',
      '/birthdate',
      '/nickname',
      '/password',
    ];

    if (!isAuthenticated && !authPages.contains(requestedLocation)) {
      return '/login';
    }

    if (isAuthenticated && authPages.contains(requestedLocation)) {
      return '/';
    }
    return null;
  }
}
