import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/src/route/data/datasources/route_service.dart';
import 'package:revit_mobile/src/route/data/repositories/remote_route_repository.dart';
import 'package:revit_mobile/src/route/domain/repositories/route_repository.dart';
import 'package:revit_mobile/src/route/presentation/route_preview/route_preview_state.dart';
import 'package:revit_mobile/src/route/presentation/route_preview/route_preview_viewmodel.dart';

final _routeServiceProvider = Provider<RouteService>(
  (ref) => RouteService(ref.read(apiClientProvider)),
);

final routeRepositoryProvider = Provider<RouteRepository>(
  (ref) => RemoteRouteRepository(ref.read(_routeServiceProvider)),
);

final routePreviewVMProvider =
    NotifierProvider.autoDispose<RoutePreviewViewModel, RoutePreviewState>(
      RoutePreviewViewModel.new,
    );
