class GetCitiesFilters {
  final String name;
  final int page;
  final int limit;

  GetCitiesFilters({required this.name, this.page = 1, this.limit = 5});

  Map<String, dynamic> toQueryParameters() {
    return {'name': name, 'page': page, 'limit': limit};
  }
}
