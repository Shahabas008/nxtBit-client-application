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

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLoginOTPScreen = true;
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
                      "Sign In",
                      gradient: AppColors.primaryGradient,
                      style: AppTypography.dmSerifRegular.copyWith(
                        fontSize: 36.sp,
                      ),
                    ),
                    Text(
                      "Welcome back! Please enter your details.",
                      style: AppTypography.sfProRegular.copyWith(
                        fontSize: 18.dp,
                      ),
                    ),
                    Gap(50.dp),
                    isLoginOTPScreen == true
                        ? PrimaryTextFormField(
                            hint: "Email or Phone number",
                            textInputAction: TextInputAction.done,
                            prefixIcon: Assets.images.mailIC.svg(
                              fit: BoxFit.contain,
                              width: 18.dp,
                              height: 18.dp,
                            ),
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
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
                                textInputAction: TextInputAction.done,
                                prefixIcon: Assets.images.mailIC.svg(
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
                              Gap(15.dp),
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "Forgot Password? ",
                                      style: AppTypography.sfProRegular
                                          .copyWith(
                                            color: AppColors.whiteColor,
                                          ),
                                    ),
                                    WidgetSpan(
                                      alignment: PlaceholderAlignment.baseline,
                                      baseline: TextBaseline.alphabetic,
                                      child: GradientText(
                                        "Reset it",
                                        gradient: AppColors.primaryGradient,
                                        style: AppTypography.sfProSemiBold
                                            .copyWith(),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                    Gap(40.dp),
                    PrimaryButton(
                      onTap: () {
                        Navigator.pushNamed(context, RouterConstants.otpRoute);
                      },
                      title: Text("Send OTP"),
                    ),
                    Gap(30.dp),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isLoginOTPScreen = !isLoginOTPScreen;
                        });
                      },
                      child: Align(
                        alignment: Alignment.center,
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "Sign in with ",
                                style: AppTypography.sfProRegular.copyWith(
                                  color: AppColors.whiteColor,
                                ),
                              ),
                              WidgetSpan(
                                alignment: PlaceholderAlignment.baseline,
                                baseline: TextBaseline.alphabetic,
                                child: GradientText(
                                  isLoginOTPScreen == true ? "Password" : "OTP",
                                  gradient: AppColors.primaryGradient,
                                  style: AppTypography.sfProSemiBold.copyWith(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Gap(30.dp),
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
                              vertical: 18.dp,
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
                              vertical: 18.dp,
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
                  Navigator.pushNamed(context, RouterConstants.signUpRoute),
              child: Align(
                alignment: Alignment.center,
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Don’t have an account?  ",
                        style: AppTypography.sfProRegular.copyWith(
                          color: AppColors.whiteColor,
                        ),
                      ),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.baseline,
                        baseline: TextBaseline.alphabetic,
                        child: GradientText(
                          "Sign Up",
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
