class Place {
  final String id;
  final String name;
  final String? fullAddress;
  final double latitude;
  final double longitude;

  const Place({
    required this.id,
    required this.name,
    this.fullAddress,
    required this.latitude,
    required this.longitude,
  });

  Place.fromJson(Map<String, dynamic> json)
    : id = json['id'],
      name = json['text'],
      fullAddress = json['place_name'],
      latitude = (json['center'][1] as num).toDouble(),
      longitude = (json['center'][0] as num).toDouble();
}
