import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nxtbit_client_application/app/locator/locator.dart';
import 'package:nxtbit_client_application/src/application/connectivity_bloc/connectivity_bloc.dart';

List<BlocProvider> kBlocProviders = [
    BlocProvider<ConnectivityBloc>(
    create: (context) =>
        getIt<ConnectivityBloc>()..add(const ConnectivityEvent.observe()),
  ),
];
