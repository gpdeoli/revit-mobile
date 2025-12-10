import 'package:revit_mobile/src/maps/domain/inputs/route_invite_filters.dart';
import 'package:revit_mobile/src/maps/domain/route_invite_user.dart';
import 'package:revit_mobile/src/utils/result.dart';

abstract class RouteInviteRepository {
  Future<Result<List<RouteInviteUser>, void>> fetchInviteUsers(
    RouteInviteFilters filters,
  );
}
