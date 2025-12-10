import 'dart:io';

import 'package:revit_mobile/src/city/domain/city.dart';
import 'package:revit_mobile/src/group/domain/errors/create_group_error.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';

class CreateGroupState {
  final String name;
  final String description;
  final GroupVisibility visibility;
  final int cityId;
  final ImageMimetypes? banner;
  final ImageMimetypes? mainPhoto;

  final List<City> suggestedCities;
  final CreateGroupError? error;
  final File? bannerImage;
  final File? groupImage;

  final bool isFormValid;
  final bool isLoading;

  CreateGroupState({
    this.name = '',
    this.description = '',
    this.visibility = GroupVisibility.public,
    this.cityId = 0,
    this.banner,
    this.mainPhoto,
    this.suggestedCities = const [],
    this.error,
    this.bannerImage,
    this.groupImage,
    this.isFormValid = false,
    this.isLoading = false,
  });

  CreateGroupState copyWith({
    String? name,
    String? description,
    GroupVisibility? visibility,
    int? cityId,
    ImageMimetypes? banner,
    ImageMimetypes? mainPhoto,
    List<City>? suggestedCities,
    CreateGroupError? error,
    File? bannerImage,
    File? groupImage,
    bool? isFormValid,
    bool? isLoading,
    bool clearBanner = false,
    bool clearMainPhoto = false,
    bool clearBannerImage = false,
    bool clearGroupImage = false,
  }) {
    return CreateGroupState(
      name: name ?? this.name,
      description: description ?? this.description,
      visibility: visibility ?? this.visibility,
      cityId: cityId ?? this.cityId,
      banner: clearBanner ? null : (banner ?? this.banner),
      mainPhoto: clearMainPhoto ? null : (mainPhoto ?? this.mainPhoto),
      suggestedCities: suggestedCities ?? this.suggestedCities,
      error: error ?? this.error,
      bannerImage: clearBannerImage
          ? null
          : (bannerImage ?? this.bannerImage),
      groupImage: clearGroupImage ? null : (groupImage ?? this.groupImage),
      isFormValid: isFormValid ?? this.isFormValid,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
