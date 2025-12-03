import 'package:flutter/material.dart';
import 'package:nxtbit_client_application/app/router/router_constants.dart';
import 'package:nxtbit_client_application/gen/assets.gen.dart';
import 'package:nxtbit_client_application/src/presentation/core/widgets/primary_loading_widget.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(
                    // ignore: use_build_context_synchronously
                    context, RouterConstants.welcomeRoute);
});
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(),
          Align(
            child: SizedBox(
              width: 65.w,
              child: Assets.images.logo.image(fit: BoxFit.contain),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 0, 50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [primaryLoadingWidget(height: 32, width: 32)],
            ),
          ),
        ],
      ),
    );
  }
}
