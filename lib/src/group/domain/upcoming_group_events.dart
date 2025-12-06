class UpcomingGroupEvents {
  final int id;
  final String name;
  final String date;
  final Coordinates location;
  final String? photoUrl;

  UpcomingGroupEvents({
    required this.id,
    required this.name,
    required this.date,
    required this.location,
    this.photoUrl,
  });

  factory UpcomingGroupEvents.fromJson(Map<String, dynamic> json) {
    return UpcomingGroupEvents(
      id: json['id'] as int,
      name: json['name'] as String,
      date: json['date'] as String,
      location: Coordinates.fromJson(
        json['coordinates'] as Map<String, dynamic>,
      ),
      photoUrl: json['photo'] as String?,
    );
  }
}

class Coordinates {
  final double latitude;
  final double longitude;

  Coordinates({required this.latitude, required this.longitude});

  factory Coordinates.fromJson(Map<String, dynamic> json) {
    return Coordinates(
      latitude: json['latitude'] as double,
      longitude: json['longitude'] as double,
    );
  }
}
