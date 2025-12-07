class Coordinates {
  final double latitude;
  final double longitude;

  Coordinates({required this.latitude, required this.longitude});

  factory Coordinates.fromJson(List<dynamic> json) {
    return Coordinates(latitude: json[1], longitude: json[0]);
  }
}
