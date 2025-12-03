import "package:flutter/material.dart";
import "package:nxtbit_client_application/app/app.dart";
import "package:nxtbit_client_application/app/locator/locator.dart";
import "package:nxtbit_client_application/app/services/local_storage_service.dart";

void main() async {
  configureDependencies();
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage.init();
  runApp(const MyApp());
}
