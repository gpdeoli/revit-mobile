class EventFilters {
  const EventFilters({
    this.latitude,
    this.longitude,
    this.limit = 10,
    this.page = 1,
  });

  final double? latitude;
  final double? longitude;
  final int limit;
  final int page;

  Map<String, dynamic> toQueryParameters() {
    final Map<String, dynamic> params = {};

    if (latitude != null) {
      params['latitude'] = latitude.toString();
    }
    if (longitude != null) {
      params['longitude'] = longitude.toString();
    }
    params['limit'] = limit.toString();
    params['page'] = page.toString();

    return params;
  }

  EventFilters copyWith({
    double? latitude,
    double? longitude,
    int? limit,
    int? page,
  }) {
    return EventFilters(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      limit: limit ?? this.limit,
      page: page ?? this.page,
    );
  }
}
