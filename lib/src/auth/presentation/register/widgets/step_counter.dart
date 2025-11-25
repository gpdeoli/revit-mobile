import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';

class StepCounter extends StatelessWidget {
  const StepCounter({super.key, required this.step, required this.totalSteps});

  final int step;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();
    final typography = Theme.of(context).textTheme;

    return Column(
      spacing: 2.h,
      children: [
        Text(
          'Passo $step de $totalSteps',
          style: typography.labelMedium?.copyWith(
            color: themeExtension?.stepCounterTextColor,
          ),
        ),
        Row(
          spacing: 8.w,
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(totalSteps, (index) {
            return _CircleStepCounter(
              color: index + 1 == step
                  ? themeExtension?.activeCircleStepColor
                  : themeExtension?.circleStepColor,
            );
          }),
        ),
      ],
    );
  }
}

class _CircleStepCounter extends StatelessWidget {
  const _CircleStepCounter({required this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14.w,
      height: 14.h,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
