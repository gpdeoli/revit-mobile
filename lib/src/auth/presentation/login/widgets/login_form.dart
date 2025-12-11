import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/auth/domain/models/errors/login_errors.dart';
import 'package:revit_mobile/src/auth/presentation/login/login_viewmodel.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class LoginForm extends ConsumerWidget {
  LoginForm({super.key, required this.vm});

  final _formKey = GlobalKey<FormState>();
  final LoginViewModel vm;

  void _submit(BuildContext context, LoginErrors? loginError) {
    if (_formKey.currentState!.validate()) {
      vm.login();
      _showSnackBar(context, loginError);
    }
  }

  void _showSnackBar(BuildContext context, LoginErrors? loginError) {
    switch (loginError) {
      case LoginErrors.unauthorized:
        CustomSnackbar.show(context, "Credenciais inválidas", isError: true);
      case LoginErrors.serverError:
        CustomSnackbar.show(
          context,
          "Erro ao contatar servidor. Tente novamente mais tarde.",
          isError: true,
        );
      case LoginErrors.unknowknError:
        CustomSnackbar.show(
          context,
          "Ocorreu um erro inesperado.",
          isError: true,
        );
      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(loginViewModelProvider);

    final passVisible = state.passVisible;
    final isLoading = state.isLoading;
    final loginError = state.loginError;

    final isFormValid = state.isFormValid;
    final isButtonEnabled = isFormValid && !isLoading;

    ref.listen<LoginErrors?>(
      loginViewModelProvider.select((vm) => vm.loginError),
      (previousError, newError) {
        if (newError != null) {
          _showSnackBar(context, newError);
        }
      },
    );

    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUnfocus,
      child: Column(
        spacing: 10.h,
        children: [
          TextInput(
            hintText: "Email/Nome de usuário",
            onValueChanged: vm.setIdentifier,
            validator: vm.validateIdentifier,
          ),
          TextInput(
            hintText: "Senha",
            obscureText: !passVisible,
            suffixIcon: IconButton(
              icon: passVisible
                  ? Icon(Icons.visibility_outlined)
                  : Icon(Icons.visibility_off_outlined),
              onPressed: vm.setPassVisiblity,
            ),
            onValueChanged: vm.setPassword,
            validator: vm.validatePassword,
          ),
          _ForgotPasswordButton(onTap: vm.goToForgotPassword),

          SizedBox(
            width: double.infinity,
            height: 50.h,
            child: ElevatedButton(
              onPressed: isButtonEnabled
                  ? () => _submit(context, loginError)
                  : null,
              child: isLoading
                  ? CircularProgressIndicator(color: Colors.white)
                  : Text("Entrar"),
            ),
          ),
        ],
      ),
    );
  }
}

class _ForgotPasswordButton extends StatelessWidget {
  const _ForgotPasswordButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final typography = Theme.of(context).textTheme;

    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: onTap,
        child: Text(
          "Esqueci minha senha",
          style: typography.labelMedium!.copyWith(color: AppColors.grey200),
        ),
      ),
    );
  }
}
