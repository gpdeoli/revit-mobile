import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/di/vehicle_providers.dart';

class VehicleImageInput extends ConsumerWidget {
  const VehicleImageInput({
    super.key,
    required this.onTap,
    required this.label,
    this.onRemove,
  });

  final VoidCallback onTap;
  final String label;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final image = ref.watch(
      createVehicleVMProvider.select((state) => state.mainPhotoImage),
    );
    final colorScheme = Theme.of(context).colorScheme;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: Container(
        key: ValueKey(image?.path ?? 'no-image'),
        height: 200.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: colorScheme.onSurface.withAlpha(51),
            width: 2,
          ),
        ),
        child: image != null
            ? Stack(
                fit: StackFit.expand,
                children: [
                  // Imagem clicável para reescolher
                  GestureDetector(
                    onTap: onTap,
                    behavior: HitTestBehavior.opaque,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Image.file(image, fit: BoxFit.cover),
                    ),
                  ),
                  // Overlay com botão de remover
                  Positioned.fill(
                    child: IgnorePointer(
                      ignoring: true,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withAlpha(128),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Botão de remover (não bloqueado pelo IgnorePointer)
                  if (onRemove != null)
                    Positioned(
                      bottom: 8.h,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: ElevatedButton.icon(
                          onPressed: onRemove,
                          icon: Icon(Icons.delete_outline, size: 18.sp),
                          label: Text('Remover'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 8.h,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              )
            : GestureDetector(
                onTap: onTap,
                behavior: HitTestBehavior.opaque,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_photo_alternate_outlined,
                        size: 48.sp,
                        color: colorScheme.onSurface.withAlpha(128),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        label,
                        style: GoogleFonts.inter(
                          fontSize: 14.sp,
                          color: colorScheme.onSurface.withAlpha(128),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
