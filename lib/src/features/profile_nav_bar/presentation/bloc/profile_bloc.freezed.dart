// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileEvent()';
}


}

/// @nodoc
class $ProfileEventCopyWith<$Res>  {
$ProfileEventCopyWith(ProfileEvent _, $Res Function(ProfileEvent) __);
}


/// Adds pattern-matching-related methods to [ProfileEvent].
extension ProfileEventPatterns on ProfileEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements ProfileEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileEvent.started()';
}


}




/// @nodoc
mixin _$ProfileState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState()';
}


}

/// @nodoc
class $ProfileStateCopyWith<$Res>  {
$ProfileStateCopyWith(ProfileState _, $Res Function(ProfileState) __);
}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _MainState value)?  main,TResult Function( _LoadingState value)?  loading,TResult Function( _ShowDialogState value)?  showDialog,TResult Function( _ProfileState value)?  profile,TResult Function( _NotificationsState value)?  notifications,TResult Function( _MyPointsState value)?  myPoints,TResult Function( _CarGarageState value)?  carGarage,TResult Function( _MyRequestsState value)?  myRequests,TResult Function( _EvaluateCarRepairState value)?  evaluateCarRepair,TResult Function( _SupportChatState value)?  supportChat,TResult Function( _SignOutState value)?  signOut,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MainState() when main != null:
return main(_that);case _LoadingState() when loading != null:
return loading(_that);case _ShowDialogState() when showDialog != null:
return showDialog(_that);case _ProfileState() when profile != null:
return profile(_that);case _NotificationsState() when notifications != null:
return notifications(_that);case _MyPointsState() when myPoints != null:
return myPoints(_that);case _CarGarageState() when carGarage != null:
return carGarage(_that);case _MyRequestsState() when myRequests != null:
return myRequests(_that);case _EvaluateCarRepairState() when evaluateCarRepair != null:
return evaluateCarRepair(_that);case _SupportChatState() when supportChat != null:
return supportChat(_that);case _SignOutState() when signOut != null:
return signOut(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _MainState value)  main,required TResult Function( _LoadingState value)  loading,required TResult Function( _ShowDialogState value)  showDialog,required TResult Function( _ProfileState value)  profile,required TResult Function( _NotificationsState value)  notifications,required TResult Function( _MyPointsState value)  myPoints,required TResult Function( _CarGarageState value)  carGarage,required TResult Function( _MyRequestsState value)  myRequests,required TResult Function( _EvaluateCarRepairState value)  evaluateCarRepair,required TResult Function( _SupportChatState value)  supportChat,required TResult Function( _SignOutState value)  signOut,}){
final _that = this;
switch (_that) {
case _MainState():
return main(_that);case _LoadingState():
return loading(_that);case _ShowDialogState():
return showDialog(_that);case _ProfileState():
return profile(_that);case _NotificationsState():
return notifications(_that);case _MyPointsState():
return myPoints(_that);case _CarGarageState():
return carGarage(_that);case _MyRequestsState():
return myRequests(_that);case _EvaluateCarRepairState():
return evaluateCarRepair(_that);case _SupportChatState():
return supportChat(_that);case _SignOutState():
return signOut(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _MainState value)?  main,TResult? Function( _LoadingState value)?  loading,TResult? Function( _ShowDialogState value)?  showDialog,TResult? Function( _ProfileState value)?  profile,TResult? Function( _NotificationsState value)?  notifications,TResult? Function( _MyPointsState value)?  myPoints,TResult? Function( _CarGarageState value)?  carGarage,TResult? Function( _MyRequestsState value)?  myRequests,TResult? Function( _EvaluateCarRepairState value)?  evaluateCarRepair,TResult? Function( _SupportChatState value)?  supportChat,TResult? Function( _SignOutState value)?  signOut,}){
final _that = this;
switch (_that) {
case _MainState() when main != null:
return main(_that);case _LoadingState() when loading != null:
return loading(_that);case _ShowDialogState() when showDialog != null:
return showDialog(_that);case _ProfileState() when profile != null:
return profile(_that);case _NotificationsState() when notifications != null:
return notifications(_that);case _MyPointsState() when myPoints != null:
return myPoints(_that);case _CarGarageState() when carGarage != null:
return carGarage(_that);case _MyRequestsState() when myRequests != null:
return myRequests(_that);case _EvaluateCarRepairState() when evaluateCarRepair != null:
return evaluateCarRepair(_that);case _SupportChatState() when supportChat != null:
return supportChat(_that);case _SignOutState() when signOut != null:
return signOut(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( UserEntity user)?  main,TResult Function()?  loading,TResult Function( MessageDialogModel messageDialogModel)?  showDialog,TResult Function()?  profile,TResult Function()?  notifications,TResult Function()?  myPoints,TResult Function()?  carGarage,TResult Function()?  myRequests,TResult Function()?  evaluateCarRepair,TResult Function()?  supportChat,TResult Function()?  signOut,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MainState() when main != null:
return main(_that.user);case _LoadingState() when loading != null:
return loading();case _ShowDialogState() when showDialog != null:
return showDialog(_that.messageDialogModel);case _ProfileState() when profile != null:
return profile();case _NotificationsState() when notifications != null:
return notifications();case _MyPointsState() when myPoints != null:
return myPoints();case _CarGarageState() when carGarage != null:
return carGarage();case _MyRequestsState() when myRequests != null:
return myRequests();case _EvaluateCarRepairState() when evaluateCarRepair != null:
return evaluateCarRepair();case _SupportChatState() when supportChat != null:
return supportChat();case _SignOutState() when signOut != null:
return signOut();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( UserEntity user)  main,required TResult Function()  loading,required TResult Function( MessageDialogModel messageDialogModel)  showDialog,required TResult Function()  profile,required TResult Function()  notifications,required TResult Function()  myPoints,required TResult Function()  carGarage,required TResult Function()  myRequests,required TResult Function()  evaluateCarRepair,required TResult Function()  supportChat,required TResult Function()  signOut,}) {final _that = this;
switch (_that) {
case _MainState():
return main(_that.user);case _LoadingState():
return loading();case _ShowDialogState():
return showDialog(_that.messageDialogModel);case _ProfileState():
return profile();case _NotificationsState():
return notifications();case _MyPointsState():
return myPoints();case _CarGarageState():
return carGarage();case _MyRequestsState():
return myRequests();case _EvaluateCarRepairState():
return evaluateCarRepair();case _SupportChatState():
return supportChat();case _SignOutState():
return signOut();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( UserEntity user)?  main,TResult? Function()?  loading,TResult? Function( MessageDialogModel messageDialogModel)?  showDialog,TResult? Function()?  profile,TResult? Function()?  notifications,TResult? Function()?  myPoints,TResult? Function()?  carGarage,TResult? Function()?  myRequests,TResult? Function()?  evaluateCarRepair,TResult? Function()?  supportChat,TResult? Function()?  signOut,}) {final _that = this;
switch (_that) {
case _MainState() when main != null:
return main(_that.user);case _LoadingState() when loading != null:
return loading();case _ShowDialogState() when showDialog != null:
return showDialog(_that.messageDialogModel);case _ProfileState() when profile != null:
return profile();case _NotificationsState() when notifications != null:
return notifications();case _MyPointsState() when myPoints != null:
return myPoints();case _CarGarageState() when carGarage != null:
return carGarage();case _MyRequestsState() when myRequests != null:
return myRequests();case _EvaluateCarRepairState() when evaluateCarRepair != null:
return evaluateCarRepair();case _SupportChatState() when supportChat != null:
return supportChat();case _SignOutState() when signOut != null:
return signOut();case _:
  return null;

}
}

}

