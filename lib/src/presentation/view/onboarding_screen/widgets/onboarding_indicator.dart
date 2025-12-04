import 'package:flutter/material.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_color.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

class OnBoardingDots extends StatelessWidget {
  const OnBoardingDots({super.key, required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: isActive ? 14.dp : 10.dp,
      width: isActive ? 14.dp : 10.dp,
      decoration: BoxDecoration(
        gradient: isActive ? AppColors.primaryGradient : null,
        color: AppColors.whiteColor,
        borderRadius: const BorderRadius.all(Radius.circular(20)),
      ),
    );
  }
}
