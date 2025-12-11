import 'package:revit_mobile/src/maps/domain/inputs/route_invite_filters.dart';
import 'package:revit_mobile/src/route/data/models/created_route_response.dart';
import 'package:revit_mobile/src/route/domain/errors/create_route_error.dart';
import 'package:revit_mobile/src/route/domain/inputs/create_route_data.dart';
import 'package:revit_mobile/src/route/domain/route_invite_friend.dart';
import 'package:revit_mobile/src/route/domain/route_invite_user.dart';
import 'package:revit_mobile/src/utils/result.dart';

abstract class RouteRepository {
  Future<Result<List<RouteInviteUser>, void>> fetchInviteUsers(
    RouteInviteFilters filters,
  );

  Future<Result<CreatedRouteResponse, CreateRouteError>> createRoute(
    CreateRouteData data,
  );

  Future<Result<List<RouteInviteFriend>, void>> fetchFriends();
}
