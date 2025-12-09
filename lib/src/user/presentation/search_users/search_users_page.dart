import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/di/user_providers.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';
import 'package:revit_mobile/src/user/presentation/search_users/widgets/user_card.dart';

class SearchUsersPage extends ConsumerWidget {
  const SearchUsersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(searchUsersVMProvider);
    final colorScheme = Theme.of(context).colorScheme;

    ref.listen(searchUsersVMProvider.select((vm) => vm.errorMessage), (
      previousErrMessage,
      nextErrMessage,
    ) {
      if (nextErrMessage != null && nextErrMessage != previousErrMessage) {
        CustomSnackbar.show(context, nextErrMessage, isError: true);
      }
    });

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          pinned: true,
          elevation: 0,
          backgroundColor: colorScheme.surface,
          title: Text(
            'Procurar Usuários',
            style: GoogleFonts.inter(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: Size(double.infinity, 60.h),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: TextInput(
                onValueChanged: ref
                    .read(searchUsersVMProvider.notifier)
                    .setNickname,
                prefixIcon: Icon(
                  Icons.search,
                  color: colorScheme.onSurface.withAlpha(150),
                ),
                hintText: 'Buscar por apelido...',
              ),
            ),
          ),
        ),
        if (state.isLoading)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: CircularProgressIndicator(color: colorScheme.primary),
            ),
          )
        else if (state.users.isEmpty && state.filters.nickname != null)
          SliverFillRemaining(
            hasScrollBody: false,
            child: _EmptySearchResults(),
          )
        else if (state.users.isEmpty)
          SliverFillRemaining(hasScrollBody: false, child: _EmptyState())
        else
          SliverPadding(
            padding: EdgeInsets.all(16.w),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final user = state.users[index];
                return UserCard(user: user);
              }, childCount: state.users.length),
            ),
          ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search,
            size: 64.sp,
            color: colorScheme.onSurface.withAlpha(77),
          ),
          SizedBox(height: 16.h),
          Text(
            'Busque por usuários',
            style: GoogleFonts.inter(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface.withAlpha(179),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Digite pelo menos 3 caracteres para começar a buscar',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 14.sp,
              color: colorScheme.onSurface.withAlpha(128),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptySearchResults extends StatelessWidget {
  const _EmptySearchResults();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.person_search_outlined,
            size: 64.sp,
            color: colorScheme.onSurface.withAlpha(77),
          ),
          SizedBox(height: 16.h),
          Text(
            'Nenhum usuário encontrado',
            style: GoogleFonts.inter(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface.withAlpha(179),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Tente buscar com outro termo',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 14.sp,
              color: colorScheme.onSurface.withAlpha(128),
            ),
          ),
        ],
      ),
    );
  }
}
