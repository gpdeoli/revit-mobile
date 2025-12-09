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
import 'package:revit_mobile/src/event/domain/responses/get_admin_events_response.dart';
import 'package:revit_mobile/src/event/domain/responses/get_event_subscribers_response.dart';
import 'package:revit_mobile/src/event/domain/responses/get_events_response.dart';
import 'package:revit_mobile/src/utils/result.dart';

abstract class EventRepository {
  Future<Result<GetEventsResponse, GetEventsError>> fetchEvents(
    EventFilters filters,
  );

  Future<Result<void, SubscribeEventError>> subscribeToEvent(int eventId);
  Future<Result<void, UnsubscribeEventError>> unsubscribeFromEvent(int eventId);
  Future<Result<void, CreateEventError>> createEvent(CreateEventData data);

  Future<Result<GetEventSubscribersResponse, GetEventSubscribersError>>
      fetchEventSubscribers(
    int eventId,
    EventSubscribersFilters filters,
  );

  Future<Result<void, RemoveEventSubscriberError>> removeEventSubscriber(
    int eventId,
    int subscriberId,
  );

  Future<Result<void, CancelEventError>> cancelEvent(int eventId);

  Future<Result<GetAdminEventsResponse, GetEventsError>> fetchAdminEvents({
    String? name,
    int limit = 10,
    int page = 1,
  });
}
