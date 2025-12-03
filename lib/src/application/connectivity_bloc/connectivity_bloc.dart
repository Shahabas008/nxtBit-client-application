import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:nxtbit_client_application/app/services/connectivity_service.dart';

part 'connectivity_event.dart';
part 'connectivity_state.dart';
part 'connectivity_bloc.freezed.dart';

@injectable
class ConnectivityBloc extends Bloc<ConnectivityEvent, ConnectivityState> {
  final ConnectivityService _connectivityService;
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  ConnectivityBloc(this._connectivityService)
      : super(ConnectivityState.initial()) {
    on<_Observe>(_onObserve);
    on<_Notify>(_onNotify);
  }

  FutureOr<void> _onObserve(
    _Observe event,
    Emitter<ConnectivityState> emit,
  ) async {
    // 1. Check initial status immediately
    final initialResult = await _connectivityService.checkConnectivity();
    add(ConnectivityEvent.notify(initialResult));

    // 2. Listen to the stream for future changes
    _subscription?.cancel();
    _subscription = _connectivityService.onConnectivityChanged.listen((results) {
      add(ConnectivityEvent.notify(results));
    });
  }

  FutureOr<void> _onNotify(
    _Notify event,
    Emitter<ConnectivityState> emit,
  ) {
    // Logic: If the list contains 'none', we are disconnected.
    // connectivity_plus v6 returns a List because devices can have multiple connections (Wifi + Mobile).
    final isConnected = !event.results.contains(ConnectivityResult.none);

    emit(state.copyWith(
      isConnected: isConnected,
      connectionTypes: event.results,
    ));
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}