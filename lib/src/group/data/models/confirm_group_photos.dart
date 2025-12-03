class ConfirmGroupPhotos {
  final String? bannerKey;
  final String? mainPhotoKey;
  final int groupId;

  ConfirmGroupPhotos({
    this.bannerKey,
    this.mainPhotoKey,
    required this.groupId,
  });

  Map<String, dynamic> toJson() {
    return {
      if (bannerKey != null) 'bannerKey': bannerKey,
      if (mainPhotoKey != null) 'mainPhotoKey': mainPhotoKey,
    };
  }
}
