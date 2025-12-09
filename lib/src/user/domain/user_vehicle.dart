import 'package:revit_mobile/src/vehicle/domain/vehicle_photo.dart';

class UserVehicle {
  const UserVehicle({
    required this.id,
    required this.nickname,
    required this.year,
    required this.brand,
    required this.model,
    required this.photos,
  });

  final int id;
  final String nickname;
  final int year;
  final String brand;
  final String model;
  final List<VehiclePhoto> photos;

  factory UserVehicle.fromJson(Map<String, dynamic> json) {
    return UserVehicle(
      id: json['id'] as int,
      nickname: json['nickname'] as String,
      year: json['year'] as int,
      brand: json['brand'] as String,
      model: json['model'] as String,
      photos: (json['photos'] as List<dynamic>?)
              ?.map((photo) => VehiclePhoto.fromJson(photo as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

