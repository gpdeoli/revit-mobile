import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart' as gl;
import 'package:revit_mobile/app/di/event_providers.dart';
import 'package:revit_mobile/src/event/domain/errors/cancel_event_error.dart';
import 'package:revit_mobile/src/event/domain/errors/get_events_error.dart';
import 'package:revit_mobile/src/event/domain/errors/subscribe_event_error.dart';
import 'package:revit_mobile/src/event/domain/errors/unsubscribe_event_error.dart';
import 'package:revit_mobile/src/event/presentation/events/events_state.dart';

class EventsViewModel extends Notifier<EventsState> {
  late final _eventRepository = ref.read(eventRepositoryProvider);

  @override
  EventsState build() {
    Future.microtask(() => _loadInitialEvents());
    return const EventsState();
  }

  Future<void> _loadInitialEvents() async {
    state = state.copyWith(isLoading: true);
    try {
      final position = await gl.Geolocator.getCurrentPosition();
      await loadEvents(
        latitude: position.latitude,
        longitude: position.longitude,
      );
    } catch (_) {
      await loadEvents();
    }
  }

  Future<void> loadEvents({double? latitude, double? longitude}) async {
    state = state.copyWith(errorMessage: null);

    final filters = state.filters.copyWith(
      latitude: latitude,
      longitude: longitude,
      page: 1,
    );

    final result = await _eventRepository.fetchEvents(filters);

    result.when(
      success: (response) {
        state = state.copyWith(
          events: response.events,
          isLoading: false,
          totalPages: response.totalPages,
          filters: filters,
        );
      },
      failure: (err) {
        state = state.copyWith(isLoading: false);
        _mapGetEventsErrorToMessage(err);
      },
    );
  }

  Future<void> loadMoreEvents() async {
    final currentPage = state.filters.page;
    if (state.isLoadingMore || state.totalPages <= currentPage) {
      return;
    }

    state = state.copyWith(isLoadingMore: true);

    final filters = state.filters.copyWith(page: currentPage + 1);
    final result = await _eventRepository.fetchEvents(filters);

    result.when(
      success: (response) {
        state = state.copyWith(
          filters: filters,
          events: [...state.events, ...response.events],
          isLoadingMore: false,
        );
      },
      failure: (err) {
        state = state.copyWith(isLoadingMore: false);
        _mapGetEventsErrorToMessage(err);
      },
    );
  }

  void _mapGetEventsErrorToMessage(GetEventsError error) {
    switch (error) {
      case GetEventsError.serverError:
        state = state.copyWith(errorMessage: 'Erro ao conectar ao servidor');
        break;
      case GetEventsError.unknown:
        state = state.copyWith(
          errorMessage:
              'Ocorreu um erro inesperado. Tente novamente mais tarde',
        );
        break;
    }
  }

  Future<void> subscribeToEvent(int eventId) async {
    state = state.copyWith(errorMessage: null);

    final result = await _eventRepository.subscribeToEvent(eventId);

    result.when(
      success: (_) {
        state = state.copyWith(errorMessage: null);
        // Recarregar eventos para atualizar o estado
        loadEvents();
      },
      failure: (error) {
        _mapSubscribeErrorToMessage(error);
      },
    );
  }

  void _mapSubscribeErrorToMessage(SubscribeEventError error) {
    switch (error) {
      case SubscribeEventError.notFound:
        state = state.copyWith(errorMessage: 'Evento não encontrado');
        break;
      case SubscribeEventError.alreadySubscribed:
        state = state.copyWith(
          errorMessage: 'Você já está inscrito neste evento',
        );
        break;
      case SubscribeEventError.serverError:
        state = state.copyWith(errorMessage: 'Erro ao conectar ao servidor');
        break;
      case SubscribeEventError.unknown:
        state = state.copyWith(
          errorMessage:
              'Ocorreu um erro inesperado. Tente novamente mais tarde',
        );
        break;
    }
  }

  Future<void> unsubscribeFromEvent(int eventId) async {
    state = state.copyWith(errorMessage: null);

    final result = await _eventRepository.unsubscribeFromEvent(eventId);

    result.when(
      success: (_) {
        state = state.copyWith(errorMessage: null);
        loadEvents();
      },
      failure: (error) {
        _mapUnsubscribeErrorToMessage(error);
      },
    );
  }

  void _mapUnsubscribeErrorToMessage(UnsubscribeEventError error) {
    switch (error) {
      case UnsubscribeEventError.notFound:
        state = state.copyWith(errorMessage: 'Evento não encontrado');
        break;
      case UnsubscribeEventError.forbidden:
        state = state.copyWith(
          errorMessage:
              'Você não tem permissão para se desinscrever deste evento',
        );
        break;
      case UnsubscribeEventError.serverError:
        state = state.copyWith(errorMessage: 'Erro ao conectar ao servidor');
        break;
      case UnsubscribeEventError.unknown:
        state = state.copyWith(
          errorMessage:
              'Ocorreu um erro inesperado. Tente novamente mais tarde',
        );
        break;
    }
  }

  Future<void> cancelEvent(int eventId) async {
    state = state.copyWith(errorMessage: null);

    final result = await _eventRepository.cancelEvent(eventId);

    result.when(
      success: (_) {
        state = state.copyWith(
          errorMessage: null,
          canceledEvents: {
            ...state.canceledEvents,
            eventId: true,
          },
        );
        // Recarregar eventos para atualizar o estado
        loadEvents();
      },
      failure: (error) {
        _mapCancelEventErrorToMessage(error);
      },
    );
  }

  void _mapCancelEventErrorToMessage(CancelEventError error) {
    switch (error) {
      case CancelEventError.notFound:
        state = state.copyWith(errorMessage: 'Evento não encontrado');
        break;
      case CancelEventError.forbidden:
        state = state.copyWith(
          errorMessage: 'Você não tem permissão para cancelar este evento',
        );
        break;
      case CancelEventError.serverError:
        state = state.copyWith(errorMessage: 'Erro ao conectar ao servidor');
        break;
      case CancelEventError.unknown:
        state = state.copyWith(
          errorMessage:
              'Ocorreu um erro inesperado. Tente novamente mais tarde',
        );
        break;
    }
  }
}
