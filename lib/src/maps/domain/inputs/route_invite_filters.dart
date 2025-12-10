class RouteInviteFilters {
  final double? lat;
  final double? long;
  final int page;
  final int limit;

  const RouteInviteFilters({
    this.lat,
    this.long,
    this.page = 1,
    this.limit = 10,
  });

  Map<String, dynamic> toQueryParameters() {
    final Map<String, dynamic> params = {
      'page': page.toString(),
      'limit': limit.toString(),
    };

    if (lat != null) {
      params['lat'] = lat.toString();
    }
    if (long != null) {
      params['long'] = long.toString();
    }

    return params;
  }

  RouteInviteFilters copyWith({
    double? lat,
    double? long,
    int? page,
    int? limit,
  }) {
    return RouteInviteFilters(
      lat: lat ?? this.lat,
      long: long ?? this.long,
      page: page ?? this.page,
      limit: limit ?? this.limit,
    );
  }
}

