class ProfileState {
  const ProfileState({
    this.profilePicUrl,
    this.name,
    this.nickname,
    this.isLoading = false,
  });

  final String? profilePicUrl;
  final String? name;
  final String? nickname;
  final bool isLoading;

  ProfileState copyWith({
    String? profilePicUrl,
    String? name,
    String? nickname,
    bool? isLoading,
  }) {
    return ProfileState(
      profilePicUrl: profilePicUrl ?? this.profilePicUrl,
      name: name ?? this.name,
      nickname: nickname ?? this.nickname,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

