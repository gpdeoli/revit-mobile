class ParticipantFinishRouteEvent {
  static Map<String, dynamic> toJsonPayload({
    required double lat,
    required double long,
  }) {
    return {
      'event': 'participant-finish-route',
      'payload': {'lat': lat, 'long': long},
    };
  }
}


