class CreatedRouteResponse {
  final int routeId;

  CreatedRouteResponse({required this.routeId});

  factory CreatedRouteResponse.fromJson(Map<String, dynamic> json) {
    return CreatedRouteResponse(
      routeId: json['routeId'] as int? ?? json['id'] as int? ?? 0,
    );
  }
}
