import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/src/city/domain/input/get_cities_filters.dart';
import 'package:revit_mobile/src/group/domain/errors/create_group_error.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/group/domain/inputs/create_group_data.dart';
import 'package:revit_mobile/src/group/domain/inputs/group_filters.dart';
import 'package:revit_mobile/src/group/presentation/create_group/create_group_state.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';

class CreateGroupViewModel extends Notifier<CreateGroupState> {
  late final _groupRepository = ref.read(groupRepositoryProvider);
  late final _cityRepository = ref.read(cityRepositoryProvider);

  @override
  CreateGroupState build() => CreateGroupState();

  void setName(String? value) {
    state = state.copyWith(name: value);
    final isNameValid = validateName(value) == null;

    if (!isNameValid) {
      state = state.copyWith(isFormValid: false);
      return;
    }
    state = state.copyWith(isFormValid: true);
  }

  void setDescription(String? value) {
    state = state.copyWith(description: value);

    final isDescriptionValid = validateDescription(value) == null;
    if (!isDescriptionValid) {
      state = state.copyWith(isFormValid: false);
      return;
    }
    state = state.copyWith(isFormValid: true);
  }

  void setVisibility(bool isPrivate) {
    state = state.copyWith(
      visibility: isPrivate ? GroupVisibility.private : GroupVisibility.public,
    );
  }

  void setCity(int cityId) {
    state = state.copyWith(cityId: cityId);
  }

  void setBanner(ImageMimetypes? banner) {
    state = state.copyWith(
      banner: banner,
      clearBanner: banner == null,
    );
  }

  void setMainPhoto(ImageMimetypes? mainPhoto) {
    state = state.copyWith(
      mainPhoto: mainPhoto,
      clearMainPhoto: mainPhoto == null,
    );
  }

  void setBannerImage(File? file) {
    state = state.copyWith(
      bannerImage: file,
      clearBannerImage: file == null,
    );
  }

  void setMainImage(File? file) {
    state = state.copyWith(
      groupImage: file,
      clearGroupImage: file == null,
    );
  }

  String? validateName(String? value) {
    final trimmedValue = value?.trim();

    if (trimmedValue == null || trimmedValue.isEmpty) {
      return "O nome do grupo é obrigatório";
    }
    return null;
  }

  String? validateDescription(String? value) {
    final trimmedValue = value?.trim();

    if (trimmedValue == null || trimmedValue.isEmpty) {
      return "A descrição do grupo é obrigatória";
    }
    return null;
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

  void createGroup(BuildContext context) async {
    state = state.copyWith(error: null, isLoading: true);

    final data = CreateGroupData(
      name: state.name,
      description: state.description,
      visibility: state.visibility,
      cityId: state.cityId,
      bannerContentType: state.banner,
      mainPhotoContentType: state.mainPhoto,
      bannerImage: state.bannerImage,
      mainPhotoImage: state.groupImage,
    );

    final result = await _groupRepository.createGroup(data);
    state = state.copyWith(isLoading: false);

    result.when(
      success: (_) {
        context.pop();
        ref.read(groupsVMProvider.notifier).loadGroups(GroupFilters());
      },
      failure: (error) => _mapErrorToMessage(error),
    );
  }

  void _mapErrorToMessage(CreateGroupError error) {
    switch (error) {
      case CreateGroupError.imagesNotUploaded:
        state = state.copyWith(error: CreateGroupError.imagesNotUploaded);
      case CreateGroupError.serverError:
        state = state.copyWith(error: CreateGroupError.serverError);
      case CreateGroupError.unknown:
        state = state.copyWith(error: CreateGroupError.unknown);
    }
  }
}
