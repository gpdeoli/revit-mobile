import 'dart:io';

import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/create_vehicle_error.dart';

class CreateVehicleState {
  const CreateVehicleState({
    this.nickname = '',
    this.brand = '',
    this.model = '',
    this.year,
    this.version = '',
    this.mainPhoto,
    this.mainPhotoImage,
    this.isFormValid = false,
    this.isLoading = false,
    this.error,
  });

  final String nickname;
  final String brand;
  final String model;
  final int? year;
  final String version;
  final ImageMimetypes? mainPhoto;
  final File? mainPhotoImage;
  final bool isFormValid;
  final bool isLoading;
  final CreateVehicleError? error;

  CreateVehicleState copyWith({
    String? nickname,
    String? brand,
    String? model,
    int? year,
    String? version,
    ImageMimetypes? mainPhoto,
    File? mainPhotoImage,
    bool? isFormValid,
    bool? isLoading,
    CreateVehicleError? error,
    bool clearMainPhoto = false,
    bool clearMainPhotoImage = false,
  }) {
    return CreateVehicleState(
      nickname: nickname ?? this.nickname,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      year: year ?? this.year,
      version: version ?? this.version,
      mainPhoto: clearMainPhoto ? null : (mainPhoto ?? this.mainPhoto),
      mainPhotoImage: clearMainPhotoImage
          ? null
          : (mainPhotoImage ?? this.mainPhotoImage),
      isFormValid: isFormValid ?? this.isFormValid,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}
