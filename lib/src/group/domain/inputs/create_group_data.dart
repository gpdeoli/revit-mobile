import 'dart:io';

import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';

class CreateGroupData {
  final String name;
  final String description;
  final GroupVisibility visibility;
  final int cityId;
  final ImageMimetypes? bannerContentType;
  final ImageMimetypes? mainPhotoContentType;
  final File? bannerImage;
  final File? mainPhotoImage;

  CreateGroupData({
    required this.name,
    required this.description,
    required this.visibility,
    this.cityId = 1,
    this.bannerContentType,
    this.mainPhotoContentType,
    this.bannerImage,
    this.mainPhotoImage,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> attributes = {
      'name': name,
      'description': description,
      'visibility': visibility.toString().split('.').last,
      'cityId': cityId,
    };

    if (bannerContentType != null) {
      attributes['bannerContentType'] = bannerContentType?.mimeType;
    }
    if (mainPhotoContentType != null) {
      attributes['mainPhotoContentType'] = mainPhotoContentType?.mimeType;
    }

    return attributes;
  }
}
