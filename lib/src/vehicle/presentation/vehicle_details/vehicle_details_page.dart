import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:revit_mobile/app/di/vehicle_providers.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/vehicle/domain/vehicle_details.dart';
import 'package:revit_mobile/src/vehicle/presentation/vehicle_details/widgets/vehicle_action_buttons.dart';
import 'package:revit_mobile/src/vehicle/presentation/vehicle_details/widgets/vehicle_photo_feed.dart';

class VehicleDetailsPage extends ConsumerWidget {
  const VehicleDetailsPage({super.key, required this.vehicleId});

  final int vehicleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(vehicleDetailsVMProvider(vehicleId));
    final colorScheme = Theme.of(context).colorScheme;

    if (state.isLoading) {
      return Center(
        child: CircularProgressIndicator(color: colorScheme.primary),
      );
    }

    if (state.errorMessage != null) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64.sp, color: colorScheme.error),
              SizedBox(height: 16.h),
              Text(
                state.errorMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.sp, color: colorScheme.onSurface),
              ),
              SizedBox(height: 24.h),
              ElevatedButton(
                onPressed: () => context.pop(),
                child: const Text('Voltar'),
              ),
            ],
          ),
        ),
      );
    }

    if (state.vehicleDetails != null) {
      final vehicle = state.vehicleDetails!;

      return CustomScrollView(
        slivers: [
          _VehicleDetailsAppBar(vehicle: vehicle),
          SliverToBoxAdapter(child: _VehicleHeader(vehicle: vehicle)),
          SliverToBoxAdapter(child: _VehicleInfo(vehicle: vehicle)),
          if (vehicle.photos.isNotEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Fotos',
                      style: GoogleFonts.inter(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    SizedBox(height: 16.h),
                  ],
                ),
              ),
            ),
          VehiclePhotoFeed(photos: vehicle.photos),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 24.h),
              child: VehicleActionButtons(vehicleId: vehicleId),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 24.h)),
        ],
      );
    }

    return Center(
      child: Text(
        'Nenhum dado disponível',
        style: TextStyle(
          fontSize: 16.sp,
          color: colorScheme.onSurface.withAlpha(153),
        ),
      ),
    );
  }
}

class _VehicleDetailsAppBar extends StatelessWidget {
  const _VehicleDetailsAppBar({required this.vehicle});

  final VehicleDetails vehicle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SliverAppBar(
      expandedHeight: 300.h,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: vehicle.mainPhoto != null
            ? Image.network(
                vehicle.mainPhoto!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _buildDefaultBackground(context),
              )
            : _buildDefaultBackground(context),
        title: Text(
          vehicle.nickname,
          style: GoogleFonts.inter(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
            shadows: [
              Shadow(
                offset: const Offset(0, 1),
                blurRadius: 3,
                color: Colors.black.withAlpha(128),
              ),
            ],
          ),
        ),
        centerTitle: true,
      ),
    );
  }

  Widget _buildDefaultBackground(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      color: AppColors.orange500.withAlpha(26),
      child: Center(
        child: Icon(
          Icons.directions_car_outlined,
          size: 80.sp,
          color: colorScheme.primary.withAlpha(128),
        ),
      ),
    );
  }
}

class _VehicleHeader extends StatelessWidget {
  const _VehicleHeader({required this.vehicle});

  final VehicleDetails vehicle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            vehicle.nickname,
            style: GoogleFonts.inter(
              fontSize: 28.sp,
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            '${vehicle.brand} ${vehicle.model}',
            style: GoogleFonts.inter(
              fontSize: 20.sp,
              fontWeight: FontWeight.w500,
              color: colorScheme.onSurface.withAlpha(179),
            ),
          ),
        ],
      ),
    );
  }
}

class _VehicleInfo extends StatelessWidget {
  const _VehicleInfo({required this.vehicle});

  final VehicleDetails vehicle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final dateFormat = DateFormat('dd/MM/yyyy');

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Informações',
            style: GoogleFonts.inter(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 16.h),
          _InfoRow(
            icon: Icons.calendar_today,
            label: 'Ano',
            value: '${vehicle.year}',
          ),
          if (vehicle.version != null && vehicle.version!.isNotEmpty) ...[
            SizedBox(height: 12.h),
            _InfoRow(
              icon: Icons.info_outline,
              label: 'Versão',
              value: vehicle.version!,
            ),
          ],
          SizedBox(height: 12.h),
          _InfoRow(
            icon: Icons.access_time,
            label: 'Cadastrado em',
            value: dateFormat.format(vehicle.createdAt),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Icon(icon, size: 20.sp, color: colorScheme.primary),
        SizedBox(width: 12.w),
        Text(
          '$label: ',
          style: GoogleFonts.inter(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurface.withAlpha(153),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
