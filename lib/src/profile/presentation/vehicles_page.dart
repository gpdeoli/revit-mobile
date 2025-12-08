import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class VehiclesPage extends ConsumerWidget {
  const VehiclesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Meus Veículos',
          style: GoogleFonts.inter(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.directions_car_outlined,
              size: 64.sp,
              color: colorScheme.onSurface.withAlpha(30),
            ),
            SizedBox(height: 16.h),
            Text(
              'Nenhum veículo cadastrado',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface.withAlpha(70),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Adicione seus veículos para começar',
              style: TextStyle(
                fontSize: 14.sp,
                color: colorScheme.onSurface.withAlpha(135),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
