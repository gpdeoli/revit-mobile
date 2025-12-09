import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/src/event/data/datasources/event_service.dart';
import 'package:revit_mobile/src/user/data/datasources/user_service.dart';
import 'package:revit_mobile/src/user/data/repositories/remote_user_repository.dart';
import 'package:revit_mobile/src/user/domain/repositories/user_repository.dart';
import 'package:revit_mobile/src/user/presentation/search_users/search_users_state.dart';
import 'package:revit_mobile/src/user/presentation/search_users/search_users_viewmodel.dart';
import 'package:revit_mobile/src/user/presentation/user_details/user_details_state.dart';
import 'package:revit_mobile/src/user/presentation/user_details/user_details_viewmodel.dart';

final userServiceProvider = Provider<UserService>(
  (ref) => UserService(ref.read(apiClientProvider)),
);

final eventServiceProvider = Provider<EventService>(
  (ref) => EventService(ref.read(apiClientProvider)),
);

final userRepositoryProvider = Provider<IUserRepository>(
  (ref) => RemoteUserRepository(
    ref.read(userServiceProvider),
    ref.read(groupServiceProvider),
    ref.read(eventServiceProvider),
  ),
);

final searchUsersVMProvider =
    NotifierProvider<SearchUsersViewModel, SearchUsersState>(
  () => SearchUsersViewModel(),
);

final userDetailsVMProvider = NotifierProvider.autoDispose
    .family<UserDetailsViewModel, UserDetailsState, int>(
  UserDetailsViewModel.new,
);

