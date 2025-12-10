class PutUserLocationEvent {
  static Map<String, dynamic> toJsonPayload({
    required double lat,
    required double long,
  }) {
    return {
      'event': 'put-user-location',
      'payload': {'lat': lat, 'long': long},
    };
  }
}
