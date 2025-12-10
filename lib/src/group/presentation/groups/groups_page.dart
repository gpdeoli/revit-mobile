import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/group/presentation/groups/widgets/group_card.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';

class GroupsPage extends ConsumerStatefulWidget {
  const GroupsPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _GroupsPageState();
}

class _GroupsPageState extends ConsumerState<GroupsPage> {
  final ScrollController _scrollController = ScrollController();

  void _loadMoreGroupsWhenScrollsToEnd() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      ref.read(groupsVMProvider.notifier).loadMoreGroups();
    }
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      _loadMoreGroupsWhenScrollsToEnd();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(groupsVMProvider);
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();

    ref.listen(groupsVMProvider.select((vm) => vm.errorMessage), (
      previousErrMessage,
      nextErrMessage,
    ) {
      if (nextErrMessage != null && nextErrMessage != previousErrMessage) {
        CustomSnackbar.show(context, nextErrMessage, isError: true);
      }
    });

    if (state.isLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: themeExtension?.groupRelatedColor,
        ),
      );
    }

    return Stack(
      children: [
        if (state.groups.isEmpty)
          const _EmptyGroups()
        else
          ListView.separated(
            controller: _scrollController,
            padding: EdgeInsets.all(16.r),
            itemCount: state.groups.length + 1,
            separatorBuilder: (_, __) => SizedBox(height: 20.h),
            itemBuilder: (context, index) {
              if (index >= state.groups.length) {
                if (state.isLoadingMore) {
                  return Padding(
                    padding: EdgeInsets.all(20.r),
                    child: const Center(child: CircularProgressIndicator()),
                  );
                }

                if (state.totalPages == state.filters.page) {
                  return Padding(
                    padding: EdgeInsets.only(top: 20.h, bottom: 10.h),
                    child: const Center(
                      child: Text(
                        "Não há mais grupos para exibir",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  );
                }

                return const SizedBox.shrink();
              }

              final group = state.groups[index];
              return GroupCard(
                name: group.name,
                bannerUrl: group.bannerUrl,
                mainPhotoUrl: group.mainPhotoUrl,
                isMember: group.memberType != null,
                totalMembers: group.totalMembers,
                onPressed: () => context.pushNamed(
                  Routes.groupDetails,
                  pathParameters: {'groupId': group.id.toString()},
                ),
              );
            },
          ),
        Positioned(
          bottom: 10.h,
          right: 5.w,
          child: FloatingActionButton(
            heroTag: 'create_group_fab',
            elevation: 2,
            onPressed: () => context.pushNamed(Routes.createGroup),
            backgroundColor: themeExtension?.groupRelatedColor,
            foregroundColor: themeExtension?.onGroupRelatedColor,
            child: const Icon(Icons.add),
          ),
        ),
      ],
    );
  }
}

class _EmptyGroups extends StatelessWidget {
  const _EmptyGroups();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.group_outlined,
            size: 40.r,
            color: colorScheme.onSurface.withAlpha(64),
          ),
          SizedBox(height: 4.h),
          Text(
            "Nenhum grupo encontrado",
            style: TextStyle(
              fontSize: 14.sp,
              color: colorScheme.onSurface.withAlpha(64),
            ),
          ),
        ],
      ),
    );
  }
}
