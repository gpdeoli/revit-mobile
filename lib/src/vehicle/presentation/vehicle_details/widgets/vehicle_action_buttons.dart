import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:revit_mobile/app/di/vehicle_providers.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';

class VehicleActionButtons extends ConsumerWidget {
  const VehicleActionButtons({super.key, required this.vehicleId});

  final int vehicleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12.h,
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _handleAddPhoto(context, ref),
              icon: const Icon(Icons.add_photo_alternate),
              label: const Text('Adicionar Foto'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.orange500,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _handleDeleteVehicle(context, ref),
              icon: Icon(Icons.delete_outline, color: colorScheme.error),
              label: Text(
                'Deletar Veículo',
                style: TextStyle(color: colorScheme.error),
              ),
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 14.h),
                side: BorderSide(color: colorScheme.error, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleAddPhoto(BuildContext context, WidgetRef ref) async {
    final picker = ImagePicker();
    final XFile? xFile = await picker.pickImage(source: ImageSource.gallery);

    if (xFile == null) return;

    final file = File(xFile.path);
    final mime = lookupMimeType(file.path);
    if (mime == null) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tipo de arquivo não suportado')),
        );
      }
      return;
    }

    final imageType = fromMime(mime);
    if (imageType == null) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tipo de imagem não suportado')),
        );
      }
      return;
    }

    if (!context.mounted) return;

    ref
        .read(vehicleDetailsVMProvider(vehicleId).notifier)
        .addVehiclePhoto(context, file, imageType);
  }

  void _handleDeleteVehicle(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Deletar Veículo'),
        content: const Text(
          'Tem certeza que deseja deletar este veículo? Esta ação não pode ser desfeita.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              // TODO: Implementar deleção do veículo
              ref
                  .read(vehicleDetailsVMProvider(vehicleId).notifier)
                  .deleteVehicle(context);
            },
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Deletar'),
          ),
        ],
      ),
    );
  }
}
