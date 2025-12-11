import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/auth/presentation/forgot_password/forgot_password_state.dart';
import 'package:revit_mobile/src/auth/presentation/forgot_password/forgot_password_viewmodel.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class ForgotPasswordPage extends ConsumerWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(forgotPasswordViewModelProvider.notifier);
    final state = ref.watch(forgotPasswordViewModelProvider);

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final typography = Theme.of(context).textTheme;

    final logoAssetPath = isDarkMode
        ? 'assets/images/symbol-dark.svg'
        : 'assets/images/symbol-light.svg';

    // Listener para mostrar mensagem de sucesso
    ref.listen<
      bool
    >(forgotPasswordViewModelProvider.select((s) => s.isSuccess), (
      previous,
      current,
    ) {
      if (current && previous != current) {
        CustomSnackbar.show(
          context,
          'Se a conta existir, um email será enviado para redefinir sua senha.',
          isError: false,
        );
        // Volta para a tela de login após mostrar a mensagem
        Future.delayed(const Duration(seconds: 2), () {
          vm.goBack();
        });
      }
    });

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: vm.goBack,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 5.h,
          children: [
            SizedBox(height: (kToolbarHeight).h),

            SvgPicture.asset(logoAssetPath, height: 160.h),

            Align(
              alignment: Alignment.centerLeft,
              child: Text("Esqueci minha senha", style: typography.titleLarge),
            ),

            SizedBox(height: 2.h),

            Text(
              "Informe seu email ou nome de usuário. Se a conta existir, um email será enviado para redefinir sua senha.",
              style: typography.bodyMedium?.copyWith(color: AppColors.grey200),
            ),

            SizedBox(height: 5.h),

            _ForgotPasswordForm(vm: vm, state: state),

            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }
}

class _ForgotPasswordForm extends StatefulWidget {
  const _ForgotPasswordForm({required this.vm, required this.state});

  final ForgotPasswordViewModel vm;
  final ForgotPasswordState state;

  @override
  State<_ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<_ForgotPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _identifierController;

  @override
  void initState() {
    super.initState();
    _identifierController = TextEditingController(
      text: widget.state.identifier,
    );
  }

  @override
  void didUpdateWidget(_ForgotPasswordForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.state.identifier != widget.state.identifier) {
      _identifierController.text = widget.state.identifier;
    }
  }

  @override
  void dispose() {
    _identifierController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = widget.state.isLoading;
    final isFormValid = widget.state.isFormValid;
    final isButtonEnabled = isFormValid && !isLoading;

    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUnfocus,
      child: Column(
        spacing: 10.h,
        children: [
          TextInput(
            controller: _identifierController,
            hintText: "Email/Nome de usuário",
            onValueChanged: widget.vm.setIdentifier,
            validator: widget.vm.validateIdentifier,
          ),

          SizedBox(
            width: double.infinity,
            height: 50.h,
            child: ElevatedButton(
              onPressed: isButtonEnabled
                  ? () {
                      if (_formKey.currentState!.validate()) {
                        widget.vm.requestPasswordReset();
                      }
                    }
                  : null,
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Enviar"),
            ),
          ),
        ],
      ),
    );
  }
}
