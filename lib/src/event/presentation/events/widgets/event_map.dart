import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' as s;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

class EventMap extends StatefulWidget {
  const EventMap({super.key, required this.latitude, required this.longitude});

  final double latitude;
  final double longitude;

  @override
  State<EventMap> createState() => _EventMapState();
}

class _EventMapState extends State<EventMap> {
  MapboxMap? map;
  PointAnnotationManager? annotationManager;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200.h,
      margin: EdgeInsets.only(top: 12.h),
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

    // Add marker at event location
    await _addEventMarker();
  }

  Future<void> _addEventMarker() async {
    if (annotationManager == null || map == null) return;

    try {
      final point = Point(
        coordinates: Position(widget.longitude, widget.latitude),
      );

      await annotationManager?.create(
        PointAnnotationOptions(
          geometry: point,
          iconSize: 0.15,
          image: await _loadAssetImage('assets/images/map-pin.png'),
        ),
      );
    } catch (e) {
      print('Erro ao adicionar marcador do evento: $e');
    }
  }

  Future<Uint8List> _loadAssetImage(String path) async {
    final byteData = await s.rootBundle.load(path);
    return byteData.buffer.asUint8List();
  }
}
