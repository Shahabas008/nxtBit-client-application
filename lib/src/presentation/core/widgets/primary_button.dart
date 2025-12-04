import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_color.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_typography.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

class PrimaryButton extends StatelessWidget {
  final Widget title;
  final Image? icon;
  final Color? color;
  final Gradient? gradient;
  final Function? onTap;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  final double? height;
  final double? borderRadius;

  const PrimaryButton({
    super.key,
    this.icon,
    this.onTap,
    this.padding,
    this.borderRadius,
    this.color,
    this.gradient,
    this.height,
    this.textStyle,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap != null ? () => onTap!() : null,
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        height: height ?? (65.dp),
        padding:
            padding ?? EdgeInsets.symmetric(vertical: 9.dp, horizontal: 16.dp),
        decoration: BoxDecoration(
          gradient:
              gradient ?? (color != null ? null : AppColors.primaryGradient),
          color: gradient == null ? (color ?? AppColors.primaryColor) : null,
          borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 15)),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DefaultTextStyle.merge(
              style:
                  textStyle ??
                  AppTypography.sfProSemiBold.copyWith(
                    color: AppColors.blackColor,
                    fontSize: 18.sp,
                  ),
              child: title,
            ),
            if (icon != null) Gap(10.dp),
            icon ?? const SizedBox(),
          ],
        ),
      ),
    );
  }
}
