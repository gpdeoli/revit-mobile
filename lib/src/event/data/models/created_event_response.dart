import 'package:revit_mobile/src/event/data/models/confirm_event_photo.dart';

class CreatedEventResponse {
  final String? photoKey;
  final int eventId;
  final String? presignedPhotoUrl;

  CreatedEventResponse({
    required this.photoKey,
    required this.eventId,
    required this.presignedPhotoUrl,
  });

  factory CreatedEventResponse.fromJson(Map<String, dynamic> json) {
    return CreatedEventResponse(
      photoKey: json['key'] as String?,
      eventId: json['eventId'] as int? ?? 0,
      presignedPhotoUrl: json['url'] as String?,
    );
  }

  ConfirmEventPhoto toConfirmEventPhoto() {
    return ConfirmEventPhoto(photoKey: photoKey, eventId: eventId);
  }
}
