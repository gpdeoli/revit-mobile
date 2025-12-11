import 'dart:async';

import 'package:revit_mobile/src/maps/data/datasources/websocket_service.dart';
import 'package:revit_mobile/src/maps/domain/repositories/websocket_repository.dart';
import 'package:revit_mobile/src/maps/domain/route_invite.dart';
import 'package:revit_mobile/src/maps/domain/start_route_received.dart';
import 'package:revit_mobile/src/maps/domain/user_location.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoteWebSocketRepository implements WebSocketRepository {
  RemoteWebSocketRepository(this._webSocketService);

  final WebSocketService _webSocketService;

  @override
  Stream<UserLocation> get userMovedStream => _webSocketService.userMovedStream;

  @override
  Stream<RouteInvite> get routeInviteStream =>
      _webSocketService.routeInviteStream;

  @override
  Stream<StartRouteReceived> get startRouteReceivedStream =>
      _webSocketService.startRouteReceivedStream;

  @override
  bool get isConnected => _webSocketService.isConnected;

  @override
  Future<Result<void, void>> connect() async {
    try {
      await _webSocketService.connect();
      return Result.success(null);
    } catch (e) {
      print("error on connect: $e");
      return Result.failure(null);
    }
  }

  @override
  Future<void> sendUserLocation(double lat, double lng) async {
    try {
      await _webSocketService.sendUserLocation(lat, lng);
    } catch (e) {
      print("error on sendUserLocation: $e");
    }
  }

  @override
  Future<void> sendLeaveRoute(double lat, double lng) async {
    try {
      await _webSocketService.sendLeaveRoute(lat, lng);
    } catch (e) {
      print("error on sendLeaveRoute: $e");
    }
  }

  @override
  Future<void> sendStartRoute(int routeId) async {
    try {
      await _webSocketService.sendStartRoute(routeId);
    } catch (e) {
      print("error on sendStartRoute: $e");
    }
  }

  @override
  Future<void> sendParticipantFinishRoute(double lat, double lng) async {
    try {
      await _webSocketService.sendParticipantFinishRoute(lat, lng);
    } catch (e) {
      print("error on sendParticipantFinishRoute: $e");
    }
  }
}
