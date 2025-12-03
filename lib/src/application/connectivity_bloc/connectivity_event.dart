part of 'connectivity_bloc.dart';

@freezed
class ConnectivityEvent with _$ConnectivityEvent {
  // Triggered when the app starts to listen to the stream
  const factory ConnectivityEvent.observe() = _Observe;
  
  // Internal event triggered when the stream emits a new value
  const factory ConnectivityEvent.notify(List<ConnectivityResult> results) = _Notify;
}