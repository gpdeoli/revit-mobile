import 'package:revit_mobile/src/group/data/models/confirm_group_photos.dart';

class CreatedGroupResponse {
  final String? bannerKey;
  final String? mainPhotoKey;
  final int groupId;
  final String? presignedBannerUrl;
  final String? presignedMainPhotoUrl;

  CreatedGroupResponse({
    required this.bannerKey,
    required this.mainPhotoKey,
    required this.groupId,
    required this.presignedBannerUrl,
    required this.presignedMainPhotoUrl,
  });

  factory CreatedGroupResponse.fromJson(Map<String, dynamic> json) {
    return CreatedGroupResponse(
      bannerKey: json['bannerKey'] as String?,
      mainPhotoKey: json['mainPhotoKey'] as String?,
      groupId: json['groupId'] as int? ?? 0,
      presignedBannerUrl: json['presignedBannerUrl'] as String?,
      presignedMainPhotoUrl: json['presignedMainPhotoUrl'] as String?,
    );
  }

  ConfirmGroupPhotos toConfirmGroupPhotos() {
    return ConfirmGroupPhotos(
      bannerKey: bannerKey,
      mainPhotoKey: mainPhotoKey,
      groupId: groupId,
    );
  }
}
