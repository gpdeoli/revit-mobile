import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/event_providers.dart';
import 'package:revit_mobile/src/event/domain/errors/get_event_subscribers_error.dart';
import 'package:revit_mobile/src/event/domain/errors/remove_event_subscriber_error.dart';
import 'package:revit_mobile/src/event/presentation/event_subscribers/event_subscribers_state.dart';

class EventSubscribersViewModel extends Notifier<EventSubscribersState> {
  late final _eventRepository = ref.read(eventRepositoryProvider);
  final int _eventId;

  Timer? _debounce;

  EventSubscribersViewModel(this._eventId);

  @override
  EventSubscribersState build() {
    Future.microtask(loadSubscribers);
    return EventSubscribersState(subscribers: []);
  }

  void loadSubscribers() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    final result = await _eventRepository.fetchEventSubscribers(
      _eventId,
      state.filters,
    );

    state = state.copyWith(isLoading: false);
    result.when(
      success: (response) {
        state = state.copyWith(
          subscribers: response.subscribers,
          filters: state.filters.copyWith(page: response.currentPage),
          totalPages: response.totalPages,
        );
      },
      failure: _mapGetSubscribersErrorToMessage,
    );
  }

  void _mapGetSubscribersErrorToMessage(GetEventSubscribersError error) {
    switch (error) {
      case GetEventSubscribersError.forbidden:
        state = state.copyWith(
          errorMessage:
              'Você não tem permissão para visualizar os inscritos deste evento.',
        );
      case GetEventSubscribersError.serverError:
        state = state.copyWith(errorMessage: 'Erro ao contatar o servidor.');
      case GetEventSubscribersError.unknown:
        state = state.copyWith(
          errorMessage: 'Erro desconhecido ao carregar inscritos do evento.',
        );
    }
  }

  void loadMoreSubscribers() async {
    if (state.filters.page >= state.totalPages) return;

    state = state.copyWith(isLoadingMore: true, loadingMoreError: null);

    final nextPage = state.filters.page + 1;
    final result = await _eventRepository.fetchEventSubscribers(
      _eventId,
      state.filters.copyWith(page: nextPage),
    );

    result.when(
      success: (response) {
        state = state.copyWith(
          isLoadingMore: false,
          filters: state.filters.copyWith(page: response.currentPage),
          subscribers: [...state.subscribers, ...response.subscribers],
          totalPages: response.totalPages,
        );
      },
      failure: (error) {
        state = state.copyWith(isLoadingMore: false, loadingMoreError: error);
      },
    );
  }

  void setNicknameFilter(String? nickname) {
    state = state.copyWith(
      filters: state.filters.copyWith(nickname: nickname ?? ''),
    );

    final isNicknameValid = validateNickname(nickname) == null;

    if (isNicknameValid) {
      _debounce?.cancel();
      _debounce = Timer(const Duration(milliseconds: 600), loadSubscribers);
    }
  }

  String? validateNickname(String? nickname) {
    if (nickname != null && nickname.length < 3) {
      return 'Digite pelo menos 3 caracteres para buscar por apelido.';
    }

    return null;
  }

  void removeSubscriber(int subscriberId) async {
    state = state.copyWith(isLoading: true, removeSubscriberErrorMessage: null);
    final result = await _eventRepository.removeEventSubscriber(
      _eventId,
      subscriberId,
    );

    state = state.copyWith(isLoading: false);

    result.when(
      success: (_) {
        state = state.copyWith(
          subscribers: state.subscribers
              .where((s) => s.id != subscriberId)
              .toList(),
        );
      },
      failure: _mapRemoveSubscriberErrorToMessage,
    );
  }

  void _mapRemoveSubscriberErrorToMessage(RemoveEventSubscriberError error) {
    switch (error) {
      case RemoveEventSubscriberError.forbidden:
        state = state.copyWith(
          removeSubscriberErrorMessage:
              'Você não tem permissão para remover este inscrito.',
        );
      case RemoveEventSubscriberError.serverError:
        state = state.copyWith(
          removeSubscriberErrorMessage: 'Erro ao contatar o servidor.',
        );
      case RemoveEventSubscriberError.unknown:
        state = state.copyWith(
          removeSubscriberErrorMessage:
              'Erro desconhecido ao remover inscrito do evento.',
        );
    }
  }
}
