import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/vehicle_providers.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/add_vehicle_photo_error.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/delete_vehicle_error.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/get_vehicle_details_error.dart';
import 'package:revit_mobile/src/vehicle/presentation/vehicle_details/vehicle_details_state.dart';

class VehicleDetailsViewModel extends Notifier<VehicleDetailsState> {
  VehicleDetailsViewModel(this.vehicleId);

  final int vehicleId;
  late final _vehicleRepository = ref.read(vehicleRepositoryProvider);

  @override
  VehicleDetailsState build() {
    Future.microtask(() => loadVehicleDetails());
    return const VehicleDetailsState();
  }

  Future<void> loadVehicleDetails() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    final result = await _vehicleRepository.fetchVehicleDetails(vehicleId);

    result.when(
      success: (details) {
        state = state.copyWith(vehicleDetails: details, isLoading: false);
      },
      failure: (error) {
        state = state.copyWith(isLoading: false);
        _mapErrorToMessage(error);
      },
    );
  }

  void _mapErrorToMessage(GetVehicleDetailsError error) {
    switch (error) {
      case GetVehicleDetailsError.serverError:
        state = state.copyWith(errorMessage: 'Erro ao conectar ao servidor');
        break;
      case GetVehicleDetailsError.notFound:
        state = state.copyWith(errorMessage: 'Veículo não encontrado');
        break;
      case GetVehicleDetailsError.unknown:
        state = state.copyWith(
          errorMessage:
              'Ocorreu um erro inesperado. Tente novamente mais tarde',
        );
        break;
    }
  }

  Future<void> deleteVehicle(BuildContext context) async {
    final result = await _vehicleRepository.deleteVehicle(vehicleId);

    if (!context.mounted) return;

    result.when(
      success: (_) {
        ref.read(vehiclesVMProvider.notifier).loadVehicles();
        context.goNamed(Routes.vehicles);
        CustomSnackbar.show(
          context,
          'Veículo deletado com sucesso',
          isError: false,
        );
      },
      failure: (error) {
        _mapDeleteErrorToMessage(context, error);
      },
    );
  }

  void _mapDeleteErrorToMessage(
    BuildContext context,
    DeleteVehicleError error,
  ) {
    String message;
    switch (error) {
      case DeleteVehicleError.serverError:
        message = 'Erro ao conectar ao servidor';
        break;
      case DeleteVehicleError.notFound:
        message = 'Veículo não encontrado';
        break;
      case DeleteVehicleError.unknown:
        message = 'Ocorreu um erro inesperado. Tente novamente mais tarde';
        break;
    }
    CustomSnackbar.show(context, message, isError: true);
  }

  Future<void> addVehiclePhoto(
    BuildContext context,
    File photoFile,
    ImageMimetypes contentType,
  ) async {
    final result = await _vehicleRepository.addVehiclePhoto(
      vehicleId,
      photoFile,
      contentType,
    );

    if (!context.mounted) return;

    result.when(
      success: (_) {
        loadVehicleDetails();
        CustomSnackbar.show(
          context,
          'Foto adicionada com sucesso',
          isError: false,
        );
      },
      failure: (error) {
        _mapAddPhotoErrorToMessage(context, error);
      },
    );
  }

  void _mapAddPhotoErrorToMessage(
    BuildContext context,
    AddVehiclePhotoError error,
  ) {
    String message;
    switch (error) {
      case AddVehiclePhotoError.serverError:
        message = 'Erro ao conectar ao servidor';
        break;
      case AddVehiclePhotoError.imagesNotUploaded:
        message = 'Erro ao fazer upload da foto. Tente novamente';
        break;
      case AddVehiclePhotoError.unknown:
        message = 'Ocorreu um erro inesperado. Tente novamente mais tarde';
        break;
    }
    CustomSnackbar.show(context, message, isError: true);
  }
}
