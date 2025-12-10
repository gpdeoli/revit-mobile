import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/vehicle_providers.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/create_vehicle_error.dart';
import 'package:revit_mobile/src/vehicle/domain/inputs/create_vehicle_data.dart';
import 'package:revit_mobile/src/vehicle/presentation/create_vehicle/create_vehicle_state.dart';

class CreateVehicleViewModel extends Notifier<CreateVehicleState> {
  late final _vehicleRepository = ref.read(vehicleRepositoryProvider);

  @override
  CreateVehicleState build() => const CreateVehicleState();

  void setNickname(String? value) {
    state = state.copyWith(nickname: value ?? '');
    _validateForm();
  }

  void setBrand(String? value) {
    state = state.copyWith(brand: value ?? '');
    _validateForm();
  }

  void setModel(String? value) {
    state = state.copyWith(model: value ?? '');
    _validateForm();
  }

  void setYear(int? value) {
    state = state.copyWith(year: value);
    _validateForm();
  }

  void setVersion(String? value) {
    state = state.copyWith(version: value ?? '');
  }

  void setMainPhoto(ImageMimetypes? mainPhoto) {
    state = state.copyWith(
      mainPhoto: mainPhoto,
      clearMainPhoto: mainPhoto == null,
    );
  }

  void setMainPhotoImage(File? file) {
    state = state.copyWith(
      mainPhotoImage: file,
      clearMainPhotoImage: file == null,
    );
  }

  void _validateForm() {
    final isFormValid =
        _nickname.isNotEmpty &&
        _brand.isNotEmpty &&
        _model.isNotEmpty &&
        _year != null &&
        _year! > 1900 &&
        _year! <= DateTime.now().year + 1;

    state = state.copyWith(isFormValid: isFormValid);
  }

  String get _nickname => state.nickname.trim();
  String get _brand => state.brand.trim();
  String get _model => state.model.trim();
  int? get _year => state.year;
  String get _version => state.version.trim();

  String? validateNickname(String? value) {
    final trimmedValue = value?.trim();
    if (trimmedValue == null || trimmedValue.isEmpty) {
      return 'O apelido do veículo é obrigatório';
    }
    return null;
  }

  String? validateBrand(String? value) {
    final trimmedValue = value?.trim();
    if (trimmedValue == null || trimmedValue.isEmpty) {
      return 'A marca é obrigatória';
    }
    return null;
  }

  String? validateModel(String? value) {
    final trimmedValue = value?.trim();
    if (trimmedValue == null || trimmedValue.isEmpty) {
      return 'O modelo é obrigatório';
    }
    return null;
  }

  String? validateYear(int? value) {
    if (value == null) {
      return 'O ano é obrigatório';
    }
    if (value < 1900) {
      return 'Ano inválido';
    }
    if (value > DateTime.now().year + 1) {
      return 'Ano não pode ser no futuro';
    }
    return null;
  }

  Future<void> createVehicle(BuildContext context) async {
    if (!state.isFormValid) return;

    state = state.copyWith(isLoading: true, error: null);

    final data = CreateVehicleData(
      nickname: _nickname,
      brand: _brand,
      model: _model,
      year: _year!,
      version: _version.isEmpty ? null : _version,
      mainPhotoContentType: state.mainPhoto,
      mainPhotoImage: state.mainPhotoImage,
    );

    final result = await _vehicleRepository.createVehicle(data);
    state = state.copyWith(isLoading: false);

    result.when(
      success: (_) {
        // Recarregar lista de veículos
        ref.read(vehiclesVMProvider.notifier).loadVehicles();
        context.pop();
      },
      failure: (error) => _mapErrorToMessage(error),
    );
  }

  void _mapErrorToMessage(CreateVehicleError error) {
    switch (error) {
      case CreateVehicleError.imagesNotUploaded:
        state = state.copyWith(error: CreateVehicleError.imagesNotUploaded);
        break;
      case CreateVehicleError.serverError:
        state = state.copyWith(error: CreateVehicleError.serverError);
        break;
      case CreateVehicleError.unknown:
        state = state.copyWith(error: CreateVehicleError.unknown);
        break;
    }
  }
}
