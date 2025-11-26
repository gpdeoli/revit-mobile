import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/src/auth/presentation/register/widgets/step_counter.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class RegisterNamePage extends ConsumerWidget {
  RegisterNamePage({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(registerNameVMProvider.notifier);
    final name = ref.watch(registerNameVMProvider);

    final isButtonEnabled = name != null && name.isNotEmpty;

    final typography = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 32.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10.h,
        children: [
          SizedBox(height: kToolbarHeight),

          StepCounter(step: 1, totalSteps: 5),

          SizedBox(height: 140.h),
          Align(
            alignment: Alignment.centerLeft,
            child: Text("Qual seu nome?", style: typography.labelLarge),
          ),
          Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              spacing: 20.h,
              children: [
                TextInput(
                  hintText: "Lucas",
                  initialValue: name,
                  onValueChanged: vm.setName,
                  validator: vm.validateName,
                ),

                SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child: ElevatedButton(
                    onPressed: isButtonEnabled
                        ? () => _nextPage(
                            context,
                            () => vm.nextPage(
                              () => context.push(Routes.registerNickname),
                            ),
                          )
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

  void _nextPage(BuildContext context, VoidCallback redirect) {
    final isFormOk = _formKey.currentState?.validate() ?? false;
    if (isFormOk) {
      redirect();
    }
  }
}
