import 'dart:async';
import 'dart:convert';

import 'package:revit_mobile/src/auth/data/datasources/auth_service.dart';
import 'package:revit_mobile/src/maps/data/models/put_user_location_event.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:revit_mobile/src/maps/domain/user_location.dart';
import 'package:revit_mobile/src/shared/datasource/secure_storage.dart';

class WebSocketService {
  WebSocketService(this._secureStorage, this._authService, this._wsHost);

  final SecureStorage _secureStorage;
  final AuthService _authService;
  final String _wsHost;

  bool _isConnectionRetry = false;
  WebSocketChannel? _channel;
  StreamSubscription? _subscription;

  final _userMovedController = StreamController<UserLocation>.broadcast();
  Stream<UserLocation> get userMovedStream => _userMovedController.stream;

  bool get isConnected => _channel != null && _channel?.closeCode == null;

  Future<void> connect() async {
    if (_channel != null) {
      return;
    }

    final accessToken = await _secureStorage.getAccessToken();
    if (accessToken == null) {
      throw Exception('No access token available');
    }

    final uri = Uri.parse(_wsHost);
    final wsScheme = uri.scheme == 'https' ? 'wss' : 'ws';
    final wsPath = uri.path.endsWith('/ws') ? uri.path : '${uri.path}/ws';

    final wsUri = Uri(
      scheme: wsScheme,
      host: uri.host,
      port: uri.port,
      path: wsPath,
    );

    final headers = {'Authorization': 'Bearer $accessToken'};
    _channel = IOWebSocketChannel.connect(wsUri, headers: headers);

    _listenChannel();

    if (_isConnectionRetry) print("Connection retry established");
    _isConnectionRetry = false;
  }

  void _listenChannel() {
    _subscription = _channel?.stream.listen(
      _handleMessage,
      onError: _handleWebSocketError,
      onDone: () {
        _channel = null;
        if (!_isConnectionRetry) {
          connect();
        }
      },
      cancelOnError: false,
    );
  }

  void _handleMessage(dynamic message) {
    try {
      final data = jsonDecode(message as String) as Map<String, dynamic>;
      final event = data['event'] as String?;
      final payload = data['payload'] as Map<String, dynamic>?;

      _handleEvent(event, payload);
    } catch (e) {
      print("error on handleMessage: $e");
    }
  }

  void _handleEvent(String? event, Map<String, dynamic>? payload) {
    switch (event) {
      case 'user-moved':
        if (payload == null) return;
        final userLocation = UserLocation.fromJson(payload);
        _userMovedController.add(userLocation);
        break;
      default:
        break;
    }
  }

  Future<void> sendUserLocation(double lat, double lng) async {
    if (!isConnected) {
      print("WebSocket not connected when sending user location");
      return;
    }

    final message = jsonEncode(
      PutUserLocationEvent.toJsonPayload(lat: lat, long: lng),
    );

    _channel?.sink.add(message);
  }

  Future<void> _handleWebSocketError(dynamic error) async {
    if (error.toString().contains('401')) {
      await _attemptRefreshAndReconnect();
    } else {
      _userMovedController.addError(error);
    }
  }

  Future<void> _attemptRefreshAndReconnect() async {
    if (_isConnectionRetry) return;
    _isConnectionRetry = true;
    try {
      final newToken = await _secureStorage.getRefreshToken();
      await _disconnect();
      if (newToken == null) return;
      final tokens = await _authService.refreshTokens(newToken);
      await _secureStorage.writeTokens(tokens.accessToken, tokens.refreshToken);
      await connect();
    } catch (e) {
      await _disconnect();
    }
  }

  Future<void> _disconnect() async {
    await _subscription?.cancel();
    _subscription = null;

    await _channel?.sink.close();
    _channel = null;
  }
}
