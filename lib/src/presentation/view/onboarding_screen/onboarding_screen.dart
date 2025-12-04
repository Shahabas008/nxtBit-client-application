// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:nxtbit_client_application/app/router/router_constants.dart';
import 'package:nxtbit_client_application/gen/assets.gen.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_color.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_typography.dart';
import 'package:nxtbit_client_application/src/presentation/core/widgets/gradient_text.dart';
import 'package:nxtbit_client_application/src/presentation/view/onboarding_screen/widgets/onboarding_indicator.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  int currentIndex = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  final _controller = PageController();

  @override
  Widget build(BuildContext context) {
    List<Image> images = [
      Assets.images.onboarding1.image(fit: BoxFit.contain),
      Assets.images.onboarding2.image(fit: BoxFit.contain),
      Assets.images.onboarding3.image(fit: BoxFit.contain),
    ];

    List<Map<String, dynamic>> containerDetails = [
      {
        "heading": "A Smarter Way to Care for Your Car.",
        "subHeading":
            "Plan your wash in seconds with a service built for modern living.",
      },
      {
        "heading": "Your Car, In Trusted Hands.",
        "subHeading":
            "Trusted professionals delivering a spotless, refined finish every time",
      },
      {
        "heading": "Where Simplicity Meets Luxury.",
        "subHeading": "A refined, intuitive experience built around you.",
      },
    ];

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              controller: _controller,
              children: List.generate(
                3,
                (pageIndex) => Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20.dp),
                      child: images[pageIndex],
                    ),
                    GradientText(
                      containerDetails[pageIndex]["heading"],
                      style: AppTypography.dmSerifRegular.copyWith(
                        fontSize: 40.sp,
                        height: 1.2,
                      ),
                      textAlign: TextAlign.center,
                      gradient: AppColors.primaryGradient,
                    ),
                    Gap(20.dp),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 40.dp),
                      child: Text(
                        containerDetails[pageIndex]["subHeading"],
                        textAlign: TextAlign.center,
                        style: AppTypography.sfProRegular.copyWith(
                          fontSize: 18.sp,
                          color: AppColors.whiteColor,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 24.dp, vertical: 32.dp),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: List.generate(
                    3,
                    (index) => Padding(
                      padding: EdgeInsets.only(right: 12.dp),
                      child: OnBoardingDots(isActive: currentIndex == index),
                    ),
                  ),
                ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          RouterConstants.loginRoute,
                        );
                      },
                      child: GradientText(
                        "Skip ",
                        gradient: AppColors.primaryGradient,
                      ),
                    ),
                    Gap(16.dp),
                    InkWell(
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          RouterConstants.loginRoute,
                        );
                      },
                      child: Container(
                        height: 60.dp,
                        width: 70.dp,
                        padding: EdgeInsets.all(12.dp),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.all(
                            Radius.circular(20.dp),
                          ),
                        ),
                        child: Icon(
                          MdiIcons.chevronDoubleRight,
                          size: 34.dp,
                          color: AppColors.blackColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
