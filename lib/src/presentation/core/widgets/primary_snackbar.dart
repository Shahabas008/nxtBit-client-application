import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_color.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_typography.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

class PrimarySnackbar {
  static void show({
    required BuildContext context,
    required String message,
    required IconData icon,
    required Color backgroundColor,
    Duration duration = const Duration(seconds: 3),
  }) {
    Flushbar(
      animationDuration: const Duration(milliseconds: 500),
      backgroundColor: backgroundColor,
      flushbarStyle: FlushbarStyle.FLOATING,
      flushbarPosition: FlushbarPosition.BOTTOM,
      // message: message,
      // messageSize: 16.sp,
      // messageColor: AppColors.whiteColor,
      messageText: Text(
        message,
        style: AppTypography.sfProBold.copyWith(
          color: AppColors.whiteColor,
          fontSize: 16.sp,
        ),
      ),
      icon: Icon(icon, color: AppColors.whiteColor, size: 28.0),
      duration: duration,
      leftBarIndicatorColor: Colors.transparent,
    ).show(context);
  }
}
