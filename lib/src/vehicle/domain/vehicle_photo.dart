class VehiclePhoto {
  const VehiclePhoto({required this.id, required this.url});

  final int id;
  final String url;

  factory VehiclePhoto.fromJson(Map<String, dynamic> json) {
    return VehiclePhoto(
      id: json['id'] as int,
      url: json['reference'] as String,
    );
  }
}
