// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'connectivity_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConnectivityEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectivityEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConnectivityEvent()';
}


}

/// @nodoc
class $ConnectivityEventCopyWith<$Res>  {
$ConnectivityEventCopyWith(ConnectivityEvent _, $Res Function(ConnectivityEvent) __);
}


/// Adds pattern-matching-related methods to [ConnectivityEvent].
extension ConnectivityEventPatterns on ConnectivityEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Observe value)?  observe,TResult Function( _Notify value)?  notify,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Observe() when observe != null:
return observe(_that);case _Notify() when notify != null:
return notify(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Observe value)  observe,required TResult Function( _Notify value)  notify,}){
final _that = this;
switch (_that) {
case _Observe():
return observe(_that);case _Notify():
return notify(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Observe value)?  observe,TResult? Function( _Notify value)?  notify,}){
final _that = this;
switch (_that) {
case _Observe() when observe != null:
return observe(_that);case _Notify() when notify != null:
return notify(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  observe,TResult Function( List<ConnectivityResult> results)?  notify,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Observe() when observe != null:
return observe();case _Notify() when notify != null:
return notify(_that.results);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  observe,required TResult Function( List<ConnectivityResult> results)  notify,}) {final _that = this;
switch (_that) {
case _Observe():
return observe();case _Notify():
return notify(_that.results);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  observe,TResult? Function( List<ConnectivityResult> results)?  notify,}) {final _that = this;
switch (_that) {
case _Observe() when observe != null:
return observe();case _Notify() when notify != null:
return notify(_that.results);case _:
  return null;

}
}

}

/// @nodoc


class _Observe implements ConnectivityEvent {
  const _Observe();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Observe);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConnectivityEvent.observe()';
}


}




/// @nodoc


class _Notify implements ConnectivityEvent {
  const _Notify(final  List<ConnectivityResult> results): _results = results;
  

 final  List<ConnectivityResult> _results;
 List<ConnectivityResult> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of ConnectivityEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotifyCopyWith<_Notify> get copyWith => __$NotifyCopyWithImpl<_Notify>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Notify&&const DeepCollectionEquality().equals(other._results, _results));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_results));

@override
String toString() {
  return 'ConnectivityEvent.notify(results: $results)';
}


}

/// @nodoc
abstract mixin class _$NotifyCopyWith<$Res> implements $ConnectivityEventCopyWith<$Res> {
  factory _$NotifyCopyWith(_Notify value, $Res Function(_Notify) _then) = __$NotifyCopyWithImpl;
@useResult
$Res call({
 List<ConnectivityResult> results
});




}
/// @nodoc
class __$NotifyCopyWithImpl<$Res>
    implements _$NotifyCopyWith<$Res> {
  __$NotifyCopyWithImpl(this._self, this._then);

  final _Notify _self;
  final $Res Function(_Notify) _then;

/// Create a copy of ConnectivityEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? results = null,}) {
  return _then(_Notify(
null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<ConnectivityResult>,
  ));
}


}

/// @nodoc
mixin _$ConnectivityState {

 bool get isConnected; List<ConnectivityResult> get connectionTypes;
/// Create a copy of ConnectivityState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectivityStateCopyWith<ConnectivityState> get copyWith => _$ConnectivityStateCopyWithImpl<ConnectivityState>(this as ConnectivityState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectivityState&&(identical(other.isConnected, isConnected) || other.isConnected == isConnected)&&const DeepCollectionEquality().equals(other.connectionTypes, connectionTypes));
}


@override
int get hashCode => Object.hash(runtimeType,isConnected,const DeepCollectionEquality().hash(connectionTypes));

@override
String toString() {
  return 'ConnectivityState(isConnected: $isConnected, connectionTypes: $connectionTypes)';
}


}

