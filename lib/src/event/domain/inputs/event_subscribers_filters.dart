class EventSubscribersFilters {
  final String nickname;
  final int page;
  final int limit;

  const EventSubscribersFilters({
    this.nickname = '',
    this.page = 1,
    this.limit = 20,
  });

  EventSubscribersFilters copyWith({String? nickname, int? page, int? limit}) {
    return EventSubscribersFilters(
      nickname: nickname ?? this.nickname,
      page: page ?? this.page,
      limit: limit ?? this.limit,
    );
  }

  Map<String, dynamic> toQueryParameters() {
    final Map<String, dynamic> params = {
      'page': page.toString(),
      'limit': limit.toString(),
    };

    if (nickname.isNotEmpty) {
      params['nickname'] = nickname;
    }

    return params;
  }
}
