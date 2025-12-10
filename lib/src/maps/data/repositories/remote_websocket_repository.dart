import 'dart:async';

import 'package:revit_mobile/src/maps/data/datasources/websocket_service.dart';
import 'package:revit_mobile/src/maps/domain/repositories/websocket_repository.dart';
import 'package:revit_mobile/src/maps/domain/user_location.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoteWebSocketRepository implements WebSocketRepository {
  RemoteWebSocketRepository(this._webSocketService);

  final WebSocketService _webSocketService;

  @override
  Stream<UserLocation> get userMovedStream => _webSocketService.userMovedStream;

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
  Future<void> disconnect() async {
    await _webSocketService.disconnect();
  }

  @override
  Future<void> sendUserLocation(double lat, double lng) async {
    try {
      await _webSocketService.sendUserLocation(lat, lng);
    } catch (e) {
      print("error on sendUserLocation: $e");
    }
  }
}
