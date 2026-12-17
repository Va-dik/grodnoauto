// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'navigation_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NavigationEvent {

 int get pageIndex;
/// Create a copy of NavigationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NavigationEventCopyWith<NavigationEvent> get copyWith => _$NavigationEventCopyWithImpl<NavigationEvent>(this as NavigationEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NavigationEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationEvent&&(identical(other.pageIndex, _this.pageIndex) || other.pageIndex == _this.pageIndex));
}


@override
int get hashCode {
  final _this = this as NavigationEvent;
  return Object.hash(runtimeType,_this.pageIndex);
}

@override
String toString() {
  final _this = this as NavigationEvent;
  return 'NavigationEvent(pageIndex: ${_this.pageIndex})';
}


}

/// @nodoc
abstract mixin class $NavigationEventCopyWith<$Res>  {
  factory $NavigationEventCopyWith(NavigationEvent value, $Res Function(NavigationEvent) _then) = _$NavigationEventCopyWithImpl;
@useResult
$Res call({
 int pageIndex
});




}
/// @nodoc
class _$NavigationEventCopyWithImpl<$Res>
    implements $NavigationEventCopyWith<$Res> {
  _$NavigationEventCopyWithImpl(this._self, this._then);

  final NavigationEvent _self;
  final $Res Function(NavigationEvent) _then;

/// Create a copy of NavigationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pageIndex = null,}) {
  return _then(NavigationEvent.changePage(
pageIndex: null == pageIndex ? _self.pageIndex : pageIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NavigationEvent].
extension NavigationEventPatterns on NavigationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _NavigationEventGetNavigationItems value)?  changePage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NavigationEventGetNavigationItems() when changePage != null:
return changePage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _NavigationEventGetNavigationItems value)  changePage,}){
final _that = this;
switch (_that) {
case _NavigationEventGetNavigationItems():
return changePage(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _NavigationEventGetNavigationItems value)?  changePage,}){
final _that = this;
switch (_that) {
case _NavigationEventGetNavigationItems() when changePage != null:
return changePage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int pageIndex)?  changePage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NavigationEventGetNavigationItems() when changePage != null:
return changePage(_that.pageIndex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int pageIndex)  changePage,}) {final _that = this;
switch (_that) {
case _NavigationEventGetNavigationItems():
return changePage(_that.pageIndex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int pageIndex)?  changePage,}) {final _that = this;
switch (_that) {
case _NavigationEventGetNavigationItems() when changePage != null:
return changePage(_that.pageIndex);case _:
  return null;

}
}

}

/// @nodoc


class _NavigationEventGetNavigationItems implements NavigationEvent {
  const _NavigationEventGetNavigationItems({required this.pageIndex});
  

@override final  int pageIndex;

/// Create a copy of NavigationEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NavigationEventGetNavigationItemsCopyWith<_NavigationEventGetNavigationItems> get copyWith => __$NavigationEventGetNavigationItemsCopyWithImpl<_NavigationEventGetNavigationItems>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavigationEventGetNavigationItems&&(identical(other.pageIndex, pageIndex) || other.pageIndex == pageIndex));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pageIndex);
}

@override
String toString() {
    return 'NavigationEvent.changePage(pageIndex: $pageIndex)';
}


}

