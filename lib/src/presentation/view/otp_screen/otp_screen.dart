import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_color.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_typography.dart';
import 'package:nxtbit_client_application/src/presentation/core/widgets/gradient_text.dart';
import 'package:nxtbit_client_application/src/presentation/core/widgets/primary_button.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

class OTPScreen extends StatefulWidget {
  const OTPScreen({super.key});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final List<TextEditingController> _controllers = List.generate(
    4,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());

  // 2. Timer state variables
  int _start = 23;
  Timer? _timer;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    // Always dispose timer, controllers, and focus nodes to prevent leaks
    _timer?.cancel();
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  // Timer Logic
  void startTimer() {
    _canResend = false;
    _start = 59;
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(oneSec, (Timer timer) {
      if (_start == 0) {
        setState(() {
          timer.cancel();
          _canResend = true;
        });
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  void _onFieldChanged(String value, int index) {
    if (value.isNotEmpty) {
      if (index < 3) {
        FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
      } else {
        FocusScope.of(context).unfocus();
        _submitOtp();
      }
    } else if (value.isEmpty && index > 0) {
      FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
    }
  }

  void _submitOtp() {
    String otp = _controllers.map((e) => e.text).join();
    // Add your API verification call here
  }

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
                      "Enter OTP",
                      gradient: AppColors.primaryGradient,
                      style: AppTypography.dmSerifRegular.copyWith(
                        fontSize: 36.sp,
                      ),
                    ),
                    Text(
                      "We’ve sent a 4-digit code to 7216543210 ",
                      style: AppTypography.sfProRegular.copyWith(
                        fontSize: 18.dp,
                      ),
                    ),
                    Gap(50.dp),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: List.generate(4, (index) {
                        return Padding(
                          padding: EdgeInsets.fromLTRB(0, 0, 12.dp, 0),
                          child: Container(
                            alignment: Alignment.center,
                            width: 75.dp,
                            height: 75.dp,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.white,
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: TextFormField(
                              cursorColor: Colors.white,
                              controller: _controllers[index],
                              focusNode: _focusNodes[index],

                              autofocus: index == 0,
                              textAlign: TextAlign.center,
                              keyboardType: TextInputType.number,
                              style: TextStyle(
                                fontSize: 20.dp,
                                color: Colors.white,
                                fontWeight: FontWeight.normal,
                              ),
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(1),
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              decoration: InputDecoration(
                                border: InputBorder.none,
                              ),
                              onChanged: (value) =>
                                  _onFieldChanged(value, index),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        _canResend
                            ? GestureDetector(
                                onTap: () {
                                  setState(() {
                                    startTimer();
                                  });
                                },
                                child: GradientText(
                                  "Resend OTP",
                                  gradient: AppColors.primaryGradient,
                                  style: AppTypography.sfProRegular.copyWith(
                                    fontSize: 16.dp,
                                  ),
                                ),
                              )
                            : Text(
                                "Resend OTP in ",
                                style: AppTypography.sfProRegular.copyWith(
                                  fontSize: 16.dp,
                                  color: AppColors.whiteColor,
                                ),
                              ),

                        if (!_canResend)
                          Text(
                            "${_start}s",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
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
            padding: EdgeInsetsGeometry.fromLTRB(16.dp, 0, 16.dp, 30.dp),
            child: PrimaryButton(title: Text("Sign In"), onTap: () {}),
          ),
        ],
      ),
    );
  }
}
