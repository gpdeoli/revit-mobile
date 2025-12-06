class MembersFilters {
  final String nickname;
  final int page;
  final int limit;

  const MembersFilters({this.nickname = '', this.page = 1, this.limit = 20});

  MembersFilters copyWith({String? nickname, int? page, int? limit}) {
    return MembersFilters(
      nickname: nickname ?? this.nickname,
      page: page ?? this.page,
      limit: limit ?? this.limit,
    );
  }

  Map<String, dynamic> toQueryParameters() {
    final Map<String, dynamic> params = {'page': page, 'limit': limit};

    if (nickname.isNotEmpty) {
      params['nickname'] = nickname;
    }

    return params;
  }
}
