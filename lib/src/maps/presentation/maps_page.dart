import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' as s;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart' as gl;
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:revit_mobile/app/di/maps_provider.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/maps/domain/place.dart';
import 'package:revit_mobile/src/maps/domain/user_location.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/src/maps/domain/route_creation_result.dart';
import 'package:revit_mobile/src/route/presentation/route_invite/widgets/route_invite_popup.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class MapsPage extends ConsumerStatefulWidget {
  const MapsPage({super.key});

  @override
  ConsumerState<MapsPage> createState() => _MapsPageState();
}

class _MapsPageState extends ConsumerState<MapsPage> {
  MapboxMap? map;
  final TextEditingController _searchController = TextEditingController();
  PointAnnotationManager? annotationManager;
  CircleAnnotationManager? userAnnotationManager;
  final Set<String> _userAnnotationIds = {};

  StreamSubscription? userPositionStream;

  @override
  void initState() {
    _setupPositionTracking();
    super.initState();

    _searchController.addListener(() {
      if (!mounted) return;
      ref.read(mapVMProvider.notifier).searchPlaces(_searchController.text);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _updateMapStyle();
  }

  @override
  void dispose() {
    userPositionStream?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final state = ref.watch(mapVMProvider);

    _listenToSearchPlacesError();
    _listenToGetRouteError();
    _listenToWebSocketError();
    _listenToNearbyUsers();
    _listenToRouteInvite();

    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Positioned.fill(
          child: MapWidget(
            styleUri: Theme.of(context).brightness == Brightness.dark
                ? MapboxStyles.DARK
                : MapboxStyles.LIGHT,
            onMapCreated: _onMapCreated,
          ),
        ),

        Positioned(
          top: 40,
          left: 20,
          right: 20,
          child: Column(
            children: [
              TextInput(
                controller: _searchController,
                onValueChanged: ref.read(mapVMProvider.notifier).setPlaceQuery,
                suffixIcon: IconButton(
                  onPressed: () {
                    _searchController.clear();
                    ref.read(mapVMProvider.notifier).setPlaceQuery('');
                  },
                  icon: Icon(Icons.clear),
                ),
                hintText: 'Pra onde dessa vez?',
              ),
              if (state.suggestions.isNotEmpty)
                Material(
                  elevation: 4,
                  borderRadius: BorderRadius.circular(8),
                  child: ListView(
                    shrinkWrap: true,
                    children: state.suggestions.map((place) {
                      return ListTile(
                        title: Text(place.fullAddress ?? 'Endereço'),
                        onTap: () async => await _selectPlace(place),
                      );
                    }).toList(),
                  ),
                ),
            ],
          ),
        ),

        Positioned(
          bottom: 40,
          right: 20,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FloatingActionButton(
                heroTag: 'recenter_camera_fab',
                backgroundColor: colorScheme.surface,
                onPressed: _recenterCamera,
                child: Icon(Icons.my_location, color: colorScheme.onSurface),
              ),
              if (state.selectedPlace != null)
                Padding(
                  padding: EdgeInsets.only(bottom: 16.h),
                  child: FloatingActionButton.extended(
                    heroTag: 'create_route_fab',
                    backgroundColor: AppColors.orange500,
                    foregroundColor: Colors.white,
                    onPressed: () => _createRoute(context),
                    icon: const Icon(Icons.route),
                    label: const Text('Criar Rota'),
                  ),
                ),
            ],
          ),
        ),
        // Popup de convite de rota
        if (state.currentRouteInvite != null)
          RouteInvitePopup(
            routeInvite: state.currentRouteInvite!,
            onAccept: () => _acceptRouteInvite(context),
            onDecline: () {
              ref.read(mapVMProvider.notifier).clearRouteInvite();
            },
            onDismiss: () {
              ref.read(mapVMProvider.notifier).clearRouteInvite();
            },
          ),
      ],
    );
  }

  void _onMapCreated(MapboxMap controller) async {
    map = controller;

    map?.attribution.updateSettings(AttributionSettings(enabled: false));
    map?.location.updateSettings(LocationComponentSettings(enabled: true));
    map?.compass.updateSettings(CompassSettings(enabled: false));
    map?.scaleBar.updateSettings(ScaleBarSettings(enabled: false));

    map?.setOnMapMoveListener(_onMapMoved);

    annotationManager = await map?.annotations.createPointAnnotationManager();
    userAnnotationManager = await map?.annotations
        .createCircleAnnotationManager();
  }

  Future<void> _setupPositionTracking() async {
    bool serviceEnabled;
    gl.LocationPermission permission;

    serviceEnabled = await gl.Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await gl.Geolocator.checkPermission();
    if (permission == gl.LocationPermission.denied) {
      permission = await gl.Geolocator.requestPermission();
      if (permission == gl.LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == gl.LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }
    final initialPosition = await gl.Geolocator.getCurrentPosition();
    ref
        .read(mapVMProvider.notifier)
        .sendUserLocationIfNeeded(
          initialPosition.latitude,
          initialPosition.longitude,
        );

    gl.LocationSettings locationSettings = gl.LocationSettings(
      accuracy: gl.LocationAccuracy.bestForNavigation,
      distanceFilter: const int.fromEnvironment(
        "DISTANCE_FILTER",
        defaultValue: 50,
      ),
    );

    userPositionStream?.cancel();
    userPositionStream =
        gl.Geolocator.getPositionStream(
          locationSettings: locationSettings,
        ).listen((gl.Position position) {
          ref
              .read(mapVMProvider.notifier)
              .sendUserLocationIfNeeded(position.latitude, position.longitude);
          if (!ref.read(mapVMProvider).followUser) return;
          ref.read(mapVMProvider.notifier).setIgnoreCameraMove(true);
          map?.flyTo(
            CameraOptions(
              center: Point(
                coordinates: Position(position.longitude, position.latitude),
              ),
              zoom: 17,
            ),
            null,
          );
        });
    ref.read(mapVMProvider.notifier).setIgnoreCameraMove(false);
  }

  void _updateMapStyle() {
    if (map == null) return;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    map?.loadStyleURI(isDark ? MapboxStyles.DARK : MapboxStyles.LIGHT);
  }

  void _listenToSearchPlacesError() {
    ref.listen<String?>(
      mapVMProvider.select((state) => state.errorSearchingPlaces),
      (previous, next) {
        if (next != null) {
          CustomSnackbar.show(context, next, isError: true);
        }
      },
    );
  }

  void _listenToGetRouteError() {
    ref.listen<String?>(
      mapVMProvider.select((state) => state.errorGettingRoute),
      (previous, next) {
        if (next != null) {
          CustomSnackbar.show(context, next, isError: true);
        }
      },
    );
  }

  void _listenToWebSocketError() {
    ref.listen<String?>(
      mapVMProvider.select((state) => state.errorWebSocketConnection),
      (previous, next) {
        if (next != null && next != previous) {
          CustomSnackbar.show(context, next, isError: true);
        }
      },
    );
  }

  void _listenToNearbyUsers() {
    ref.listen<Map<int, UserLocation>>(
      mapVMProvider.select((state) => state.nearbyUsers),
      (previous, next) {
        _updateNearbyUsersOnMap(next);
      },
    );
  }

  void _listenToRouteInvite() {
    ref.listen(mapVMProvider.select((state) => state.currentRouteInvite), (
      previous,
      next,
    ) {
      // O popup será exibido automaticamente quando currentRouteInvite não for null
    });
  }

  Future<void> _acceptRouteInvite(BuildContext context) async {
    try {
      final currentPosition = await gl.Geolocator.getCurrentPosition();
      if (!mounted) return;

      final result = await ref
          .read(mapVMProvider.notifier)
          .acceptRouteInvite(
            currentPosition.latitude,
            currentPosition.longitude,
          );

      if (!mounted) return;

      result.when(
        success: (routeCreationResult) {
          context.push('/route/preview', extra: routeCreationResult);
        },
        failure: (errorMessage) {
          CustomSnackbar.show(context, errorMessage, isError: true);
        },
      );
    } catch (e) {
      if (!mounted) return;
      CustomSnackbar.show(
        context,
        'Erro ao aceitar convite. Tente novamente.',
        isError: true,
      );
    }
  }

  Future<void> _selectPlace(Place place) async {
    _searchController.clear();
    ref.read(mapVMProvider.notifier).setPlaceQuery('');
    ref.read(mapVMProvider.notifier).selectPlace(place);
    map?.flyTo(
      CameraOptions(
        center: Point(coordinates: Position(place.longitude, place.latitude)),
        zoom: 17,
      ),
      null,
    );

    await _addMarker(place.latitude, place.longitude);
    if (!mounted) return;
  }

  Future<void> _addMarker(double latitude, double longitude) async {
    final point = Point(coordinates: Position(longitude, latitude));

    annotationManager?.deleteAll();
    await annotationManager?.create(
      PointAnnotationOptions(
        geometry: point,
        iconSize: 0.15,
        image: await _loadAssetImage('assets/images/map-pin.png'),
      ),
    );
  }

  Future<Uint8List> _loadAssetImage(String path) async {
    final byteData = await s.rootBundle.load(path);
    return byteData.buffer.asUint8List();
  }

  Future<void> _recenterCamera() async {
    final position = await gl.Geolocator.getCurrentPosition();
    if (!mounted) return;

    ref.read(mapVMProvider.notifier).setFollowUser(true);
    ref.read(mapVMProvider.notifier).setIgnoreCameraMove(true);

    map?.flyTo(
      CameraOptions(
        center: Point(
          coordinates: Position(position.longitude, position.latitude),
        ),
        zoom: 17,
      ),
      null,
    );

    if (!mounted) return;
    ref.read(mapVMProvider.notifier).setIgnoreCameraMove(false);
  }

  void _onMapMoved(MapContentGestureContext gesture) {
    if (!mounted) return;
    if (ref.read(mapVMProvider).ignoreCameraMove) return;

    ref.read(mapVMProvider.notifier).setFollowUser(false);
  }

  Future<void> _updateNearbyUsersOnMap(
    Map<int, UserLocation> nearbyUsers,
  ) async {
    if (userAnnotationManager == null || map == null) return;

    try {
      await userAnnotationManager?.deleteAll();
      _userAnnotationIds.clear();

      if (nearbyUsers.isEmpty) return;

      for (final userLocation in nearbyUsers.values) {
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

  Future<void> _createRoute(BuildContext context) async {
    final selectedPlace = ref.read(mapVMProvider).selectedPlace;
    if (selectedPlace == null) return;

    try {
      final currentPosition = await gl.Geolocator.getCurrentPosition();
      if (!mounted) return;

      final origin = Place(
        id: 'current_location',
        name: 'Localização Atual',
        fullAddress: 'Sua localização atual',
        latitude: currentPosition.latitude,
        longitude: currentPosition.longitude,
      );

      final result = await ref
          .read(mapVMProvider.notifier)
          .createRoute(origin, selectedPlace);

      if (!mounted) return;

      result.when(
        success: (routeCreationResult) {
          context.push('/route/preview', extra: routeCreationResult);
        },
        failure: (errorMessage) {
          CustomSnackbar.show(context, errorMessage, isError: true);
        },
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
}
