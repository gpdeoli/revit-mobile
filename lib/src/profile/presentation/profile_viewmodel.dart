import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/src/profile/presentation/profile_state.dart';

class ProfileViewModel extends Notifier<ProfileState> {
  late final _secureStorage = ref.read(secureStorageProvider);

  @override
  ProfileState build() {
    Future.microtask(() => _loadUserData());
    return const ProfileState();
  }

  Future<void> _loadUserData() async {
    state = state.copyWith(isLoading: true);

    final profilePicUrl = await _secureStorage.getProfilePicUrl();
    final name = await _secureStorage.getName();
    final nickname = await _secureStorage.getNickname();

    state = state.copyWith(
      profilePicUrl: profilePicUrl,
      name: name,
      nickname: nickname,
      isLoading: false,
    );
  }

  Future<void> logout() async {
    await _secureStorage.deleteTokens();
  }
}
