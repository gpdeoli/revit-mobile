import 'package:revit_mobile/src/maps/domain/place.dart';
import 'package:revit_mobile/src/maps/domain/route_path.dart';

class MapState {
  final String placeQuery;
  final List<Place> suggestions;
  final Place? selectedPlace;
  final RoutePath? currentRoute;
  final bool isLoadingRoute;
  final bool followUser;
  final bool ignoreCameraMove;
  final String? errorGettingRoute;
  final String? errorSearchingPlaces;

  MapState({
    required this.placeQuery,
    required this.suggestions,
    required this.selectedPlace,
    required this.currentRoute,
    required this.isLoadingRoute,
    required this.followUser,
    required this.ignoreCameraMove,
    required this.errorGettingRoute,
    required this.errorSearchingPlaces,
  });

  factory MapState.initial() => MapState(
    placeQuery: '',
    suggestions: [],
    selectedPlace: null,
    currentRoute: null,
    isLoadingRoute: false,
    followUser: true,
    ignoreCameraMove: false,
    errorGettingRoute: null,
    errorSearchingPlaces: null,
  );

  MapState copyWith({
    String? placeQuery,
    List<Place>? suggestions,
    Place? selectedPlace,
    RoutePath? currentRoute,
    bool? isLoadingRoute,
    bool? followUser,
    bool? ignoreCameraMove,
    String? errorGettingRoute,
    String? errorSearchingPlaces,
  }) {
    return MapState(
      placeQuery: placeQuery ?? this.placeQuery,
      suggestions: suggestions ?? this.suggestions,
      selectedPlace: selectedPlace ?? this.selectedPlace,
      currentRoute: currentRoute ?? this.currentRoute,
      isLoadingRoute: isLoadingRoute ?? this.isLoadingRoute,
      followUser: followUser ?? this.followUser,
      ignoreCameraMove: ignoreCameraMove ?? this.ignoreCameraMove,
      errorGettingRoute: errorGettingRoute ?? this.errorGettingRoute,
      errorSearchingPlaces: errorSearchingPlaces ?? this.errorSearchingPlaces,
    );
  }
}
