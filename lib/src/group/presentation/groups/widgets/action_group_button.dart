import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';

class ActionGroupButton extends StatelessWidget {
  const ActionGroupButton({
    super.key,
    required this.isMember,
    required this.onPressed,
  });

  final bool isMember;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();

    return SizedBox(
      height: 50.h,
      child: Material(
        elevation: 5.r,
        borderRadius: BorderRadius.circular(12.r),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButtonTheme.of(context).style?.copyWith(
            foregroundColor: WidgetStatePropertyAll(
              themeExtension?.onGroupRelatedColor,
            ),
            backgroundColor: WidgetStatePropertyAll(
              themeExtension!.groupRelatedColor,
            ),
          ),
          child: Text(isMember ? 'Visualizar' : 'Entrar'),
        ),
      ),
    );
  }
}
