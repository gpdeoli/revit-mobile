import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';

class CreateGroupData {
  final String name;
  final String description;
  final String visibility;
  final int cityId;
  final ImageMimetypes? bannerContentType;
  final ImageMimetypes? mainPhotoContentType;

  CreateGroupData({
    required this.name,
    required this.description,
    required this.visibility,
    this.cityId = 1,
    this.bannerContentType,
    this.mainPhotoContentType,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> attributes = {
      'name': name,
      'description': description,
      'visibility': visibility,
      'cityId': cityId,
    };

    if (bannerContentType != null) {
      final partialContentType = bannerContentType.toString().split('.').last;
      attributes['bannerContentType'] = 'image/$partialContentType';
    }
    if (mainPhotoContentType != null) {
      final partialContentType = mainPhotoContentType
          .toString()
          .split('.')
          .last;
      attributes['mainPhotoContentType'] = 'image/$partialContentType';
    }

    return attributes;
  }
}
