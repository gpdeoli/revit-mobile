import 'dart:io';

import 'package:revit_mobile/infrastructure/network/request_exception.dart';
import 'package:revit_mobile/src/event/data/datasources/event_service.dart';
import 'package:revit_mobile/src/event/domain/errors/create_event_error.dart';
import 'package:revit_mobile/src/event/domain/errors/get_events_error.dart';
import 'package:revit_mobile/src/event/domain/errors/subscribe_event_error.dart';
import 'package:revit_mobile/src/event/domain/inputs/create_event_data.dart';
import 'package:revit_mobile/src/event/domain/inputs/event_filters.dart';
import 'package:revit_mobile/src/event/domain/repositories/event_repository.dart';
import 'package:revit_mobile/src/event/domain/responses/get_events_response.dart';
import 'package:revit_mobile/src/shared/datasource/s3_service.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoteEventRepository implements EventRepository {
  const RemoteEventRepository(this._eventService, this._s3Service);

  final EventService _eventService;
  final S3Service _s3Service;

  @override
  Future<Result<GetEventsResponse, GetEventsError>> fetchEvents(
    EventFilters filters,
  ) async {
    try {
      final events = await _eventService.fetchEvents(filters);
      return Result.success(events);
    } on RequestException catch (_) {
      return Result.failure(GetEventsError.serverError);
    } catch (_) {
      return Result.failure(GetEventsError.unknown);
    }
  }

  @override
  Future<Result<void, SubscribeEventError>> subscribeToEvent(
    int eventId,
  ) async {
    try {
      await _eventService.subscribeToEvent(eventId);
      return Result.success(null);
    } on RequestException catch (e) {
      if (e.statusCode == 404) {
        return Result.failure(SubscribeEventError.notFound);
      } else if (e.statusCode == 409) {
        return Result.failure(SubscribeEventError.alreadySubscribed);
      }
      return Result.failure(SubscribeEventError.serverError);
    } catch (_) {
      return Result.failure(SubscribeEventError.unknown);
    }
  }

  @override
  Future<Result<void, CreateEventError>> createEvent(
    CreateEventData data,
  ) async {
    try {
      final response = await _eventService.createEvent(data);

      final photoPresignedUrl = response.presignedPhotoUrl;

      final uploadSuccess = await _uploadPhotoImage(
        url: photoPresignedUrl,
        file: data.photoImage,
        mimeType: data.photoContentType?.mimeType,
      );

      if (!uploadSuccess) {
        return Result.failure(CreateEventError.imageNotUploaded);
      }

      try {
        final confirmEventPhotoData = response.toConfirmEventPhoto();
        await _eventService.confirmEventPhoto(confirmEventPhotoData);
      } catch (_) {
        return Result.failure(CreateEventError.imageNotUploaded);
      }

      return Result.success(null);
    } on RequestException catch (_) {
      return Result.failure(CreateEventError.serverError);
    } catch (_) {
      return Result.failure(CreateEventError.unknown);
    }
  }

  Future<bool> _uploadPhotoImage({
    required String? url,
    required File? file,
    required String? mimeType,
  }) async {
    final shouldPutPhoto = url != null && file != null && mimeType != null;

    if (!shouldPutPhoto) return true;

    return _s3Service.uploadPresignedUrl(
      url: url,
      file: file,
      mimeType: mimeType,
    );
  }
}
