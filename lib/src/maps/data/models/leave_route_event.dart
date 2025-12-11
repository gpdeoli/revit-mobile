class LeaveRouteEvent {
  static Map<String, dynamic> toJsonPayload({
    required double lat,
    required double long,
  }) {
    return {
      'event': 'leave-route',
      'payload': {'lat': lat, 'long': long},
    };
  }
}
