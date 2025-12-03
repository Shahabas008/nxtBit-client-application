// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:nxtbit_client_application/app/services/api_services/api_services.dart'
    as _i36;
import 'package:nxtbit_client_application/app/services/connectivity_service.dart'
    as _i237;
import 'package:nxtbit_client_application/src/application/connectivity_bloc/connectivity_bloc.dart'
    as _i44;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i36.Api>(() => _i36.Api());
    gh.lazySingleton<_i237.ConnectivityService>(
      () => _i237.ConnectivityService(),
    );
    gh.factory<_i44.ConnectivityBloc>(
      () => _i44.ConnectivityBloc(gh<_i237.ConnectivityService>()),
    );
    return this;
  }
}
