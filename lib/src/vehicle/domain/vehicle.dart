class Vehicle {
  const Vehicle({
    required this.id,
    required this.nickname,
    required this.brand,
    required this.model,
    required this.year,
    this.version,
    this.mainPhotoUrl,
  });

  final int id;
  final String nickname;
  final String brand;
  final String model;
  final int year;
  final String? version;
  final String? mainPhotoUrl;

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'] as int,
      nickname: json['nickname'] as String,
      brand: json['brand'] as String,
      model: json['model'] as String,
      year: json['year'] as int,
      version: json['version'] as String?,
      mainPhotoUrl: json['mainPhotoUrl'] as String?,
    );
  }
}

