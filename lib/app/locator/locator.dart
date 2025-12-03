import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:nxtbit_client_application/app/locator/locator.config.dart';

final getIt = GetIt.instance;
@InjectableInit()
void configureDependencies()=> getIt.init();