import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:revit_mobile/src/maps/domain/user_location.dart';
import 'package:revit_mobile/src/shared/datasource/secure_storage.dart';

class WebSocketService {
  WebSocketService(this._secureStorage);

  final SecureStorage _secureStorage;
  WebSocketChannel? _channel;
  final _userMovedController = StreamController<UserLocation>.broadcast();

  Stream<UserLocation> get userMovedStream => _userMovedController.stream;

  bool get isConnected => _channel != null;

  Future<void> connect() async {
    if (_channel != null) {
      return;
    }

    final accessToken = await _secureStorage.getAccessToken();
    if (accessToken == null) {
      throw Exception('No access token available');
    }

    final serverHost = const String.fromEnvironment("SERVER_HOST");
    final uri = Uri.parse(serverHost);

    try {
      final wsScheme = uri.scheme == 'https' ? 'wss' : 'ws';
      final wsPath = uri.path.endsWith('/ws') ? uri.path : '${uri.path}/ws';

      final wsUri = Uri(
        scheme: wsScheme,
        host: uri.host,
        port: uri.port,
        path: wsPath,
      );

      final client = HttpClient();

      _channel = IOWebSocketChannel.connect(
        wsUri,
        customClient: client,
        protocols: [],
        headers: {'Authorization': 'Bearer $accessToken'},
      );

      _channel!.stream.listen(
        (message) {
          _handleMessage(message);
        },
        onError: (error) {
          _userMovedController.addError(error);
        },
        onDone: () {
          _channel = null;
        },
      );
    } catch (e) {
      _channel = null;
    }
  }

  void _handleMessage(dynamic message) {
    try {
      final data = jsonDecode(message as String) as Map<String, dynamic>;
      final event = data['event'] as String?;
      final payload = data['payload'] as Map<String, dynamic>?;

      if (event == 'user-moved' && payload != null) {
        final userLocation = UserLocation.fromJson(payload);
        _userMovedController.add(userLocation);
      }
    } catch (e) {
      // Ignore invalid messages
    }
  }

  Future<void> sendUserLocation(double lat, double lng) async {
    if (_channel == null) {
      throw Exception('WebSocket not connected');
    }

    final message = jsonEncode({
      'event': 'put-user-location',
      'payload': {'lat': lat, 'long': lng},
    });

    _channel!.sink.add(message);
  }

  Future<void> disconnect() async {
    await _channel?.sink.close();
    _channel = null;
  }
}