/// @nodoc
abstract mixin class _$NavigationEventGetNavigationItemsCopyWith<$Res> implements $NavigationEventCopyWith<$Res> {
  factory _$NavigationEventGetNavigationItemsCopyWith(_NavigationEventGetNavigationItems value, $Res Function(_NavigationEventGetNavigationItems) _then) = __$NavigationEventGetNavigationItemsCopyWithImpl;
@override @useResult
$Res call({
 int pageIndex
});




}
/// @nodoc
class __$NavigationEventGetNavigationItemsCopyWithImpl<$Res>
    implements _$NavigationEventGetNavigationItemsCopyWith<$Res> {
  __$NavigationEventGetNavigationItemsCopyWithImpl(this._self, this._then);

  final _NavigationEventGetNavigationItems _self;
  final $Res Function(_NavigationEventGetNavigationItems) _then;

/// Create a copy of NavigationEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pageIndex = null,}) {
  return _then(_NavigationEventGetNavigationItems(
pageIndex: null == pageIndex ? _self.pageIndex : pageIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$NavigationState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NavigationState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NavigationState()';
}


}

/// @nodoc
class $NavigationStateCopyWith<$Res>  {
$NavigationStateCopyWith(NavigationState _, $Res Function(NavigationState) __);
}


/// Adds pattern-matching-related methods to [NavigationState].
extension NavigationStatePatterns on NavigationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _NavigationStateInitial value)?  initial,TResult Function( _NavigationStateReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NavigationStateInitial() when initial != null:
return initial(_that);case _NavigationStateReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _NavigationStateInitial value)  initial,required TResult Function( _NavigationStateReady value)  ready,}){
final _that = this;
switch (_that) {
case _NavigationStateInitial():
return initial(_that);case _NavigationStateReady():
return ready(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _NavigationStateInitial value)?  initial,TResult? Function( _NavigationStateReady value)?  ready,}){
final _that = this;
switch (_that) {
case _NavigationStateInitial() when initial != null:
return initial(_that);case _NavigationStateReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( NavigationModel navigation)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NavigationStateInitial() when initial != null:
return initial();case _NavigationStateReady() when ready != null:
return ready(_that.navigation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( NavigationModel navigation)  ready,}) {final _that = this;
switch (_that) {
case _NavigationStateInitial():
return initial();case _NavigationStateReady():
return ready(_that.navigation);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( NavigationModel navigation)?  ready,}) {final _that = this;
switch (_that) {
case _NavigationStateInitial() when initial != null:
return initial();case _NavigationStateReady() when ready != null:
return ready(_that.navigation);case _:
  return null;

}
}

}

/// @nodoc


class _NavigationStateInitial implements NavigationState {
  const _NavigationStateInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavigationStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NavigationState.initial()';
}


}




/// @nodoc


class _NavigationStateReady implements NavigationState {
  const _NavigationStateReady({required this.navigation});
  

 final  NavigationModel navigation;

/// Create a copy of NavigationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NavigationStateReadyCopyWith<_NavigationStateReady> get copyWith => __$NavigationStateReadyCopyWithImpl<_NavigationStateReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavigationStateReady&&(identical(other.navigation, navigation) || other.navigation == navigation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigation);
}

@override
String toString() {
    return 'NavigationState.ready(navigation: $navigation)';
}


}

/// @nodoc
abstract mixin class _$NavigationStateReadyCopyWith<$Res> implements $NavigationStateCopyWith<$Res> {
  factory _$NavigationStateReadyCopyWith(_NavigationStateReady value, $Res Function(_NavigationStateReady) _then) = __$NavigationStateReadyCopyWithImpl;
@useResult
$Res call({
 NavigationModel navigation
});


$NavigationModelCopyWith<$Res> get navigation;

}
/// @nodoc
class __$NavigationStateReadyCopyWithImpl<$Res>
    implements _$NavigationStateReadyCopyWith<$Res> {
  __$NavigationStateReadyCopyWithImpl(this._self, this._then);

  final _NavigationStateReady _self;
  final $Res Function(_NavigationStateReady) _then;

/// Create a copy of NavigationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? navigation = null,}) {
  return _then(_NavigationStateReady(
navigation: null == navigation ? _self.navigation : navigation // ignore: cast_nullable_to_non_nullable
as NavigationModel,
  ));
}

/// Create a copy of NavigationState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NavigationModelCopyWith<$Res> get navigation {
  
  return $NavigationModelCopyWith<$Res>(_self.navigation, (value) {
    return _then(_self.copyWith(navigation: value));
  });
}
}

// dart format on