/// @nodoc
abstract mixin class $ConnectivityStateCopyWith<$Res>  {
  factory $ConnectivityStateCopyWith(ConnectivityState value, $Res Function(ConnectivityState) _then) = _$ConnectivityStateCopyWithImpl;
@useResult
$Res call({
 bool isConnected, List<ConnectivityResult> connectionTypes
});




}
/// @nodoc
class _$ConnectivityStateCopyWithImpl<$Res>
    implements $ConnectivityStateCopyWith<$Res> {
  _$ConnectivityStateCopyWithImpl(this._self, this._then);

  final ConnectivityState _self;
  final $Res Function(ConnectivityState) _then;

/// Create a copy of ConnectivityState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isConnected = null,Object? connectionTypes = null,}) {
  return _then(_self.copyWith(
isConnected: null == isConnected ? _self.isConnected : isConnected // ignore: cast_nullable_to_non_nullable
as bool,connectionTypes: null == connectionTypes ? _self.connectionTypes : connectionTypes // ignore: cast_nullable_to_non_nullable
as List<ConnectivityResult>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConnectivityState].
extension ConnectivityStatePatterns on ConnectivityState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConnectivityState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConnectivityState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConnectivityState value)  $default,){
final _that = this;
switch (_that) {
case _ConnectivityState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConnectivityState value)?  $default,){
final _that = this;
switch (_that) {
case _ConnectivityState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isConnected,  List<ConnectivityResult> connectionTypes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConnectivityState() when $default != null:
return $default(_that.isConnected,_that.connectionTypes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isConnected,  List<ConnectivityResult> connectionTypes)  $default,) {final _that = this;
switch (_that) {
case _ConnectivityState():
return $default(_that.isConnected,_that.connectionTypes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isConnected,  List<ConnectivityResult> connectionTypes)?  $default,) {final _that = this;
switch (_that) {
case _ConnectivityState() when $default != null:
return $default(_that.isConnected,_that.connectionTypes);case _:
  return null;

}
}

}

/// @nodoc


class _ConnectivityState implements ConnectivityState {
   _ConnectivityState({required this.isConnected, required final  List<ConnectivityResult> connectionTypes}): _connectionTypes = connectionTypes;
  

@override final  bool isConnected;
 final  List<ConnectivityResult> _connectionTypes;
@override List<ConnectivityResult> get connectionTypes {
  if (_connectionTypes is EqualUnmodifiableListView) return _connectionTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_connectionTypes);
}


/// Create a copy of ConnectivityState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConnectivityStateCopyWith<_ConnectivityState> get copyWith => __$ConnectivityStateCopyWithImpl<_ConnectivityState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConnectivityState&&(identical(other.isConnected, isConnected) || other.isConnected == isConnected)&&const DeepCollectionEquality().equals(other._connectionTypes, _connectionTypes));
}


@override
int get hashCode => Object.hash(runtimeType,isConnected,const DeepCollectionEquality().hash(_connectionTypes));

@override
String toString() {
  return 'ConnectivityState(isConnected: $isConnected, connectionTypes: $connectionTypes)';
}


}

/// @nodoc
abstract mixin class _$ConnectivityStateCopyWith<$Res> implements $ConnectivityStateCopyWith<$Res> {
  factory _$ConnectivityStateCopyWith(_ConnectivityState value, $Res Function(_ConnectivityState) _then) = __$ConnectivityStateCopyWithImpl;
@override @useResult
$Res call({
 bool isConnected, List<ConnectivityResult> connectionTypes
});




}
/// @nodoc
class __$ConnectivityStateCopyWithImpl<$Res>
    implements _$ConnectivityStateCopyWith<$Res> {
  __$ConnectivityStateCopyWithImpl(this._self, this._then);

  final _ConnectivityState _self;
  final $Res Function(_ConnectivityState) _then;

/// Create a copy of ConnectivityState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isConnected = null,Object? connectionTypes = null,}) {
  return _then(_ConnectivityState(
isConnected: null == isConnected ? _self.isConnected : isConnected // ignore: cast_nullable_to_non_nullable
as bool,connectionTypes: null == connectionTypes ? _self._connectionTypes : connectionTypes // ignore: cast_nullable_to_non_nullable
as List<ConnectivityResult>,
  ));
}


}

// dart format on
