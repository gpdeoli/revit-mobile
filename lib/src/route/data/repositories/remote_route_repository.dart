import 'package:revit_mobile/infrastructure/network/request_exception.dart';
import 'package:revit_mobile/src/route/data/datasources/route_service.dart';
import 'package:revit_mobile/src/route/data/models/created_route_response.dart';
import 'package:revit_mobile/src/maps/domain/inputs/route_invite_filters.dart';
import 'package:revit_mobile/src/route/domain/errors/create_route_error.dart';
import 'package:revit_mobile/src/route/domain/inputs/create_route_data.dart';
import 'package:revit_mobile/src/route/domain/repositories/route_repository.dart';
import 'package:revit_mobile/src/route/domain/route_invite_friend.dart';
import 'package:revit_mobile/src/route/domain/route_invite_user.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoteRouteRepository implements RouteRepository {
  const RemoteRouteRepository(this._routeService);

  final RouteService _routeService;

  @override
  Future<Result<List<RouteInviteUser>, void>> fetchInviteUsers(
    RouteInviteFilters filters,
  ) async {
    try {
      final users = await _routeService.fetchInviteUsers(filters);
      return Result.success(users);
    } catch (_) {
      return Result.failure(null);
    }
  }

  @override
  Future<Result<CreatedRouteResponse, CreateRouteError>> createRoute(
    CreateRouteData data,
  ) async {
    try {
      final response = await _routeService.createRoute(data);
      return Result.success(response);
    } on RequestException catch (_) {
      return Result.failure(CreateRouteError.serverError);
    } catch (_) {
      return Result.failure(CreateRouteError.unknown);
    }
  }

  @override
  Future<Result<List<RouteInviteFriend>, void>> fetchFriends() async {
    try {
      final friends = await _routeService.fetchFriends();
      return Result.success(friends);
    } catch (_) {
      return Result.failure(null);
    }
  }
}
