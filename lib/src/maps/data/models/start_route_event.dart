class StartRouteEvent {
  static Map<String, dynamic> toJsonPayload({
    required int routeId,
  }) {
    return {
      'event': 'start-route',
      'payload': {'routeID': routeId},
    };
  }
}


