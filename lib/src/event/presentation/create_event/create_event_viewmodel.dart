import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:revit_mobile/app/di/event_providers.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/app/di/maps_provider.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/src/city/domain/input/get_nearby_cities_filters.dart';
import 'package:revit_mobile/src/event/domain/errors/create_event_error.dart';
import 'package:revit_mobile/src/event/domain/event.dart';
import 'package:revit_mobile/src/event/domain/inputs/create_event_data.dart';
import 'package:revit_mobile/src/event/presentation/create_event/create_event_state.dart';
import 'package:revit_mobile/src/maps/domain/coordinates.dart';
import 'package:revit_mobile/src/maps/domain/place.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';

class CreateEventViewModel extends Notifier<CreateEventState> {
  late final _eventRepository = ref.read(eventRepositoryProvider);
  late final _mapRepository = ref.read(mapsRepositoryProvider);
  late final _cityRepository = ref.read(cityRepositoryProvider);
  late final _groupService = ref.read(groupServiceProvider);

  Timer? _debounceTimer;
  Timer? _groupDebounceTimer;

  @override
  CreateEventState build() {
    ref.onDispose(() => _dispose());

    return CreateEventState();
  }

  void setName(String? value) {
    state = state.copyWith(name: value ?? '');
    _validateForm();
  }

  void setDescription(String? value) {
    state = state.copyWith(description: value ?? '');
    _validateForm();
  }

  void setDate(DateTime? date) {
    state = state.copyWith(date: date);
    _validateForm();
  }

