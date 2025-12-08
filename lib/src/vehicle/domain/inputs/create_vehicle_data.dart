import 'dart:io';

import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';

class CreateVehicleData {
  final String nickname;
  final String brand;
  final String model;
  final int year;
  final String? version;
  final ImageMimetypes? mainPhotoContentType;
  final File? mainPhotoImage;

  CreateVehicleData({
    required this.nickname,
    required this.brand,
    required this.model,
    required this.year,
    this.version,
    this.mainPhotoContentType,
    this.mainPhotoImage,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> attributes = {
      'nickname': nickname,
      'brand': brand,
      'model': model,
      'year': year,
    };

    if (version != null && version!.isNotEmpty) {
      attributes['version'] = version;
    }
    if (mainPhotoContentType != null) {
      attributes['mainPhotoContentType'] = mainPhotoContentType?.mimeType;
    }

    return attributes;
  }
}

