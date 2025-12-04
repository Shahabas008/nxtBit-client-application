import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:nxtbit_client_application/app/providers/providers.dart';
import 'package:nxtbit_client_application/app/router/router.dart';
import 'package:nxtbit_client_application/src/application/connectivity_bloc/connectivity_bloc.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_color.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_typography.dart';
import 'package:nxtbit_client_application/src/presentation/view/login_screen/login_screen.dart';
import 'package:nxtbit_client_application/src/presentation/view/otp_screen/otp_screen.dart';
import 'package:nxtbit_client_application/src/presentation/view/sign_up.dart/sign_up.dart';
import 'package:nxtbit_client_application/src/presentation/view/splash_screen/splash_screen.dart';
import 'package:nxtbit_client_application/src/presentation/view/welcome_screen/welcome_screen.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return TheResponsiveBuilder(
      baselineHeight: 926,
      baselineWidth: 428,
      builder: (context, orientation, screenType) {
        return MultiBlocProvider(
          providers: kBlocProviders,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            navigatorKey: navigatorKey,
            builder: (context, child) {
              return AnnotatedRegion<SystemUiOverlayStyle>(
                value: const SystemUiOverlayStyle(
                  statusBarColor: Colors.transparent,
                  statusBarIconBrightness: Brightness.light,
                  statusBarBrightness: Brightness.light,
                ),
                child: Container(
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/primary_bg.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: BlocListener<ConnectivityBloc, ConnectivityState>(
                    listener: (context, state) {
                      if (!state.isConnected) {
                        if (navigatorKey.currentContext != null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Row(
                                children: [
                                  const Icon(
                                    Icons.wifi_off,
                                    color: Colors.white,
                                  ),
                                  Gap(8.dp),
                                  Text(
                                    "No Internet Connection",
                                    style: AppTypography.sfProMedium.copyWith(
                                      color: AppColors.whiteColor,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                ],
                              ),
                              backgroundColor: Colors.red,
                              duration: const Duration(days: 1),
                            ),
                          );
                        }
                      }
                    },
                    child: child!,
                  ),
                ),
              );
            },
            theme: ThemeData(
              appBarTheme: const AppBarTheme(
                scrolledUnderElevation: 0,
                backgroundColor: Colors.transparent,
                elevation: 0,
              ),
              scaffoldBackgroundColor: Colors.transparent,
              checkboxTheme: CheckboxThemeData(
                overlayColor: WidgetStateProperty.all(Colors.transparent),
              ),
              textButtonTheme: TextButtonThemeData(
                style: ButtonStyle(
                  overlayColor: WidgetStateProperty.all(Colors.transparent),
                ),
              ),
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
            ),
            onGenerateRoute: AppRouter.generateRoute,
            home: const SplashScreen(),
          ),
        );
      },
    );
  }
}
