import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';
import 'package:revit_mobile/src/auth/presentation/register/password/register_password_viewmodel.dart';
import 'package:revit_mobile/src/auth/presentation/register/widgets/step_counter.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class RegisterPasswordPage extends ConsumerStatefulWidget {
  const RegisterPasswordPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _RegisterPasswordPageState();
}

class _RegisterPasswordPageState extends ConsumerState<RegisterPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final inital = ref.read(registerPasswordVMProvider).password;
    _controller = TextEditingController(text: inital);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showSnackBar(BuildContext context, String? error) {
    if (error != null) {
      CustomSnackbar.show(context, error, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = ref.read(registerPasswordVMProvider.notifier);
    final state = ref.watch(registerPasswordVMProvider);

    final isButtonEnabled = state.isFormValid && !state.isLoading;

    final typography = Theme.of(context).textTheme;

    ref.listen<String?>(
      registerPasswordVMProvider.select((vm) => vm.signUpError),
      (_, newError) => _showSnackBar(context, newError),
    );

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 32.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10.h,
        children: [
          SizedBox(height: kToolbarHeight),

          StepCounter(step: 5, totalSteps: 5),

          SizedBox(height: 140.h),
          Align(
            alignment: Alignment.centerLeft,
            child: Text("E a senha?", style: typography.labelLarge),
          ),
          Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              spacing: 20.h,
              children: [
                TextInput(
                  hintText: "********",
                  obscureText: !state.isVisible,
                  controller: _controller,
                  onValueChanged: vm.setPassword,
                  validator: vm.validatePassword,
                  suffixIcon: IconButton(
                    onPressed: vm.toggleVisibility,
                    icon: Icon(
                      state.isVisible
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                  ),
                ),

                SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child: ElevatedButton(
                    onPressed: isButtonEnabled
                        ? () => _nextPage(context, vm)
                        : null,
                    child: Text("Concluir"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _nextPage(BuildContext context, RegisterPasswordViewModel vm) {
    final isFormOk = _formKey.currentState?.validate() ?? false;
    if (isFormOk) vm.signUp(context);
  }
}
