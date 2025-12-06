import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/src/auth/presentation/register/widgets/step_counter.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class RegisterEmailPage extends ConsumerWidget {
  RegisterEmailPage({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(registerEmailVMProvider.notifier);
    final state = ref.watch(registerEmailVMProvider);

    final isButtonEnabled = state.isFormValid && !state.isChecking;

    final typography = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 32.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10.h,
        children: [
          SizedBox(height: kToolbarHeight),

          StepCounter(step: 3, totalSteps: 5),

          SizedBox(height: 140.h),
          Align(
            alignment: Alignment.centerLeft,
            child: Text("Qual email?", style: typography.labelLarge),
          ),
          Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              spacing: 20.h,
              children: [
                TextInput(
                  hintText: 'email@email.com',
                  initialValue: state.email,
                  onValueChanged: vm.setEmail,
                  validator: vm.validateEmail,
                  errorMessage: state.availabilityError,
                  suffixIcon: _displaySuffixIcon(
                    state.availabilityError,
                    state.isChecking,
                    state.isFormValid,
                    colorScheme.onSurface,
                    () => vm.setEmail(null),
                  ),
                ),

                SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child: ElevatedButton(
                    onPressed: isButtonEnabled
                        ? () => _nextPage(context)
                        : null,
                    child: Text("Continuar"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _nextPage(BuildContext context) {
    final isFormOk = _formKey.currentState?.validate() ?? false;
    if (isFormOk) {
      context.pushNamed(Routes.registerBirthdate);
    }
  }

  Widget? _displaySuffixIcon(
    String? error,
    bool isLoading,
    bool isFormValid,
    Color? cpiColor,
    VoidCallback onClose,
  ) {
    if (!isLoading && error == null && isFormValid == true) {
      return Icon(Icons.check);
    }

    return null;
  }
}
