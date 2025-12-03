import 'package:flutter/material.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_color.dart';

Widget primaryLoadingWidget({double? height, double? width, Color? color}) {
  return SizedBox(
    height: height ?? 16,
    width: width ?? 16,
    child: CircularProgressIndicator(
      strokeWidth: 2.0,
      color: color ?? AppColors.whiteColor,
    ),
  );
}
