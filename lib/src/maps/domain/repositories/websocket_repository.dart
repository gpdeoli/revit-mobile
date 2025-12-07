import 'dart:async';

import 'package:revit_mobile/src/maps/domain/user_location.dart';

abstract class WebSocketRepository {
  Stream<UserLocation> get userMovedStream;
  Future<void> connect();
  Future<void> disconnect();
  Future<void> sendUserLocation(double lat, double lng);
  bool get isConnected;
}
