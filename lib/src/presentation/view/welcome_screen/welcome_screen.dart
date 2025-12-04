import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:nxtbit_client_application/app/router/router_constants.dart';
import 'package:nxtbit_client_application/gen/assets.gen.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_color.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_typography.dart';
import 'package:nxtbit_client_application/src/presentation/core/widgets/gradient_text.dart';
import 'package:nxtbit_client_application/src/presentation/core/widgets/primary_button.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.dp),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Gap(50.dp),
                Align(
                  alignment: Alignment.center,
                  child: SizedBox(
                    width: 45.w,
                    child: Assets.images.logo.image(fit: BoxFit.contain),
                  ),
                ),
                Gap(6.dp),
                GradientText(
                  "Premium Car Care.",
                  gradient: AppColors.primaryGradient,
                  style: AppTypography.dmSerifRegular.copyWith(
                    fontSize: 46.38.sp,
                    height: 1,
                  ),
                ),
                Text(
                  "Perfected for You.",
                  style: AppTypography.dmSerifRegular.copyWith(
                    fontSize: 46.38.sp,
                  ),
                ),
                Gap(24.dp),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Experience a ",
                        style: AppTypography.sfProRegular.copyWith(
                          color: AppColors.whiteColor,
                        ),
                      ),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.baseline,
                        baseline: TextBaseline.alphabetic,
                        child: GradientText(
                          "New standard of shine.",
                          gradient: AppColors.primaryGradient,
                          style: AppTypography.dmSerifRegular.copyWith(),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 16.dp),
              child: Column(
                children: [
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: AppTypography.sfProRegular.copyWith(
                        color: AppColors.whiteColor,
                      ),
                      children: [
                        TextSpan(text: "PREMIUM CARE   "),
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: GradientText(
                            "●",
                            gradient: AppColors.primaryGradient,
                            style: AppTypography.dmSerifRegular.copyWith(
                              fontSize: 15.sp,
                            ),
                          ),
                        ),
                        TextSpan(text: "   VERIFIED STAFF   "),
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: GradientText(
                            "●",
                            gradient: AppColors.primaryGradient,
                            style: AppTypography.dmSerifRegular.copyWith(
                              fontSize: 15.sp,
                              height: 3,
                            ),
                          ),
                        ),
                        TextSpan(text: "   GUARANTEED SHINE"),
                      ],
                    ),
                  ),
                  Gap(32.dp),
                  PrimaryButton(
                    title: Text("Get Started"),
                    onTap: () {
                      Navigator.pushReplacementNamed(
                        context,
                        RouterConstants.onBoardingRoute,
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
