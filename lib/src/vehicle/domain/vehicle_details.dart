import 'package:revit_mobile/src/vehicle/domain/vehicle_photo.dart';

class VehicleDetails {
  const VehicleDetails({
    required this.nickname,
    required this.brand,
    required this.model,
    required this.year,
    this.version,
    this.mainPhoto,
    required this.createdAt,
    required this.photos,
  });

  final String nickname;
  final String brand;
  final String model;
  final int year;
  final String? version;
  final String? mainPhoto;
  final DateTime createdAt;
  final List<VehiclePhoto> photos;

  factory VehicleDetails.fromJson(Map<String, dynamic> json) {
    return VehicleDetails(
      nickname: json['nickname'] as String,
      brand: json['brand'] as String,
      model: json['model'] as String,
      year: json['year'] as int,
      version: json['version'] as String?,
      mainPhoto: json['mainPhoto'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      photos: (json['photos'] as List<dynamic>?)
              ?.map((photo) => VehiclePhoto.fromJson(photo as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

