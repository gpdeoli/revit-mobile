import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart' as gl;
import 'package:go_router/go_router.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:revit_mobile/app/di/maps_provider.dart';
import 'package:revit_mobile/app/di/route_providers.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/maps/domain/route_path.dart';
import 'package:revit_mobile/src/maps/domain/start_route_received.dart';
import 'package:revit_mobile/src/maps/domain/user_location.dart';
import 'package:revit_mobile/src/route/presentation/route_invite/widgets/route_invite_dialog.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';

class RoutePreviewPage extends ConsumerStatefulWidget {
  final RoutePath routePath;
  final int routeId;
  final bool isGuest;

  const RoutePreviewPage({
    super.key,
    required this.routePath,
    required this.routeId,
    this.isGuest = false,
  });

  @override
  ConsumerState<RoutePreviewPage> createState() => _RoutePreviewPageState();
}

class _RoutePreviewPageState extends ConsumerState<RoutePreviewPage> {
  MapboxMap? map;
  PolylineAnnotationManager? polylineManager;
  CircleAnnotationManager? circleManager;
  CircleAnnotationManager? userAnnotationManager;
  StreamSubscription<gl.Position>? _positionStream;
  StreamSubscription<UserLocation>? _userMovedSubscription;
  StreamSubscription<StartRouteReceived>? _startRouteReceivedSubscription;
  final Map<int, UserLocation> _nearbyUsers = {};
  final Set<String> _userAnnotationIds = {};
  bool _isFollowingUser = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(routePreviewVMProvider.notifier)
          .initialize(widget.routePath, widget.routeId, widget.isGuest);
      _setupMap();
      _setupPositionTracking();
      _listenToUserMoved();
      if (widget.isGuest) {
        _listenToStartRouteReceived();
      }
    });
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    _userMovedSubscription?.cancel();
    _startRouteReceivedSubscription?.cancel();
    super.dispose();
  }

  Future<void> _setupMap() async {
    if (map == null) return;

    map?.scaleBar.updateSettings(ScaleBarSettings(enabled: false));
    map?.compass.updateSettings(CompassSettings(enabled: false));
    polylineManager = await map?.annotations.createPolylineAnnotationManager();
    circleManager = await map?.annotations.createCircleAnnotationManager();
    userAnnotationManager = await map?.annotations
        .createCircleAnnotationManager();

    _drawRoute();
    _addMarkers();
    _fitBounds();
  }

  Future<void> _drawRoute() async {
    if (polylineManager == null || widget.routePath.geometry.isEmpty) return;

    final coordinates = widget.routePath.geometry
        .map((coord) => Position(coord.longitude, coord.latitude))
        .toList();

    final lineString = LineString(coordinates: coordinates);

    await polylineManager?.create(
      PolylineAnnotationOptions(
        geometry: lineString,
        lineColor: AppColors.orange500.toARGB32(),
        lineWidth: 4.0,
      ),
    );
  }

  Future<void> _addMarkers() async {
    if (circleManager == null) return;

    final colorScheme = Theme.of(context).colorScheme;

    // Origin marker - branco no centro, borda preta
    await circleManager?.create(
      CircleAnnotationOptions(
        geometry: Point(
          coordinates: Position(
            widget.routePath.origin.longitude,
            widget.routePath.origin.latitude,
          ),
        ),
        circleRadius: 12.0,
        circleColor: Colors.white.toARGB32(),
        circleStrokeColor: Colors.black.toARGB32(),
        circleStrokeWidth: 3.0,
      ),
    );

    // Destination marker - primaryColor no centro, borda branca
    await circleManager?.create(
      CircleAnnotationOptions(
        geometry: Point(
          coordinates: Position(
            widget.routePath.destination.longitude,
            widget.routePath.destination.latitude,
          ),
        ),
        circleRadius: 12.0,
        circleColor: colorScheme.primary.toARGB32(),
        circleStrokeColor: Colors.white.toARGB32(),
        circleStrokeWidth: 3.0,
      ),
    );
  }

  Future<void> _fitBounds() async {
    if (map == null || widget.routePath.geometry.isEmpty) return;

    final coordinates = widget.routePath.geometry;
    final lats = coordinates.map((c) => c.latitude).toList();
    final lngs = coordinates.map((c) => c.longitude).toList();

    final minLat = lats.reduce((a, b) => a < b ? a : b);
    final maxLat = lats.reduce((a, b) => a > b ? a : b);
    final minLng = lngs.reduce((a, b) => a < b ? a : b);
    final maxLng = lngs.reduce((a, b) => a > b ? a : b);

    // Calculate center
    final centerLat = (minLat + maxLat) / 2;
    final centerLng = (minLng + maxLng) / 2;

    // Calculate approximate zoom based on bounds
    final latDiff = maxLat - minLat;
    final lngDiff = maxLng - minLng;
    final maxDiff = latDiff > lngDiff ? latDiff : lngDiff;

    double zoom = 12.0;
    if (maxDiff > 0.1) {
      zoom = 10.0;
    } else if (maxDiff > 0.05) {
      zoom = 11.0;
    } else if (maxDiff < 0.01) {
      zoom = 14.0;
    }

    await map?.flyTo(
      CameraOptions(
        center: Point(coordinates: Position(centerLng, centerLat)),
        zoom: zoom,
      ),
      null,
    );
  }

  Future<void> _setupPositionTracking() async {
    try {
      // Enviar localização inicial
      final initialPosition = await gl.Geolocator.getCurrentPosition();
      if (mounted) {
        ref
            .read(routePreviewVMProvider.notifier)
            .sendUserLocationIfNeeded(
              initialPosition.latitude,
              initialPosition.longitude,
            );
      }

      gl.LocationSettings locationSettings = gl.LocationSettings(
        accuracy: gl.LocationAccuracy.bestForNavigation,
        distanceFilter: 10,
      );

      _positionStream?.cancel();
      _positionStream =
          gl.Geolocator.getPositionStream(
            locationSettings: locationSettings,
          ).listen((gl.Position position) {
            if (!mounted) return;

            // Enviar localização via websocket
            ref
                .read(routePreviewVMProvider.notifier)
                .sendUserLocationIfNeeded(
                  position.latitude,
                  position.longitude,
                );

            final state = ref.read(routePreviewVMProvider);
            if (state.isRouteActive && _isFollowingUser) {
              _updateCameraToUserPosition(position);
            }
          });
    } catch (e) {
      print('Error setting up position tracking: $e');
    }
  }

  void _listenToUserMoved() {
    final webSocketRepository = ref.read(webSocketRepositoryProvider);

    _userMovedSubscription?.cancel();
    _userMovedSubscription = webSocketRepository.userMovedStream.listen(
      (userLocation) {
        if (!mounted) return;
        _nearbyUsers[userLocation.userId] = userLocation;
        _updateNearbyUsersOnMap();
      },
      onError: (error) {
        print('Error listening to user moved: $error');
      },
    );
  }

  Future<void> _updateNearbyUsersOnMap() async {
    if (userAnnotationManager == null || map == null) return;

    try {
      await userAnnotationManager?.deleteAll();
      _userAnnotationIds.clear();

      if (_nearbyUsers.isEmpty) return;

      for (final userLocation in _nearbyUsers.values) {
        final point = Point(
          coordinates: Position(userLocation.lng, userLocation.lat),
        );

        try {
          final annotationId = await userAnnotationManager?.create(
            CircleAnnotationOptions(
              geometry: point,
              circleRadius: 8.0,
              circleColor: AppColors.blue400.toARGB32(),
              circleStrokeColor: Colors.white.toARGB32(),
              circleStrokeWidth: 2.0,
            ),
          );

          if (annotationId != null) {
            _userAnnotationIds.add(annotationId.toString());
          }
        } catch (e) {
          print(
            'Erro ao criar anotação para usuário ${userLocation.userId}: $e',
          );
        }
      }
    } catch (e) {
      print('Erro ao atualizar marcadores de usuários: $e');
    }
  }

  void _listenToStartRouteReceived() {
    final webSocketRepository = ref.read(webSocketRepositoryProvider);

    _startRouteReceivedSubscription?.cancel();
    _startRouteReceivedSubscription = webSocketRepository
        .startRouteReceivedStream
        .listen(
          (startRouteReceived) {
            if (!mounted) return;
            final state = ref.read(routePreviewVMProvider);
            // Verificar se o routeId corresponde
            if (state.routeId == startRouteReceived.routeId) {
              // Iniciar a rota automaticamente
              _startRouteAsGuest();
            }
          },
          onError: (error) {
            print('Error listening to start route received: $error');
          },
        );
  }

  Future<void> _startRouteAsGuest() async {
    try {
      final currentPosition = await gl.Geolocator.getCurrentPosition();
      if (!mounted) return;

      ref.read(routePreviewVMProvider.notifier).startRouteAsGuest();
      _isFollowingUser = true;

      await _updateCameraToUserPosition(currentPosition);
    } catch (e) {
      if (!mounted) return;
      CustomSnackbar.show(
        context,
        'Erro ao obter localização. Tente novamente.',
        isError: true,
      );
    }
  }

  Future<void> _updateCameraToUserPosition(gl.Position position) async {
    if (map == null) return;

    final bearing = position.heading.isNaN || position.heading < 0
        ? null
        : position.heading;

    await map?.flyTo(
      CameraOptions(
        center: Point(
          coordinates: Position(position.longitude, position.latitude),
        ),
        zoom: 18.0,
        pitch: 60.0,
        bearing: bearing,
      ),
      null,
    );
  }

  Future<void> _startRoute() async {
    try {
      final currentPosition = await gl.Geolocator.getCurrentPosition();
      if (!mounted) return;

      await ref.read(routePreviewVMProvider.notifier).startRoute();
      if (!mounted) return;

      _isFollowingUser = true;

      await _updateCameraToUserPosition(currentPosition);
    } catch (e) {
      if (!mounted) return;
      CustomSnackbar.show(
        context,
        'Erro ao obter localização. Tente novamente.',
        isError: true,
      );
    }
  }

  Future<void> _leaveRoute() async {
    try {
      final currentPosition = await gl.Geolocator.getCurrentPosition();
      if (!mounted) return;

      await ref
          .read(routePreviewVMProvider.notifier)
          .leaveRoute(currentPosition.latitude, currentPosition.longitude);
      if (!mounted) return;

      _isFollowingUser = false;

      await _fitBounds();
    } catch (e) {
      if (!mounted) return;
      CustomSnackbar.show(
        context,
        'Erro ao sair da rota. Tente novamente.',
        isError: true,
      );
    }
  }

  Future<void> _finishRoute() async {
    try {
      final currentPosition = await gl.Geolocator.getCurrentPosition();
      if (!mounted) return;

      await ref
          .read(routePreviewVMProvider.notifier)
          .finishRoute(currentPosition.latitude, currentPosition.longitude);
      if (!mounted) return;

      _isFollowingUser = false;

      // Voltar para MapsPage
      context.pop();
    } catch (e) {
      if (!mounted) return;
      CustomSnackbar.show(
        context,
        'Erro ao concluir rota. Tente novamente.',
        isError: true,
      );
    }
  }

  String _formatDistance(double distanceInMeters) {
    if (distanceInMeters < 1000) {
      return '${distanceInMeters.toInt()} m';
    }
    return '${(distanceInMeters / 1000).toStringAsFixed(1)} km';
  }

  String _formatDuration(double durationInSeconds) {
    final hours = (durationInSeconds / 3600).floor();
    final minutes = ((durationInSeconds % 3600) / 60).floor();

    if (hours > 0) {
      return '${hours}h ${minutes}min';
    }
    return '${minutes}min';
  }

  Future<void> _showInviteDialog() async {
    try {
      final currentPosition = await gl.Geolocator.getCurrentPosition();
      if (!mounted) return;

      await showDialog(
        context: context,
        builder: (dialogContext) => RouteInviteDialog(
          latitude: currentPosition.latitude,
          longitude: currentPosition.longitude,
          onConfirm: (selectedUserIds, selectedFriendIds) {
            // TODO: Implementar convite de usuários
            final totalInvited =
                selectedUserIds.length + selectedFriendIds.length;
            if (totalInvited > 0) {
              CustomSnackbar.show(
                context,
                '$totalInvited usuário(s) convidado(s)!',
                isError: false,
              );
            }
          },
        ),
      );
    } catch (e) {
      if (!mounted) return;
      CustomSnackbar.show(
        context,
        'Erro ao obter localização. Tente novamente.',
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final state = ref.watch(routePreviewVMProvider);

    return PopScope(
      canPop: !state.isRouteActive,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && state.isRouteActive) {
          _leaveRoute();

          context.pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(state.isRouteActive ? 'Em Rota' : 'Preview da Rota'),
          leading: state.isRouteActive
              ? IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () {
                    _leaveRoute();
                    context.pop();
                  },
                )
              : null,
        ),
        body: Stack(
          children: [
            Positioned.fill(
              child: MapWidget(
                styleUri: Theme.of(context).brightness == Brightness.dark
                    ? MapboxStyles.DARK
                    : MapboxStyles.LIGHT,
                onMapCreated: (controller) {
                  map = controller;
                  _setupMap();
                },
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.r),
                    topRight: Radius.circular(20.r),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(26),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _InfoCard(
                              icon: Icons.route,
                              label: 'Distância',
                              value: _formatDistance(
                                state.routePath?.distance ?? 0,
                              ),
                            ),
                            _InfoCard(
                              icon: Icons.access_time,
                              label: 'Duração',
                              value: _formatDuration(
                                state.routePath?.duration ?? 0,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        if (state.isRouteActive)
                          Column(
                            children: [
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  onPressed: _finishRoute,
                                  icon: const Icon(Icons.check_circle),
                                  label: const Text('Concluir Rota'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.orange500,
                                    foregroundColor: Colors.white,
                                    padding: EdgeInsets.symmetric(
                                      vertical: 16.h,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 12.h),
                              SizedBox(
                                width: double.infinity,
                                child: OutlinedButton.icon(
                                  onPressed: _leaveRoute,
                                  icon: const Icon(Icons.stop),
                                  label: const Text('Sair da Rota'),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.red,
                                    padding: EdgeInsets.symmetric(
                                      vertical: 16.h,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        else
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: _startRoute,
                                  icon: const Icon(Icons.play_arrow),
                                  label: const Text('Iniciar Rota'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.orange500,
                                    foregroundColor: Colors.white,
                                    padding: EdgeInsets.symmetric(
                                      vertical: 16.h,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: _showInviteDialog,
                                  icon: const Icon(Icons.person_add),
                                  label: const Text('Convidar'),
                                  style: OutlinedButton.styleFrom(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 16.h,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Icon(icon, color: colorScheme.primary),
        SizedBox(height: 4.h),
        Text(
          value,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: colorScheme.onSurface.withAlpha(150),
          ),
        ),
      ],
    );
  }
}