  void setAddressQuery(String? query) {
    state = state.copyWith(addressQuery: query);
    _debounceTimer?.cancel();
    if (query == null || query.length < 3) {
      state = state.copyWith(selectedPlace: null);
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 600), () {
      _searchPlaces(query);
    });
  }

  void setSelectedPlace(Place? place) {
    state = state.copyWith(
      selectedPlace: place,
      addressQuery: place?.fullAddress ?? place?.name,
      placeSuggestions: [],
      selectedCity: null,
      cityId: null,
    );
    if (place != null) {
      _fetchNearbyCities(place.latitude, place.longitude);
    }
    _validateForm();
  }

  void setCoordinatesFromMap(double latitude, double longitude) {
    state = state.copyWith(
      selectedPlace: null,
      addressQuery: null,
      selectedCity: null,
      cityId: null,
    );
    _fetchNearbyCities(latitude, longitude);
    _validateForm();
  }

  void setSelectedCity(int? cityId) {
    final city = state.nearbyCities.firstWhere(
      (c) => c.id == cityId,
      orElse: () => state.nearbyCities.first,
    );
    state = state.copyWith(selectedCity: city, cityId: cityId);
    _validateForm();
  }

  void setVisibility(bool isPrivate) {
    state = state.copyWith(
      visibility: isPrivate ? EventVisibility.private : EventVisibility.public,
    );
  }

  void setGroupQuery(String? query) {
    state = state.copyWith(groupQuery: query);
    _groupDebounceTimer?.cancel();

    _groupDebounceTimer = Timer(const Duration(milliseconds: 600), () {
      _searchGroups(query ?? '');
    });
  }

  void setSelectedGroup(int? groupId) {
    final group = state.suggestedGroups.firstWhere(
      (g) => g.id == groupId,
      orElse: () => state.suggestedGroups.first,
    );
    state = state.copyWith(selectedGroup: group, groupId: groupId);
  }

  Future<void> _pickPhoto() async {
    final picker = ImagePicker();
    final XFile? xFile = await picker.pickImage(source: ImageSource.gallery);

    if (xFile != null) {
      final file = File(xFile.path);
      state = state.copyWith(photoImage: file, clearPhotoImage: false);

      final mime = lookupMimeType(file.path);
      if (mime != null) {
        final imageType = fromMime(mime);
        state = state.copyWith(photo: imageType, clearPhoto: false);
      }
    }
  }

  void setPhoto() {
    _pickPhoto();
  }

  void removePhoto() {
    state = state.copyWith(
      photoImage: null,
      photo: null,
      clearPhotoImage: true,
      clearPhoto: true,
    );
  }

  Future<void> _searchPlaces(String query) async {
    final result = await _mapRepository.searchPlaces(query);
    result.when(
      success: (places) {
        state = state.copyWith(placeSuggestions: places);
      },
      failure: (_) {
        state = state.copyWith(placeSuggestions: []);
      },
    );
  }

  Future<void> _fetchNearbyCities(double latitude, double longitude) async {
    final result = await _cityRepository.fetchNearbyCities(
      GetNearbyCitiesFilters(latitude: latitude, longitude: longitude),
    );

    result.when(
      success: (cities) {
        final currentCityId = state.cityId;
        final cityExists =
            currentCityId != null &&
            cities.any((city) => city.id == currentCityId);

        state = state.copyWith(
          nearbyCities: cities,
          selectedCity: cityExists ? state.selectedCity : null,
          cityId: cityExists ? currentCityId : null,
        );
      },
      failure: (_) {
        state = state.copyWith(
          nearbyCities: [],
          selectedCity: null,
          cityId: null,
        );
      },
    );
  }

  Future<void> _searchGroups(String query) async {
    try {
      final response = await _groupService.fetchAdminGroups(
        name: query.isEmpty ? null : query,
        limit: 5,
        page: 1,
      );
      state = state.copyWith(suggestedGroups: response.groups);
    } catch (_) {
      state = state.copyWith(suggestedGroups: []);
    }
  }

  String? validateName(String? value) {
    final trimmedValue = value?.trim();
    if (trimmedValue == null || trimmedValue.isEmpty) {
      return "O nome do evento é obrigatório";
    }
    return null;
  }

  String? validateDescription(String? value) {
    final trimmedValue = value?.trim();
    if (trimmedValue == null || trimmedValue.isEmpty) {
      return "A descrição do evento é obrigatória";
    }
    return null;
  }

  String? validateDate(DateTime? value) {
    if (value == null) {
      return "A data do evento é obrigatória";
    }
    return null;
  }

  String? validateCity(int? value) {
    if (value == null || value == 0) {
      return "A cidade é obrigatória";
    }
    return null;
  }

  void _validateForm() {
    final isNameValid = validateName(state.name) == null;
    final isDescriptionValid = validateDescription(state.description) == null;
    final isDateValid = validateDate(state.date) == null;
    final isCityValid = validateCity(state.cityId) == null;
    final hasCoordinates =
        state.selectedPlace?.latitude != null &&
        state.selectedPlace?.longitude != null;

    final isValid =
        isNameValid &&
        isDescriptionValid &&
        isDateValid &&
        isCityValid &&
        hasCoordinates;

    state = state.copyWith(isFormValid: isValid);
  }

  Future<void> createEvent(BuildContext context) async {
    if (!state.isFormValid) return;

    state = state.copyWith(errorCreatingEventMessage: null, isLoading: true);

    final data = CreateEventData(
      name: state.name,
      description: state.description,
      date: state.date!,
      location: Coordinates(
        latitude: state.selectedPlace?.latitude ?? 0,
        longitude: state.selectedPlace?.longitude ?? 0,
      ),
      cityId: state.cityId ?? 0,
      visibility: state.visibility,
      groupId: state.groupId,
      photoContentType: state.photo,
      photoImage: state.photoImage,
    );

    final result = await _eventRepository.createEvent(data);
    state = state.copyWith(isLoading: false);

    result.when(
      success: (_) {
        context.pop();
        ref.read(eventsVMProvider.notifier).loadEvents();
      },
      failure: (error) => _mapErrorToMessage(error),
    );
  }

  void _mapErrorToMessage(CreateEventError error) {
    switch (error) {
      case CreateEventError.imageNotUploaded:
        state = state.copyWith(
          errorCreatingEventMessage:
              "O evento foi criado com sucesso, porém a imagem não foi salva devido a um erro desconhecido.",
        );
      case CreateEventError.serverError:
        state = state.copyWith(
          errorCreatingEventMessage:
              "Erro ao contatar servidor. Tente novamente mais tarde.",
        );
      case CreateEventError.unknown:
        state = state.copyWith(
          errorCreatingEventMessage:
              "Ocorreu um erro inesperado. Tente novamente mais tarde.",
        );
    }
  }

  void _dispose() {
    _debounceTimer?.cancel();
    _groupDebounceTimer?.cancel();
  }
}
