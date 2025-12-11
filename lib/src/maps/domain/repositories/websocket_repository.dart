import 'dart:async';

import 'package:revit_mobile/src/maps/domain/route_invite.dart';
import 'package:revit_mobile/src/maps/domain/start_route_received.dart';
import 'package:revit_mobile/src/maps/domain/user_location.dart';

abstract class WebSocketRepository {
  Stream<UserLocation> get userMovedStream;
  Stream<RouteInvite> get routeInviteStream;
  Stream<StartRouteReceived> get startRouteReceivedStream;
  Future<void> connect();
  Future<void> sendUserLocation(double lat, double lng);
  Future<void> sendLeaveRoute(double lat, double lng);
  Future<void> sendStartRoute(int routeId);
  Future<void> sendParticipantFinishRoute(double lat, double lng);
  bool get isConnected;
}
