import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/providers.dart';
import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/group/data/datasources/group_service.dart';
import 'package:revit_mobile/src/group/data/repositories/remote_group_repository.dart';
import 'package:revit_mobile/src/group/domain/repositories/group_repository.dart';
import 'package:revit_mobile/src/group/presentation/create_group/create_group_state.dart';
import 'package:revit_mobile/src/group/presentation/create_group/create_group_viewmodel.dart';
import 'package:revit_mobile/src/group/presentation/groups/groups_state.dart';
import 'package:revit_mobile/src/group/presentation/groups/groups_viewmodel.dart';

final groupServiceProvider = Provider<GroupService>((ref) {
  return GroupService(ref.read<ApiClient>(apiClientProvider));
});

final groupRepositoryProvider = Provider<IGroupRepository>(
  (ref) => RemoteGroupRepository(
    ref.read<GroupService>(groupServiceProvider),
    ref.read(s3ServiceProvider),
  ),
);

final groupsVMProvider =
    NotifierProvider.autoDispose<GroupsViewModel, GroupsState>(
      GroupsViewModel.new,
    );

final createGroupVMProvider =
    NotifierProvider.autoDispose<CreateGroupViewModel, CreateGroupState>(
      CreateGroupViewModel.new,
    );
