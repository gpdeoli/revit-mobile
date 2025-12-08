import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' as s;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

class LocationMapPicker extends StatefulWidget {
  const LocationMapPicker({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.onCoordinatesSelected,
  });

  final double latitude;
  final double longitude;
  final void Function(double, double) onCoordinatesSelected;

  @override
  State<LocationMapPicker> createState() => _LocationMapPickerState();
}

class _LocationMapPickerState extends State<LocationMapPicker> {
  MapboxMap? map;
  PointAnnotationManager? annotationManager;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Ou selecione no mapa", style: TextStyle(fontSize: 14.sp)),
        SizedBox(height: 8.h),
        Container(
          height: 200.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: MapWidget(
              styleUri: Theme.of(context).brightness == Brightness.dark
                  ? MapboxStyles.DARK
                  : MapboxStyles.LIGHT,
              onMapCreated: _onMapCreated,
            ),
          ),
        ),
      ],
    );
  }

  void _onMapCreated(MapboxMap controller) async {
    map = controller;

    map?.attribution.updateSettings(AttributionSettings(enabled: false));
    map?.location.updateSettings(LocationComponentSettings(enabled: false));
    map?.compass.updateSettings(CompassSettings(enabled: false));
    map?.scaleBar.updateSettings(ScaleBarSettings(enabled: false));

    annotationManager = await map?.annotations.createPointAnnotationManager();

    map?.flyTo(
      CameraOptions(
        center: Point(coordinates: Position(widget.longitude, widget.latitude)),
        zoom: 14,
      ),
      null,
    );

    await _addMarker(widget.latitude, widget.longitude);

    // Note: Mapbox click handling would need to be implemented via gesture detection
    // For now, we'll just show the marker at the initial location
  }

  Future<void> _addMarker(double latitude, double longitude) async {
    if (annotationManager == null) return;

    try {
      await annotationManager?.deleteAll();
      final point = Point(coordinates: Position(longitude, latitude));

      await annotationManager?.create(
        PointAnnotationOptions(
          geometry: point,
          iconSize: 0.15,
          image: await _loadAssetImage('assets/images/map-pin.png'),
        ),
      );
    } catch (e) {
      print('Erro ao adicionar marcador: $e');
    }
  }

  Future<Uint8List> _loadAssetImage(String path) async {
    final byteData = await s.rootBundle.load(path);
    return byteData.buffer.asUint8List();
  }
}
