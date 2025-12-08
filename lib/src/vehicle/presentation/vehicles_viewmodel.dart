import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/vehicle_providers.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/get_vehicles_error.dart';
import 'package:revit_mobile/src/vehicle/domain/inputs/vehicle_filters.dart';
import 'package:revit_mobile/src/vehicle/presentation/vehicles_state.dart';

class VehiclesViewModel extends Notifier<VehiclesState> {
  late final _vehicleRepository = ref.read(vehicleRepositoryProvider);

  @override
  VehiclesState build() {
    Future.microtask(() => loadVehicles());
    return const VehiclesState();
  }

  Future<void> loadVehicles() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    final filters = VehicleFilters(page: 1, limit: 5);
    final result = await _vehicleRepository.fetchVehicles(filters);

    result.when(
      success: (response) {
        state = state.copyWith(
          vehicles: response.vehicles,
          filters: filters,
          currentPage: response.currentPage,
          totalPages: response.totalPages,
          isLoading: false,
        );
      },
      failure: (error) {
        state = state.copyWith(isLoading: false);
        _mapErrorToMessage(error);
      },
    );
  }

  Future<void> loadMoreVehicles() async {
    if (state.isLoadingMore || state.currentPage >= state.totalPages) {
      return;
    }

    state = state.copyWith(isLoadingMore: true);

    final filters = state.filters.copyWith(page: state.currentPage + 1);
    final result = await _vehicleRepository.fetchVehicles(filters);

    result.when(
      success: (response) {
        state = state.copyWith(
          vehicles: [...state.vehicles, ...response.vehicles],
          filters: filters,
          currentPage: response.currentPage,
          isLoadingMore: false,
        );
      },
      failure: (error) {
        state = state.copyWith(isLoadingMore: false);
        _mapErrorToMessage(error);
      },
    );
  }

  void _mapErrorToMessage(GetVehiclesError error) {
    switch (error) {
      case GetVehiclesError.serverError:
        state = state.copyWith(errorMessage: 'Erro ao conectar ao servidor');
        break;
      case GetVehiclesError.unknown:
        state = state.copyWith(
          errorMessage:
              'Ocorreu um erro inesperado. Tente novamente mais tarde',
        );
        break;
    }
  }
}
