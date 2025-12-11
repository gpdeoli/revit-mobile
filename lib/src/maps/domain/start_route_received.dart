class StartRouteReceived {
  final int routeId;
  final int displayAtTimestamp;

  const StartRouteReceived({
    required this.routeId,
    required this.displayAtTimestamp,
  });

  factory StartRouteReceived.fromJson(Map<String, dynamic> json) {
    return StartRouteReceived(
      routeId: json['routeId'] as int,
      displayAtTimestamp: json['displayAtTimestamp'] as int,
    );
  }
}


