class UserFilters {
  const UserFilters({
    this.nickname,
    this.limit = 10,
    this.page = 1,
  });

  final String? nickname;
  final int limit;
  final int page;

  UserFilters copyWith({
    String? nickname,
    int? limit,
    int? page,
  }) {
    return UserFilters(
      nickname: nickname ?? this.nickname,
      limit: limit ?? this.limit,
      page: page ?? this.page,
    );
  }

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{
      'limit': limit,
      'page': page,
    };

    if (nickname != null && nickname!.isNotEmpty) {
      params['nickname'] = nickname;
    }

    return params;
  }
}

