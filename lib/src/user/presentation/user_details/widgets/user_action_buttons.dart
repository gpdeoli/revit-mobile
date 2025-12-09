import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/di/user_providers.dart';
import 'package:revit_mobile/app/themes/colors.dart';

class UserActionButtons extends ConsumerWidget {
  const UserActionButtons({
    super.key,
    required this.userId,
    required this.isFriend,
  });

  final int userId;
  final bool isFriend;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: SizedBox(
        width: double.infinity,
        child: isFriend
            ? OutlinedButton.icon(
                onPressed: () => _handleRemoveFriendship(context, ref),
                icon: Icon(
                  Icons.person_remove,
                  color: colorScheme.error,
                ),
                label: Text(
                  'Desfazer Amizade',
                  style: GoogleFonts.inter(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.error,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  side: BorderSide(color: colorScheme.error, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              )
            : ElevatedButton.icon(
                onPressed: () => _handleRequestFriendship(context, ref),
                icon: const Icon(Icons.person_add),
                label: Text(
                  'Adicionar Amigo',
                  style: GoogleFonts.inter(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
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
    );
  }

  void _handleRequestFriendship(BuildContext context, WidgetRef ref) {
    ref.read(userDetailsVMProvider(userId).notifier).requestFriendship(context);
  }

  void _handleRemoveFriendship(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Desfazer Amizade'),
        content: const Text(
          'Tem certeza que deseja desfazer a amizade com este usuário?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              ref
                  .read(userDetailsVMProvider(userId).notifier)
                  .removeFriendship(context);
            },
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Desfazer'),
          ),
        ],
      ),
    );
  }
}

