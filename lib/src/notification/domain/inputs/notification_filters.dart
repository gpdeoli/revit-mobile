class NotificationFilters {
  const NotificationFilters({
    this.page = 1,
    this.limit = 20,
  });

  final int page;
  final int limit;

  Map<String, dynamic> toQueryParameters() {
    return {
      'page': page.toString(),
      'limit': limit.toString(),
    };
  }

  NotificationFilters copyWith({
    int? page,
    int? limit,
  }) {
    return NotificationFilters(
      page: page ?? this.page,
      limit: limit ?? this.limit,
    );
  }
}


