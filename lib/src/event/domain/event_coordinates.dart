class EventCoordinates {
  const EventCoordinates({required this.latitude, required this.longitude});

  final double latitude;
  final double longitude;

  factory EventCoordinates.fromJson(Map<String, dynamic> json) {
    return EventCoordinates(
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
