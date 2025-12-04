import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:nxtbit_client_application/app/router/router_constants.dart';
import 'package:nxtbit_client_application/gen/assets.gen.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_color.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_typography.dart';
import 'package:nxtbit_client_application/src/presentation/core/widgets/gradient_text.dart';
import 'package:nxtbit_client_application/src/presentation/core/widgets/primary_button.dart';
import 'package:nxtbit_client_application/src/presentation/core/widgets/primary_text_form_field.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool isObscure = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      resizeToAvoidBottomInset: false,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.dp),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(50.dp),
                    GradientText(
                      "Sign Up",
                      gradient: AppColors.primaryGradient,
                      style: AppTypography.dmSerifRegular.copyWith(
                        fontSize: 36.sp,
                      ),
                    ),
                    Text(
                      "Start your House of Shine experience.",
                      style: AppTypography.sfProRegular.copyWith(
                        fontSize: 18.dp,
                      ),
                    ),
                    Gap(50.dp),
                    PrimaryTextFormField(
                      hint: "Name",
                      prefixIcon: Assets.images.userSingleIC.svg(
                        fit: BoxFit.contain,
                        width: 18.dp,
                        height: 18.dp,
                      ),
                    ),
                    Gap(18.dp),
                    PrimaryTextFormField(
                      hint: "Email or Phone number",
                      prefixIcon: Assets.images.mailIC.svg(
                        fit: BoxFit.contain,
                        width: 18.dp,
                        height: 18.dp,
                      ),
                    ),
                    Gap(18.dp),
                    PrimaryTextFormField(
                      hint: "Password",
                      prefixIcon: Assets.images.lockIC.svg(
                        fit: BoxFit.contain,
                        width: 18.dp,
                        height: 18.dp,
                      ),
                      obscureText: isObscure,
                      suffix: GestureDetector(
                        onTap: () {
                          setState(() {
                            isObscure = !isObscure;
                          });
                        },
                        child: isObscure
                            ? Assets.images.eyeOffIC.svg(
                                width: 22.dp,
                                height: 22.dp,
                              )
                            : Icon(
                                Icons.remove_red_eye_outlined,
                                color: Color(0xffA2A2A2),
                                size: 24.dp,
                              ),
                      ),
                    ),
                    Gap(20.dp),
                    Align(
                      alignment: Alignment.center,
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text:
                                  "By creating an account, you agree to \nour ",
                              style: AppTypography.sfProRegular.copyWith(
                                color: AppColors.whiteColor,
                              ),
                            ),
                            WidgetSpan(
                              alignment: PlaceholderAlignment.baseline,
                              baseline: TextBaseline.alphabetic,
                              child: GradientText(
                                "Privacy Policy.",
                                gradient: AppColors.primaryGradient,
                                style: AppTypography.sfProSemiBold.copyWith(
                                  height: 2.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Gap(15.dp),
                    PrimaryButton(onTap: () {}, title: Text("Sign Up")),
                    Gap(15.dp),
                    Align(
                      alignment: Alignment.center,
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "Sign up with ",
                              style: AppTypography.sfProRegular.copyWith(
                                color: AppColors.whiteColor,
                              ),
                            ),
                            WidgetSpan(
                              alignment: PlaceholderAlignment.baseline,
                              baseline: TextBaseline.alphabetic,
                              child: GradientText(
                                "OTP",
                                gradient: AppColors.primaryGradient,
                                style: AppTypography.sfProSemiBold.copyWith(
                                  height: 2.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Gap(20.dp),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Divider(
                            color: AppColors.strokeColor2,
                            thickness: 1.dp,
                            height: 1.dp,
                            indent: 40.dp,
                          ),
                        ),
                        Gap(30.dp),
                        Text(
                          "or",
                          style: AppTypography.sfProRegular.copyWith(
                            fontSize: 14.sp,
                          ),
                        ),
                        Gap(30.dp),
                        Expanded(
                          child: Divider(
                            color: AppColors.strokeColor2,
                            thickness: 1.dp,
                            endIndent: 40.dp,
                          ),
                        ),
                      ],
                    ),
                    Gap(30.dp),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.dp,
                              vertical: 20.dp,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(16.dp),
                              ),
                              border: Border.all(color: Color(0xFFD0D5DD)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Assets.images.googleIC.image(
                                  width: 20.dp,
                                  height: 20.dp,
                                ),
                                Gap(10.dp),
                                Text(
                                  "Google Sign in",
                                  style: AppTypography.sfProBold.copyWith(
                                    fontSize: 14.sp,
                                    color: AppColors.whiteColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Gap(10.dp),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.dp,
                              vertical: 20.dp,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(16.dp),
                              ),
                              border: Border.all(color: Color(0xFFD0D5DD)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Assets.images.aapleIC.svg(
                                  width: 20.dp,
                                  height: 20.dp,
                                ),
                                Gap(10.dp),
                                Text(
                                  "Apple Sign in",
                                  style: AppTypography.sfProBold.copyWith(
                                    fontSize: 14.sp,
                                    color: AppColors.whiteColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 30.dp),
            child: GestureDetector(
              onTap: () =>
                  Navigator.pushNamed(context, RouterConstants.loginRoute),
              child: Align(
                alignment: Alignment.center,
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Already have an account?  ",
                        style: AppTypography.sfProRegular.copyWith(
                          color: AppColors.whiteColor,
                        ),
                      ),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.baseline,
                        baseline: TextBaseline.alphabetic,
                        child: GradientText(
                          "Sign In",
                          gradient: AppColors.primaryGradient,
                          style: AppTypography.sfProSemiBold.copyWith(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
