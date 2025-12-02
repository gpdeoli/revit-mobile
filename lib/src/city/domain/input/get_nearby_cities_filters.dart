class GetNearbyCitiesFilters {
  final double latitude;
  final double longitude;

  GetNearbyCitiesFilters({required this.latitude, required this.longitude});

  Map<String, dynamic> toQueryParameters() {
    return {'latitude': latitude, 'longitude': longitude};
  }
}
