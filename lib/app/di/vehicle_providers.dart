import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/src/vehicle/data/datasources/vehicle_service.dart';
import 'package:revit_mobile/src/vehicle/data/repositories/remote_vehicle_repository.dart';
import 'package:revit_mobile/src/vehicle/domain/repositories/vehicle_repository.dart';
import 'package:revit_mobile/src/vehicle/presentation/create_vehicle/create_vehicle_state.dart';
import 'package:revit_mobile/src/vehicle/presentation/create_vehicle/create_vehicle_viewmodel.dart';
import 'package:revit_mobile/src/vehicle/presentation/vehicle_details/vehicle_details_state.dart';
import 'package:revit_mobile/src/vehicle/presentation/vehicle_details/vehicle_details_viewmodel.dart';
import 'package:revit_mobile/src/vehicle/presentation/vehicles_state.dart';
import 'package:revit_mobile/src/vehicle/presentation/vehicles_viewmodel.dart';

final vehicleServiceProvider = Provider<VehicleService>(
  (ref) => VehicleService(ref.read(apiClientProvider)),
);

final vehicleRepositoryProvider = Provider<IVehicleRepository>(
  (ref) => RemoteVehicleRepository(
    ref.read(vehicleServiceProvider),
    ref.read(s3ServiceProvider),
  ),
);

final vehiclesVMProvider = NotifierProvider<VehiclesViewModel, VehiclesState>(
  () => VehiclesViewModel(),
);

final createVehicleVMProvider =
    NotifierProvider.autoDispose<CreateVehicleViewModel, CreateVehicleState>(
      () => CreateVehicleViewModel(),
    );

final vehicleDetailsVMProvider = NotifierProvider.autoDispose
    .family<VehicleDetailsViewModel, VehicleDetailsState, int>(
  VehicleDetailsViewModel.new,
);
