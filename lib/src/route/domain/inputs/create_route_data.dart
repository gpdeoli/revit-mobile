class CreateRouteData {
  final double startLat;
  final double startLong;
  final double destinationLat;
  final double destinationLong;

  CreateRouteData({
    required this.startLat,
    required this.startLong,
    required this.destinationLat,
    required this.destinationLong,
  });

  Map<String, dynamic> toJson() {
    return {
      'startLocation': {'lat': startLat, 'long': startLong},
      'destination': {'lat': destinationLat, 'long': destinationLong},
    };
  }
}
