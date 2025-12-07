class UserLocation {
  const UserLocation({
    required this.userId,
    required this.lat,
    required this.lng,
    required this.timestamp,
  });

  final int userId;
  final double lat;
  final double lng;
  final DateTime timestamp;

  factory UserLocation.fromJson(Map<String, dynamic> json) {
    return UserLocation(
      userId: json['userId'] as int,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {'lat': lat, 'lng': lng};
  }

  UserLocation copyWith({
    int? userId,
    double? lat,
    double? lng,
    DateTime? timestamp,
  }) {
    return UserLocation(
      userId: userId ?? this.userId,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