/// @nodoc


class _MainState implements ProfileState {
  const _MainState({required this.user});
  

 final  UserEntity user;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MainStateCopyWith<_MainState> get copyWith => __$MainStateCopyWithImpl<_MainState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MainState&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user);
}

@override
String toString() {
    return 'ProfileState.main(user: $user)';
}


}

/// @nodoc
abstract mixin class _$MainStateCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$MainStateCopyWith(_MainState value, $Res Function(_MainState) _then) = __$MainStateCopyWithImpl;
@useResult
$Res call({
 UserEntity user
});


$UserEntityCopyWith<$Res> get user;

}
/// @nodoc
class __$MainStateCopyWithImpl<$Res>
    implements _$MainStateCopyWith<$Res> {
  __$MainStateCopyWithImpl(this._self, this._then);

  final _MainState _self;
  final $Res Function(_MainState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(_MainState(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,
  ));
}

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res> get user {
  
  return $UserEntityCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

/// @nodoc


class _LoadingState implements ProfileState {
  const _LoadingState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState.loading()';
}


}




/// @nodoc


class _ShowDialogState implements ProfileState {
  const _ShowDialogState({required this.messageDialogModel});
  

 final  MessageDialogModel messageDialogModel;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShowDialogStateCopyWith<_ShowDialogState> get copyWith => __$ShowDialogStateCopyWithImpl<_ShowDialogState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShowDialogState&&(identical(other.messageDialogModel, messageDialogModel) || other.messageDialogModel == messageDialogModel));
}


