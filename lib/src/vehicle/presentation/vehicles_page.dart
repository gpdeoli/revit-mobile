import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/di/vehicle_providers.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';
import 'package:revit_mobile/src/vehicle/presentation/widgets/vehicle_card.dart';

class VehiclesPage extends ConsumerStatefulWidget {
  const VehiclesPage({super.key});

  @override
  ConsumerState<VehiclesPage> createState() => _VehiclesPageState();
}

class _VehiclesPageState extends ConsumerState<VehiclesPage> {
  final ScrollController _scrollController = ScrollController();

  void _loadMoreWhenScrollsToEnd() {
    if (_scrollController.hasClients &&
        _scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent * 0.8) {
      ref.read(vehiclesVMProvider.notifier).loadMoreVehicles();
    }
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_loadMoreWhenScrollsToEnd);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(vehiclesVMProvider);
    final colorScheme = Theme.of(context).colorScheme;

    ref.listen(vehiclesVMProvider.select((vm) => vm.errorMessage), (
      previousErrMessage,
      nextErrMessage,
    ) {
      if (nextErrMessage != null && nextErrMessage != previousErrMessage) {
        CustomSnackbar.show(context, nextErrMessage, isError: true);
      }
    });

    if (state.isLoading) {
      return Center(
        child: CircularProgressIndicator(color: colorScheme.primary),
      );
    }

    return Stack(
      children: [
        if (state.vehicles.isEmpty)
          const _EmptyVehicles()
        else
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverAppBar(
                floating: true,
                pinned: true,
                elevation: 0,
                backgroundColor: colorScheme.surface,
                title: Text(
                  'Meus Veículos',
                  style: GoogleFonts.inter(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                centerTitle: true,
              ),
              SliverPadding(
                padding: EdgeInsets.all(16.w),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    if (index >= state.vehicles.length) {
                      if (state.isLoadingMore) {
                        return Padding(
                          padding: EdgeInsets.all(20.r),
                          child: Center(
                            child: CircularProgressIndicator(
                              color: colorScheme.primary,
                            ),
                          ),
                        );
                      }

                      if (state.currentPage >= state.totalPages) {
                        return Padding(
                          padding: EdgeInsets.only(top: 20.h, bottom: 10.h),
                          child: Center(
                            child: Text(
                              'Não há mais veículos para exibir',
                              style: TextStyle(
                                color: colorScheme.onSurface.withAlpha(128),
                              ),
                            ),
                          ),
                        );
                      }

                      return const SizedBox.shrink();
                    }

                    final vehicle = state.vehicles[index];
                    return VehicleCard(vehicle: vehicle);
                  }, childCount: state.vehicles.length + 1),
                ),
              ),
            ],
          ),
        Positioned(
          bottom: 10.h,
          right: 5.w,
          child: Padding(
            padding: EdgeInsets.only(right: 16.w, bottom: 16.h),
            child: FloatingActionButton(
              heroTag: 'create_vehicle_fab',
              elevation: 2,
              onPressed: () => context.pushNamed(Routes.createVehicle),
              backgroundColor: AppColors.orange500,
              foregroundColor: Colors.white,
              child: const Icon(Icons.add),
            ),
          ),
        ),
      ],
    );
  }
}

class _EmptyVehicles extends StatelessWidget {
  const _EmptyVehicles();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.directions_car_outlined,
            size: 64.sp,
            color: colorScheme.onSurface.withAlpha(77),
          ),
          SizedBox(height: 16.h),
          Text(
            'Nenhum veículo cadastrado',
            style: GoogleFonts.inter(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface.withAlpha(179),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Adicione seus veículos para começar',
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
