import 'package:dio/dio.dart';
import 'package:revit_mobile/src/maps/domain/place.dart';

class GeocodingService {
  final Dio dio;
  final String accessToken;

  GeocodingService({required this.dio, required this.accessToken});

  Future<List<Place>> searchPlaces(String query) async {
    final url = "/geocoding/v5/mapbox.places/$query.json";
    final response = await dio.get(
      url,
      queryParameters: {"access_token": accessToken, "autocomplete": true},
    );

    final features = response.data["features"] as List;

    return features.map((f) => Place.fromJson(f)).toList();
  }
}
