import 'dart:io';

import 'package:revit_mobile/src/city/domain/city.dart';
import 'package:revit_mobile/src/event/domain/event.dart';
import 'package:revit_mobile/src/group/domain/responses/get_admin_groups_response.dart';
import 'package:revit_mobile/src/maps/domain/place.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';

class CreateEventState {
  final String name;
  final String description;
  final DateTime? date;
  final String? addressQuery;
  final List<Place> placeSuggestions;
  final Place? selectedPlace;
  final List<City> nearbyCities;
  final City? selectedCity;
  final int? cityId;
  final EventVisibility visibility;
  final String? groupQuery;
  final List<AdminGroup> suggestedGroups;
  final AdminGroup? selectedGroup;
  final int? groupId;
  final ImageMimetypes? photo;
  final File? photoImage;
  final String? errorCreatingEventMessage;
  final bool isFormValid;
  final bool isLoading;

  CreateEventState({
    this.name = '',
    this.description = '',
    this.date,
    this.addressQuery,
    this.placeSuggestions = const [],
    this.selectedPlace,
    // this.latitude,
    // this.longitude,
    this.nearbyCities = const [],
    this.selectedCity,
    this.cityId,
    this.visibility = EventVisibility.public,
    this.groupQuery,
    this.suggestedGroups = const [],
    this.selectedGroup,
    this.groupId,
    this.photo,
    this.photoImage,
    this.errorCreatingEventMessage,
    this.isFormValid = false,
    this.isLoading = false,
  });

  CreateEventState copyWith({
    String? name,
    String? description,
    DateTime? date,
    String? addressQuery,
    List<Place>? placeSuggestions,
    Place? selectedPlace,
    // double? latitude,
    // double? longitude,
    List<City>? nearbyCities,
    City? selectedCity,
    int? cityId,
    EventVisibility? visibility,
    String? groupQuery,
    List<AdminGroup>? suggestedGroups,
    AdminGroup? selectedGroup,
    int? groupId,
    ImageMimetypes? photo,
    File? photoImage,
    String? errorCreatingEventMessage,
    bool? isFormValid,
    bool? isLoading,
  }) {
    return CreateEventState(
      name: name ?? this.name,
      description: description ?? this.description,
      date: date ?? this.date,
      addressQuery: addressQuery ?? this.addressQuery,
      placeSuggestions: placeSuggestions ?? this.placeSuggestions,
      selectedPlace: selectedPlace ?? this.selectedPlace,
      // latitude: latitude ?? this.latitude,
      // longitude: longitude ?? this.longitude,
      nearbyCities: nearbyCities ?? this.nearbyCities,
      selectedCity: selectedCity ?? this.selectedCity,
      cityId: cityId ?? this.cityId,
      visibility: visibility ?? this.visibility,
      groupQuery: groupQuery ?? this.groupQuery,
      suggestedGroups: suggestedGroups ?? this.suggestedGroups,
      selectedGroup: selectedGroup ?? this.selectedGroup,
      groupId: groupId ?? this.groupId,
      photo: photo ?? this.photo,
      photoImage: photoImage ?? this.photoImage,
      errorCreatingEventMessage:
          errorCreatingEventMessage ?? this.errorCreatingEventMessage,
      isFormValid: isFormValid ?? this.isFormValid,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
