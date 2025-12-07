import 'dart:async';

import 'package:revit_mobile/src/maps/data/datasources/websocket_service.dart';
import 'package:revit_mobile/src/maps/domain/repositories/websocket_repository.dart';
import 'package:revit_mobile/src/maps/domain/user_location.dart';

class RemoteWebSocketRepository implements WebSocketRepository {
  RemoteWebSocketRepository(this._webSocketService);

  final WebSocketService _webSocketService;

  @override
  Stream<UserLocation> get userMovedStream => _webSocketService.userMovedStream;

  @override
  bool get isConnected => _webSocketService.isConnected;

  @override
  Future<void> connect() async {
    await _webSocketService.connect();
  }

  @override
  Future<void> disconnect() async {
    await _webSocketService.disconnect();
  }

  @override
  Future<void> sendUserLocation(double lat, double lng) async {
    await _webSocketService.sendUserLocation(lat, lng);
  }
}
