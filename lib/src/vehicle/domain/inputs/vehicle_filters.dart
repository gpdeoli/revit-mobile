class VehicleFilters {
  const VehicleFilters({
    this.page = 1,
    this.limit = 5,
  });

  final int page;
  final int limit;

  Map<String, dynamic> toQueryParameters() {
    return {
      'page': page.toString(),
      'limit': limit.toString(),
    };
  }

  VehicleFilters copyWith({
    int? page,
    int? limit,
  }) {
    return VehicleFilters(
      page: page ?? this.page,
      limit: limit ?? this.limit,
    );
  }
}

