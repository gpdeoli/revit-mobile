import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart' as gl;
import 'package:revit_mobile/app/di/event_providers.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/src/city/domain/input/get_cities_filters.dart';
import 'package:revit_mobile/src/city/domain/input/get_nearby_cities_filters.dart';
import 'package:revit_mobile/src/event/domain/errors/cancel_event_error.dart';
import 'package:revit_mobile/src/event/domain/errors/get_events_error.dart';
import 'package:revit_mobile/src/event/domain/errors/subscribe_event_error.dart';
import 'package:revit_mobile/src/event/domain/errors/unsubscribe_event_error.dart';
import 'package:revit_mobile/src/event/domain/inputs/event_filters.dart';
import 'package:revit_mobile/src/event/presentation/events/events_state.dart';
import 'package:revit_mobile/src/group/domain/group.dart';

class EventsViewModel extends Notifier<EventsState> {
  late final _eventRepository = ref.read(eventRepositoryProvider);
  late final _cityRepository = ref.read(cityRepositoryProvider);

  @override
  EventsState build() {
    Future.microtask(() => _loadInitialEvents());
    return const EventsState();
  }

  Future<void> _loadInitialEvents() async {
    state = state.copyWith(isLoading: true);
    try {
      final position = await gl.Geolocator.getCurrentPosition();

      // Buscar cidades próximas usando a localização
      final nearbyCitiesResult = await _cityRepository.fetchNearbyCities(
        GetNearbyCitiesFilters(
          latitude: position.latitude,
          longitude: position.longitude,
        ),
      );

      nearbyCitiesResult.when(
        success: (cities) {
          if (cities.isNotEmpty) {
            final nearestCity = cities.first;
            loadEvents(cityId: nearestCity.id);
          } else {
            loadEvents();
          }
        },
        failure: (_) {
          loadEvents();
        },
      );
    } catch (_) {
      await loadEvents();
    }
  }

  Future<void> loadEvents({int? cityId}) async {
    state = state.copyWith(errorMessage: null);

    // Criar filtros sem latitude/longitude, mas com cityId se fornecido
    // Usar os valores atuais dos outros filtros, mas remover lat/long
    final filters = EventFilters(
      name: state.filters.name,
      fromDate: state.filters.fromDate,
      toDate: state.filters.toDate,
      cityId: cityId ?? state.filters.cityId,
      type: state.filters.type,
      limit: state.filters.limit,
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

  void setFilters({
    String? name,
    DateTime? fromDate,
    DateTime? toDate,
    int? cityId,
    MemberType? type,
  }) {
    final newFilters = state.filters.copyWith(
      name: name,
      fromDate: fromDate,
      toDate: toDate,
      cityId: cityId,
      type: type,
      page: 1,
    );

    state = state.copyWith(filters: newFilters);
  }

  void queryCities(String cityName) async {
    final result = await _cityRepository.fetchCities(
      GetCitiesFilters(name: cityName),
    );

    result.when(
      success: (cities) {
        state = state.copyWith(suggestedCities: cities);
      },
      failure: (_) {
        state = state.copyWith(suggestedCities: const []);
      },
    );
  }

  void resetFilters() => state = state.copyWith(filters: const EventFilters());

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
          canceledEvents: {...state.canceledEvents, eventId: true},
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
