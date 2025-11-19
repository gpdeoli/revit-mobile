import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/core/widgets/text_input.dart';
import 'package:watch_it/watch_it.dart';

class LoginPage extends WatchingWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final typography = Theme.of(context).textTheme;

    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 5.h,
          children: [
            SizedBox(height: (kToolbarHeight * 2).h),

            SvgPicture.asset('assets/images/symbol-light.svg', height: 160.h),

            Align(
              alignment: Alignment.centerLeft,
              child: Text("Login", style: typography.labelLarge),
            ),

            _Inputs(),
            _ForgotPasswordButton(),

            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(onPressed: () {}, child: Text("Entrar")),
            ),

            SizedBox(height: 2.h),

            const Divider(color: AppColors.grey300, thickness: 0.4),
            SizedBox(height: 2.h),

            _RegisterTextButton(onTap: () {}),
          ],
        ),
      ),
    );
  }
}

class _Inputs extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10.h,
      children: [
        TextInput(hintText: "Email"),
        TextInput(
          hintText: "Senha",
          suffixIcon: Icon(Icons.visibility_off_outlined),
        ),
      ],
    );
  }
}

class _ForgotPasswordButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final typography = Theme.of(context).textTheme;

    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {},
        child: Text(
          "Esqueci minha senha",
          style: typography.labelMedium!.copyWith(color: AppColors.grey200),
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
    final typography = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: RichText(
        text: TextSpan(
          text: 'Não possui conta? ',
          style: typography.labelMedium,
          children: [
            TextSpan(
              text: 'Cadastre-se',
              style: typography.labelMedium!.copyWith(
                color: AppColors.orange500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
