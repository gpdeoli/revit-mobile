import 'package:revit_mobile/src/vehicle/domain/inputs/vehicle_filters.dart';
import 'package:revit_mobile/src/vehicle/domain/vehicle.dart';

class VehiclesState {
  const VehiclesState({
    this.vehicles = const [],
    this.filters = const VehicleFilters(),
    this.currentPage = 1,
    this.totalPages = 1,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.errorMessage,
  });

  final List<Vehicle> vehicles;
  final VehicleFilters filters;
  final int currentPage;
  final int totalPages;
  final bool isLoading;
  final bool isLoadingMore;
  final String? errorMessage;

  VehiclesState copyWith({
    List<Vehicle>? vehicles,
    VehicleFilters? filters,
    int? currentPage,
    int? totalPages,
    bool? isLoading,
    bool? isLoadingMore,
    String? errorMessage,
  }) {
    return VehiclesState(
      vehicles: vehicles ?? this.vehicles,
      filters: filters ?? this.filters,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

