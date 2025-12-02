import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/group/data/datasources/group_service.dart';
import 'package:revit_mobile/src/group/data/repositories/remote_group_repository.dart';
import 'package:revit_mobile/src/group/domain/repositories/group_repository.dart';
import 'package:revit_mobile/src/group/presentation/groups_state.dart';
import 'package:revit_mobile/src/group/presentation/groups_viewmodel.dart';

final groupServiceProvider = Provider<GroupService>((ref) {
  return GroupService(ref.read<ApiClient>(apiClientProvider));
});

final groupRepositoryProvider = Provider<IGroupRepository>(
  (ref) => RemoteGroupRepository(ref.read<GroupService>(groupServiceProvider)),
);

final groupsVMProvider =
    NotifierProvider.autoDispose<GroupsViewModel, GroupsState>(
      GroupsViewModel.new,
    );
