import 'dart:io';

import 'package:revit_mobile/infrastructure/network/request_exception.dart';
import 'package:revit_mobile/src/event/data/datasources/event_service.dart';
import 'package:revit_mobile/src/event/domain/errors/cancel_event_error.dart';
import 'package:revit_mobile/src/event/domain/errors/create_event_error.dart';
import 'package:revit_mobile/src/event/domain/errors/get_event_subscribers_error.dart';
import 'package:revit_mobile/src/event/domain/errors/get_events_error.dart';
import 'package:revit_mobile/src/event/domain/errors/remove_event_subscriber_error.dart';
import 'package:revit_mobile/src/event/domain/errors/subscribe_event_error.dart';
import 'package:revit_mobile/src/event/domain/errors/unsubscribe_event_error.dart';
import 'package:revit_mobile/src/event/domain/inputs/create_event_data.dart';
import 'package:revit_mobile/src/event/domain/inputs/event_filters.dart';
import 'package:revit_mobile/src/event/domain/inputs/event_subscribers_filters.dart';
import 'package:revit_mobile/src/event/domain/repositories/event_repository.dart';
import 'package:revit_mobile/src/event/domain/responses/get_admin_events_response.dart';
import 'package:revit_mobile/src/event/domain/responses/get_event_subscribers_response.dart';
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
  Future<Result<void, UnsubscribeEventError>> unsubscribeFromEvent(
    int eventId,
  ) async {
    try {
      await _eventService.unsubscribeFromEvent(eventId);
      return Result.success(null);
    } on RequestException catch (e) {
      if (e.statusCode == 404) {
        return Result.failure(UnsubscribeEventError.notFound);
      } else if (e.statusCode == 403) {
        return Result.failure(UnsubscribeEventError.forbidden);
      }
      return Result.failure(UnsubscribeEventError.serverError);
    } catch (_) {
      return Result.failure(UnsubscribeEventError.unknown);
    }
  }

  @override
  Future<Result<void, CreateEventError>> createEvent(
    CreateEventData data,
  ) async {
    try {
      final response = await _eventService.createEvent(data);

      final photoPresignedUrl = response.presignedPhotoUrl;
      final hasPhoto =
          photoPresignedUrl != null &&
          data.photoImage != null &&
          data.photoContentType != null;

      if (hasPhoto) {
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

  @override
  Future<Result<GetEventSubscribersResponse, GetEventSubscribersError>>
  fetchEventSubscribers(int eventId, EventSubscribersFilters filters) async {
    try {
      final response = await _eventService.fetchEventSubscribers(
        eventId,
        filters.toQueryParameters(),
      );
      return Result.success(response);
    } on RequestException catch (e) {
      if (e.statusCode == 403) {
        return Result.failure(GetEventSubscribersError.forbidden);
      }
      return Result.failure(GetEventSubscribersError.serverError);
    } catch (_) {
      return Result.failure(GetEventSubscribersError.unknown);
    }
  }

  @override
  Future<Result<void, RemoveEventSubscriberError>> removeEventSubscriber(
    int eventId,
    int subscriberId,
  ) async {
    try {
      await _eventService.removeEventSubscriber(eventId, subscriberId);
      return Result.success(null);
    } on RequestException catch (e) {
      if (e.statusCode == 403) {
        return Result.failure(RemoveEventSubscriberError.forbidden);
      }
      return Result.failure(RemoveEventSubscriberError.serverError);
    } catch (_) {
      return Result.failure(RemoveEventSubscriberError.unknown);
    }
  }

  @override
  Future<Result<void, CancelEventError>> cancelEvent(int eventId) async {
    try {
      await _eventService.cancelEvent(eventId);
      return Result.success(null);
    } on RequestException catch (e) {
      if (e.statusCode == 404) {
        return Result.failure(CancelEventError.notFound);
      } else if (e.statusCode == 403) {
        return Result.failure(CancelEventError.forbidden);
      }
      return Result.failure(CancelEventError.serverError);
    } catch (_) {
      return Result.failure(CancelEventError.unknown);
    }
  }

  @override
  Future<Result<GetAdminEventsResponse, GetEventsError>> fetchAdminEvents({
    String? name,
    int limit = 10,
    int page = 1,
  }) async {
    try {
      final response = await _eventService.fetchAdminEvents(
        name: name,
        limit: limit,
        page: page,
      );
      return Result.success(response);
    } on RequestException catch (_) {
      return Result.failure(GetEventsError.serverError);
    } catch (_) {
      return Result.failure(GetEventsError.unknown);
    }
  }
}
