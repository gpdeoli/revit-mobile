import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class ExploreAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ExploreAppBar({super.key, required this.onIconPressed});

  final VoidCallback onIconPressed;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.h),
        child: TextInput(
          prefixIcon: IconButton(
            onPressed: onIconPressed,
            icon: Icon(Icons.filter_alt_outlined),
          ),
          hintText: 'Buscar',
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(65.h);
}