@override
int get hashCode {
    return Object.hash(runtimeType,messageDialogModel);
}

@override
String toString() {
    return 'ProfileState.showDialog(messageDialogModel: $messageDialogModel)';
}


}

/// @nodoc
abstract mixin class _$ShowDialogStateCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ShowDialogStateCopyWith(_ShowDialogState value, $Res Function(_ShowDialogState) _then) = __$ShowDialogStateCopyWithImpl;
@useResult
$Res call({
 MessageDialogModel messageDialogModel
});


$MessageDialogModelCopyWith<$Res> get messageDialogModel;

}
/// @nodoc
class __$ShowDialogStateCopyWithImpl<$Res>
    implements _$ShowDialogStateCopyWith<$Res> {
  __$ShowDialogStateCopyWithImpl(this._self, this._then);

  final _ShowDialogState _self;
  final $Res Function(_ShowDialogState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messageDialogModel = null,}) {
  return _then(_ShowDialogState(
messageDialogModel: null == messageDialogModel ? _self.messageDialogModel : messageDialogModel // ignore: cast_nullable_to_non_nullable
as MessageDialogModel,
  ));
}

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageDialogModelCopyWith<$Res> get messageDialogModel {
  
  return $MessageDialogModelCopyWith<$Res>(_self.messageDialogModel, (value) {
    return _then(_self.copyWith(messageDialogModel: value));
  });
}
}

/// @nodoc


class _ProfileState implements ProfileState {
  const _ProfileState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState.profile()';
}


}




/// @nodoc


class _NotificationsState implements ProfileState {
  const _NotificationsState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState.notifications()';
}


}




/// @nodoc


class _MyPointsState implements ProfileState {
  const _MyPointsState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyPointsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState.myPoints()';
}


}




/// @nodoc


class _CarGarageState implements ProfileState {
  const _CarGarageState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarGarageState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState.carGarage()';
}


}




/// @nodoc


class _MyRequestsState implements ProfileState {
  const _MyRequestsState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyRequestsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState.myRequests()';
}


}




/// @nodoc


class _EvaluateCarRepairState implements ProfileState {
  const _EvaluateCarRepairState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvaluateCarRepairState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState.evaluateCarRepair()';
}


}




/// @nodoc


class _SupportChatState implements ProfileState {
  const _SupportChatState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportChatState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState.supportChat()';
}


}




/// @nodoc


class _SignOutState implements ProfileState {
  const _SignOutState();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignOutState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState.signOut()';
}


}




// dart format on
