import 'package:revit_mobile/src/maps/domain/inputs/route_invite_filters.dart';
import 'package:revit_mobile/src/maps/domain/place.dart';
import 'package:revit_mobile/src/maps/domain/route_invite.dart';
import 'package:revit_mobile/src/route/domain/route_invite_friend.dart';
import 'package:revit_mobile/src/route/domain/route_invite_user.dart';
import 'package:revit_mobile/src/maps/domain/route_path.dart';
import 'package:revit_mobile/src/maps/domain/user_location.dart';

class MapState {
  final String placeQuery;
  final List<Place> suggestions;
  final Place? selectedPlace;
  final RoutePath? currentRoute;
  final bool isLoadingRoute;
  final bool followUser;
  final bool ignoreCameraMove;
  final String? errorGettingRoute;
  final String? errorSearchingPlaces;
  final String? errorWebSocketConnection;
  final Map<int, UserLocation> nearbyUsers;
  final List<RouteInviteUser> routeInviteUsers;
  final RouteInviteFilters routeInviteFilters;
  final bool isLoadingRouteInviteUsers;
  final bool isLoadingMoreRouteInviteUsers;
  final bool hasMoreRouteInviteUsers;
  final Set<int> selectedRouteInviteUserIds;
  final List<RouteInviteFriend> routeInviteFriends;
  final bool isLoadingRouteInviteFriends;
  final Set<int> selectedRouteInviteFriendIds;
  final RouteInvite? currentRouteInvite;

  MapState({
    required this.placeQuery,
    required this.suggestions,
    required this.selectedPlace,
    required this.currentRoute,
    required this.isLoadingRoute,
    required this.followUser,
    required this.ignoreCameraMove,
    required this.errorGettingRoute,
    required this.errorSearchingPlaces,
    required this.errorWebSocketConnection,
    required this.nearbyUsers,
    required this.routeInviteUsers,
    required this.routeInviteFilters,
    required this.isLoadingRouteInviteUsers,
    required this.isLoadingMoreRouteInviteUsers,
    required this.hasMoreRouteInviteUsers,
    required this.selectedRouteInviteUserIds,
    required this.routeInviteFriends,
    required this.isLoadingRouteInviteFriends,
    required this.selectedRouteInviteFriendIds,
    this.currentRouteInvite,
  });

  factory MapState.initial() => MapState(
    placeQuery: '',
    suggestions: [],
    selectedPlace: null,
    currentRoute: null,
    isLoadingRoute: false,
    followUser: true,
    ignoreCameraMove: false,
    errorGettingRoute: null,
    errorSearchingPlaces: null,
    errorWebSocketConnection: null,
    nearbyUsers: {},
    routeInviteUsers: [],
    routeInviteFilters: const RouteInviteFilters(),
    isLoadingRouteInviteUsers: false,
    isLoadingMoreRouteInviteUsers: false,
    hasMoreRouteInviteUsers: true,
    selectedRouteInviteUserIds: {},
    routeInviteFriends: [],
    isLoadingRouteInviteFriends: false,
    selectedRouteInviteFriendIds: {},
    currentRouteInvite: null,
  );

  MapState copyWith({
    String? placeQuery,
    List<Place>? suggestions,
    Place? selectedPlace,
    RoutePath? currentRoute,
    bool? isLoadingRoute,
    bool? followUser,
    bool? ignoreCameraMove,
    String? errorGettingRoute,
    String? errorSearchingPlaces,
    String? errorWebSocketConnection,
    Map<int, UserLocation>? nearbyUsers,
    List<RouteInviteUser>? routeInviteUsers,
    RouteInviteFilters? routeInviteFilters,
    bool? isLoadingRouteInviteUsers,
    bool? isLoadingMoreRouteInviteUsers,
    bool? hasMoreRouteInviteUsers,
    Set<int>? selectedRouteInviteUserIds,
    List<RouteInviteFriend>? routeInviteFriends,
    bool? isLoadingRouteInviteFriends,
    Set<int>? selectedRouteInviteFriendIds,
    RouteInvite? currentRouteInvite,
  }) {
    return MapState(
      placeQuery: placeQuery ?? this.placeQuery,
      suggestions: suggestions ?? this.suggestions,
      selectedPlace: selectedPlace ?? this.selectedPlace,
      currentRoute: currentRoute ?? this.currentRoute,
      isLoadingRoute: isLoadingRoute ?? this.isLoadingRoute,
      followUser: followUser ?? this.followUser,
      ignoreCameraMove: ignoreCameraMove ?? this.ignoreCameraMove,
      errorGettingRoute: errorGettingRoute ?? this.errorGettingRoute,
      errorSearchingPlaces: errorSearchingPlaces ?? this.errorSearchingPlaces,
      errorWebSocketConnection:
          errorWebSocketConnection ?? this.errorWebSocketConnection,
      nearbyUsers: nearbyUsers ?? this.nearbyUsers,
      routeInviteUsers: routeInviteUsers ?? this.routeInviteUsers,
      routeInviteFilters: routeInviteFilters ?? this.routeInviteFilters,
      isLoadingRouteInviteUsers:
          isLoadingRouteInviteUsers ?? this.isLoadingRouteInviteUsers,
      isLoadingMoreRouteInviteUsers:
          isLoadingMoreRouteInviteUsers ?? this.isLoadingMoreRouteInviteUsers,
      hasMoreRouteInviteUsers:
          hasMoreRouteInviteUsers ?? this.hasMoreRouteInviteUsers,
      selectedRouteInviteUserIds:
          selectedRouteInviteUserIds ?? this.selectedRouteInviteUserIds,
      routeInviteFriends: routeInviteFriends ?? this.routeInviteFriends,
      isLoadingRouteInviteFriends:
          isLoadingRouteInviteFriends ?? this.isLoadingRouteInviteFriends,
      selectedRouteInviteFriendIds:
          selectedRouteInviteFriendIds ?? this.selectedRouteInviteFriendIds,
      currentRouteInvite: currentRouteInvite ?? this.currentRouteInvite,
    );
  }
}
