part of 'connectivity_bloc.dart';

@freezed
class ConnectivityState with _$ConnectivityState {
  factory ConnectivityState({
    required bool isConnected,
    required List<ConnectivityResult> connectionTypes,
  }) = _ConnectivityState;

  factory ConnectivityState.initial() => ConnectivityState(
    isConnected: true, // Default to true or checking
    connectionTypes: [],
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
