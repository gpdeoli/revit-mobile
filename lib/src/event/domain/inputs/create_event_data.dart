import 'dart:io';

import 'package:intl/intl.dart';
import 'package:revit_mobile/src/event/domain/event.dart';
import 'package:revit_mobile/src/maps/domain/coordinates.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';

class CreateEventData {
  final String name;
  final String description;
  final DateTime date;
  final Coordinates location;
  final int cityId;
  final EventVisibility visibility;
  final int? groupId;
  final ImageMimetypes? photoContentType;
  final File? photoImage;

  CreateEventData({
    required this.name,
    required this.description,
    required this.date,
    required this.location,
    required this.cityId,
    required this.visibility,
    this.groupId,
    this.photoContentType,
    this.photoImage,
  });

  Map<String, dynamic> toJson() {
    final dateInBrazilianTime = date.subtract(const Duration(hours: 3));
    final dateStr =
        '${DateFormat("yyyy-MM-dd'T'HH:mm:ss").format(dateInBrazilianTime)}-03:00';

    final Map<String, dynamic> attributes = {
      'name': name,
      'description': description,
      'date': dateStr,
      'location': location.toJson(),
      'cityId': cityId,
      'visibility': visibility.toString().split('.').last,
    };

    if (groupId != null) {
      attributes['groupId'] = groupId;
    }

    if (photoContentType != null) {
      attributes['photoContentType'] = photoContentType?.mimeType;
    }

    return attributes;
  }
}
