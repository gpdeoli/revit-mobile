import 'package:revit_mobile/src/maps/data/datasources/route_invite_service.dart';
import 'package:revit_mobile/src/maps/domain/inputs/route_invite_filters.dart';
import 'package:revit_mobile/src/maps/domain/repositories/route_invite_repository.dart';
import 'package:revit_mobile/src/maps/domain/route_invite_user.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoteRouteInviteRepository implements RouteInviteRepository {
  const RemoteRouteInviteRepository(this._routeInviteService);

  final RouteInviteService _routeInviteService;

  @override
  Future<Result<List<RouteInviteUser>, void>> fetchInviteUsers(
    RouteInviteFilters filters,
  ) async {
    try {
      final users = await _routeInviteService.fetchInviteUsers(filters);
      return Result.success(users);
    } catch (_) {
      return Result.failure(null);
    }
  }
}
