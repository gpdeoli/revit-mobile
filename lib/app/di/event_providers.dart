import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/event/data/datasources/event_service.dart';
import 'package:revit_mobile/src/event/data/repositories/remote_event_repository.dart';
import 'package:revit_mobile/src/event/domain/repositories/event_repository.dart';
import 'package:revit_mobile/src/event/presentation/create_event/create_event_state.dart';
import 'package:revit_mobile/src/event/presentation/create_event/create_event_viewmodel.dart';
import 'package:revit_mobile/src/event/presentation/event_subscribers/event_subscribers_state.dart';
import 'package:revit_mobile/src/event/presentation/event_subscribers/event_subscribers_viewmodel.dart';
import 'package:revit_mobile/src/event/presentation/events/events_state.dart';
import 'package:revit_mobile/src/event/presentation/events/events_viewmodel.dart';

final eventServiceProvider = Provider<EventService>((ref) {
  return EventService(ref.read<ApiClient>(apiClientProvider));
});

final eventRepositoryProvider = Provider<EventRepository>(
  (ref) => RemoteEventRepository(
    ref.read<EventService>(eventServiceProvider),
    ref.read(s3ServiceProvider),
  ),
);

final eventsVMProvider =
    NotifierProvider.autoDispose<EventsViewModel, EventsState>(
      EventsViewModel.new,
    );

final createEventVMProvider =
    NotifierProvider.autoDispose<CreateEventViewModel, CreateEventState>(
      CreateEventViewModel.new,
    );

final eventSubscribersVMProvider = NotifierProvider.autoDispose
    .family<EventSubscribersViewModel, EventSubscribersState, int>(
      EventSubscribersViewModel.new,
    );
