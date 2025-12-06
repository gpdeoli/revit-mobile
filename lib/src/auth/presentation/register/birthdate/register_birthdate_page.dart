import 'package:flutter/material.dart';
import 'package:flutter_multi_formatter/formatters/masked_input_formatter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:revit_mobile/app/di/auth_providers.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/src/auth/presentation/register/birthdate/register_birthdate_viewmodel.dart';
import 'package:revit_mobile/src/auth/presentation/register/widgets/step_counter.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class RegisterBirthdatePage extends ConsumerStatefulWidget {
  const RegisterBirthdatePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _RegisterBirthdateState();
}

class _RegisterBirthdateState extends ConsumerState<RegisterBirthdatePage> {
  final TextEditingController _dateController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final initial = ref.read(registerBirthdateVMProvider).birthdate ?? '';
    _dateController.text = initial;
  }

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = ref.read(registerBirthdateVMProvider.notifier);
    final state = ref.watch(registerBirthdateVMProvider);

    final typography = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 32.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10.h,
        children: [
          SizedBox(height: kToolbarHeight),

          StepCounter(step: 4, totalSteps: 5),

          SizedBox(height: 140.h),
          Align(
            alignment: Alignment.centerLeft,
            child: Text("Quando você nasceu?", style: typography.labelLarge),
          ),
          Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              spacing: 20.h,
              children: [
                TextInput(
                  hintText: "00-00-0000",
                  prefixIcon: IconButton(
                    onPressed: () {
                      _setBirthdate(
                        context,
                        DateTime.tryParse(state.birthdate ?? ''),
                        vm,
                      );
                    },
                    icon: Icon(Icons.calendar_today_outlined),
                  ),
                  onValueChanged: vm.setBirthdate,
                  controller: _dateController,
                  validator: vm.validateBirthdate,
                  inputFormatters: [
                    MaskedInputFormatter(
                      '00-00-0000',
                      allowedCharMatcher: RegExp(r'[0-9]'),
                    ),
                  ],
                ),
                SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child: ElevatedButton(
                    onPressed: state.isFormValid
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
      context.pushNamed(Routes.registerPassword);
    }
  }

  void _setBirthdate(
    BuildContext context,
    DateTime? initialDate,
    RegisterBirthdateViewModel vm,
  ) async {
    final datePicked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (datePicked != null) {
      _dateController.text = DateFormat('dd-MM-yyyy').format(datePicked);
      vm.setBirthdate(_dateController.text);
    }
  }
}
