import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/auth/presentation/login/widgets/login_form.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(loginViewModelProvider.notifier);

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final typography = Theme.of(context).textTheme;

    final logoAssetPath = isDarkMode
        ? 'assets/images/symbol-dark.svg'
        : 'assets/images/symbol-light.svg';

    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 5.h,
          children: [
            SizedBox(height: (kToolbarHeight * 2).h),

            SvgPicture.asset(logoAssetPath, height: 160.h),

            Align(
              alignment: Alignment.centerLeft,
              child: Text("Login", style: typography.titleLarge),
            ),

            LoginForm(vm: vm),

            SizedBox(height: 2.h),

            const Divider(color: AppColors.grey300, thickness: 0.4),
            SizedBox(height: 2.h),

            _RegisterTextButton(onTap: vm.goToRegister),
          ],
        ),
      ),
    );
  }
}

class _RegisterTextButton extends StatelessWidget {
  final VoidCallback onTap;

  const _RegisterTextButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();

    return GestureDetector(
      onTap: onTap,
      child: RichText(
        text: TextSpan(
          text: 'Não possui conta? ',
          style: themeExtension?.textButtonText?.copyWith(color: onSurface),
          children: [
            TextSpan(
              text: 'Cadastre-se',
              style: themeExtension?.textButtonText!.copyWith(
                color: AppColors.orange500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
