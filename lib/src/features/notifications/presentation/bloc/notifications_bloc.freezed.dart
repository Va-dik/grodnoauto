// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsEvent()';
}


}

/// @nodoc
class $NotificationsEventCopyWith<$Res>  {
$NotificationsEventCopyWith(NotificationsEvent _, $Res Function(NotificationsEvent) __);
}


/// Adds pattern-matching-related methods to [NotificationsEvent].
extension NotificationsEventPatterns on NotificationsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Load value)?  load,TResult Function( _Refresh value)?  refresh,TResult Function( _SilentRefresh value)?  silentRefresh,TResult Function( _LoadMore value)?  loadMore,TResult Function( _OpenNotification value)?  openNotification,TResult Function( _ClearSelection value)?  clearSelection,TResult Function( _MarkRead value)?  markRead,TResult Function( _MarkAllRead value)?  markAllRead,TResult Function( _DeleteNotification value)?  deleteNotification,TResult Function( _DeleteAll value)?  deleteAll,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Load() when load != null:
return load(_that);case _Refresh() when refresh != null:
return refresh(_that);case _SilentRefresh() when silentRefresh != null:
return silentRefresh(_that);case _LoadMore() when loadMore != null:
return loadMore(_that);case _OpenNotification() when openNotification != null:
return openNotification(_that);case _ClearSelection() when clearSelection != null:
return clearSelection(_that);case _MarkRead() when markRead != null:
return markRead(_that);case _MarkAllRead() when markAllRead != null:
return markAllRead(_that);case _DeleteNotification() when deleteNotification != null:
return deleteNotification(_that);case _DeleteAll() when deleteAll != null:
return deleteAll(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Load value)  load,required TResult Function( _Refresh value)  refresh,required TResult Function( _SilentRefresh value)  silentRefresh,required TResult Function( _LoadMore value)  loadMore,required TResult Function( _OpenNotification value)  openNotification,required TResult Function( _ClearSelection value)  clearSelection,required TResult Function( _MarkRead value)  markRead,required TResult Function( _MarkAllRead value)  markAllRead,required TResult Function( _DeleteNotification value)  deleteNotification,required TResult Function( _DeleteAll value)  deleteAll,}){
final _that = this;
switch (_that) {
case _Load():
return load(_that);case _Refresh():
return refresh(_that);case _SilentRefresh():
return silentRefresh(_that);case _LoadMore():
return loadMore(_that);case _OpenNotification():
return openNotification(_that);case _ClearSelection():
return clearSelection(_that);case _MarkRead():
return markRead(_that);case _MarkAllRead():
return markAllRead(_that);case _DeleteNotification():
return deleteNotification(_that);case _DeleteAll():
return deleteAll(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Load value)?  load,TResult? Function( _Refresh value)?  refresh,TResult? Function( _SilentRefresh value)?  silentRefresh,TResult? Function( _LoadMore value)?  loadMore,TResult? Function( _OpenNotification value)?  openNotification,TResult? Function( _ClearSelection value)?  clearSelection,TResult? Function( _MarkRead value)?  markRead,TResult? Function( _MarkAllRead value)?  markAllRead,TResult? Function( _DeleteNotification value)?  deleteNotification,TResult? Function( _DeleteAll value)?  deleteAll,}){
final _that = this;
switch (_that) {
case _Load() when load != null:
return load(_that);case _Refresh() when refresh != null:
return refresh(_that);case _SilentRefresh() when silentRefresh != null:
return silentRefresh(_that);case _LoadMore() when loadMore != null:
return loadMore(_that);case _OpenNotification() when openNotification != null:
return openNotification(_that);case _ClearSelection() when clearSelection != null:
return clearSelection(_that);case _MarkRead() when markRead != null:
return markRead(_that);case _MarkAllRead() when markAllRead != null:
return markAllRead(_that);case _DeleteNotification() when deleteNotification != null:
return deleteNotification(_that);case _DeleteAll() when deleteAll != null:
return deleteAll(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,TResult Function()?  refresh,TResult Function()?  silentRefresh,TResult Function()?  loadMore,TResult Function( int id)?  openNotification,TResult Function()?  clearSelection,TResult Function( int id)?  markRead,TResult Function()?  markAllRead,TResult Function( int id)?  deleteNotification,TResult Function()?  deleteAll,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Load() when load != null:
return load();case _Refresh() when refresh != null:
return refresh();case _SilentRefresh() when silentRefresh != null:
return silentRefresh();case _LoadMore() when loadMore != null:
return loadMore();case _OpenNotification() when openNotification != null:
return openNotification(_that.id);case _ClearSelection() when clearSelection != null:
return clearSelection();case _MarkRead() when markRead != null:
return markRead(_that.id);case _MarkAllRead() when markAllRead != null:
return markAllRead();case _DeleteNotification() when deleteNotification != null:
return deleteNotification(_that.id);case _DeleteAll() when deleteAll != null:
return deleteAll();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,required TResult Function()  refresh,required TResult Function()  silentRefresh,required TResult Function()  loadMore,required TResult Function( int id)  openNotification,required TResult Function()  clearSelection,required TResult Function( int id)  markRead,required TResult Function()  markAllRead,required TResult Function( int id)  deleteNotification,required TResult Function()  deleteAll,}) {final _that = this;
switch (_that) {
case _Load():
return load();case _Refresh():
return refresh();case _SilentRefresh():
return silentRefresh();case _LoadMore():
return loadMore();case _OpenNotification():
return openNotification(_that.id);case _ClearSelection():
return clearSelection();case _MarkRead():
return markRead(_that.id);case _MarkAllRead():
return markAllRead();case _DeleteNotification():
return deleteNotification(_that.id);case _DeleteAll():
return deleteAll();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,TResult? Function()?  refresh,TResult? Function()?  silentRefresh,TResult? Function()?  loadMore,TResult? Function( int id)?  openNotification,TResult? Function()?  clearSelection,TResult? Function( int id)?  markRead,TResult? Function()?  markAllRead,TResult? Function( int id)?  deleteNotification,TResult? Function()?  deleteAll,}) {final _that = this;
switch (_that) {
case _Load() when load != null:
return load();case _Refresh() when refresh != null:
return refresh();case _SilentRefresh() when silentRefresh != null:
return silentRefresh();case _LoadMore() when loadMore != null:
return loadMore();case _OpenNotification() when openNotification != null:
return openNotification(_that.id);case _ClearSelection() when clearSelection != null:
return clearSelection();case _MarkRead() when markRead != null:
return markRead(_that.id);case _MarkAllRead() when markAllRead != null:
return markAllRead();case _DeleteNotification() when deleteNotification != null:
return deleteNotification(_that.id);case _DeleteAll() when deleteAll != null:
return deleteAll();case _:
  return null;

}
}

}

/// @nodoc


class _Load implements NotificationsEvent {
  const _Load();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Load);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsEvent.load()';
}


}




/// @nodoc


class _Refresh implements NotificationsEvent {
  const _Refresh();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Refresh);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsEvent.refresh()';
}


}




/// @nodoc


class _SilentRefresh implements NotificationsEvent {
  const _SilentRefresh();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SilentRefresh);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsEvent.silentRefresh()';
}


}




/// @nodoc


class _LoadMore implements NotificationsEvent {
  const _LoadMore();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadMore);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsEvent.loadMore()';
}


}




/// @nodoc


class _OpenNotification implements NotificationsEvent {
  const _OpenNotification(this.id);
  

 final  int id;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenNotificationCopyWith<_OpenNotification> get copyWith => __$OpenNotificationCopyWithImpl<_OpenNotification>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenNotification&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'NotificationsEvent.openNotification(id: $id)';
}


}

/// @nodoc
abstract mixin class _$OpenNotificationCopyWith<$Res> implements $NotificationsEventCopyWith<$Res> {
  factory _$OpenNotificationCopyWith(_OpenNotification value, $Res Function(_OpenNotification) _then) = __$OpenNotificationCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class __$OpenNotificationCopyWithImpl<$Res>
    implements _$OpenNotificationCopyWith<$Res> {
  __$OpenNotificationCopyWithImpl(this._self, this._then);

  final _OpenNotification _self;
  final $Res Function(_OpenNotification) _then;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_OpenNotification(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _ClearSelection implements NotificationsEvent {
  const _ClearSelection();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearSelection);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsEvent.clearSelection()';
}


}




/// @nodoc


class _MarkRead implements NotificationsEvent {
  const _MarkRead(this.id);
  

 final  int id;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkReadCopyWith<_MarkRead> get copyWith => __$MarkReadCopyWithImpl<_MarkRead>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkRead&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'NotificationsEvent.markRead(id: $id)';
}


}

/// @nodoc
abstract mixin class _$MarkReadCopyWith<$Res> implements $NotificationsEventCopyWith<$Res> {
  factory _$MarkReadCopyWith(_MarkRead value, $Res Function(_MarkRead) _then) = __$MarkReadCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class __$MarkReadCopyWithImpl<$Res>
    implements _$MarkReadCopyWith<$Res> {
  __$MarkReadCopyWithImpl(this._self, this._then);

  final _MarkRead _self;
  final $Res Function(_MarkRead) _then;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_MarkRead(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _MarkAllRead implements NotificationsEvent {
  const _MarkAllRead();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkAllRead);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsEvent.markAllRead()';
}


}




/// @nodoc


class _DeleteNotification implements NotificationsEvent {
  const _DeleteNotification(this.id);
  

 final  int id;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteNotificationCopyWith<_DeleteNotification> get copyWith => __$DeleteNotificationCopyWithImpl<_DeleteNotification>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteNotification&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'NotificationsEvent.deleteNotification(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeleteNotificationCopyWith<$Res> implements $NotificationsEventCopyWith<$Res> {
  factory _$DeleteNotificationCopyWith(_DeleteNotification value, $Res Function(_DeleteNotification) _then) = __$DeleteNotificationCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class __$DeleteNotificationCopyWithImpl<$Res>
    implements _$DeleteNotificationCopyWith<$Res> {
  __$DeleteNotificationCopyWithImpl(this._self, this._then);

  final _DeleteNotification _self;
  final $Res Function(_DeleteNotification) _then;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeleteNotification(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _DeleteAll implements NotificationsEvent {
  const _DeleteAll();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteAll);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsEvent.deleteAll()';
}


}




/// @nodoc
mixin _$NotificationsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsState()';
}


}

/// @nodoc
class $NotificationsStateCopyWith<$Res>  {
$NotificationsStateCopyWith(NotificationsState _, $Res Function(NotificationsState) __);
}


/// Adds pattern-matching-related methods to [NotificationsState].
extension NotificationsStatePatterns on NotificationsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Error value)?  error,TResult Function( _Ready value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Error() when error != null:
return error(_that);case _Ready() when ready != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Error value)  error,required TResult Function( _Ready value)  ready,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Error():
return error(_that);case _Ready():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Error value)?  error,TResult? Function( _Ready value)?  ready,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Error() when error != null:
return error(_that);case _Ready() when ready != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( String message)?  error,TResult Function( NotificationPage page,  bool isLoadingMore,  bool isBusy,  String? message,  Notification? selectedNotification)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Error() when error != null:
return error(_that.message);case _Ready() when ready != null:
return ready(_that.page,_that.isLoadingMore,_that.isBusy,_that.message,_that.selectedNotification);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( String message)  error,required TResult Function( NotificationPage page,  bool isLoadingMore,  bool isBusy,  String? message,  Notification? selectedNotification)  ready,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Error():
return error(_that.message);case _Ready():
return ready(_that.page,_that.isLoadingMore,_that.isBusy,_that.message,_that.selectedNotification);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( String message)?  error,TResult? Function( NotificationPage page,  bool isLoadingMore,  bool isBusy,  String? message,  Notification? selectedNotification)?  ready,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Error() when error != null:
return error(_that.message);case _Ready() when ready != null:
return ready(_that.page,_that.isLoadingMore,_that.isBusy,_that.message,_that.selectedNotification);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements NotificationsState {
  const _Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsState.initial()';
}


}




/// @nodoc


class _Loading implements NotificationsState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsState.loading()';
}


}




/// @nodoc


class _Error implements NotificationsState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'NotificationsState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Ready implements NotificationsState {
  const _Ready({required this.page, this.isLoadingMore = false, this.isBusy = false, this.message, this.selectedNotification});
  

 final  NotificationPage page;
@JsonKey() final  bool isLoadingMore;
@JsonKey() final  bool isBusy;
 final  String? message;
 final  Notification? selectedNotification;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadyCopyWith<_Ready> get copyWith => __$ReadyCopyWithImpl<_Ready>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ready&&(identical(other.page, page) || other.page == page)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isBusy, isBusy) || other.isBusy == isBusy)&&(identical(other.message, message) || other.message == message)&&(identical(other.selectedNotification, selectedNotification) || other.selectedNotification == selectedNotification));
}


@override
int get hashCode {
    return Object.hash(runtimeType,page,isLoadingMore,isBusy,message,selectedNotification);
}

@override
String toString() {
    return 'NotificationsState.ready(page: $page, isLoadingMore: $isLoadingMore, isBusy: $isBusy, message: $message, selectedNotification: $selectedNotification)';
}


}

/// @nodoc
abstract mixin class _$ReadyCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory _$ReadyCopyWith(_Ready value, $Res Function(_Ready) _then) = __$ReadyCopyWithImpl;
@useResult
$Res call({
 NotificationPage page, bool isLoadingMore, bool isBusy, String? message, Notification? selectedNotification
});


$NotificationPageCopyWith<$Res> get page;$NotificationCopyWith<$Res>? get selectedNotification;

}
/// @nodoc
class __$ReadyCopyWithImpl<$Res>
    implements _$ReadyCopyWith<$Res> {
  __$ReadyCopyWithImpl(this._self, this._then);

  final _Ready _self;
  final $Res Function(_Ready) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,Object? isLoadingMore = null,Object? isBusy = null,Object? message = freezed,Object? selectedNotification = freezed,}) {
  return _then(_Ready(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as NotificationPage,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isBusy: null == isBusy ? _self.isBusy : isBusy // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,selectedNotification: freezed == selectedNotification ? _self.selectedNotification : selectedNotification // ignore: cast_nullable_to_non_nullable
as Notification?,
  ));
}

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationPageCopyWith<$Res> get page {
  
  return $NotificationPageCopyWith<$Res>(_self.page, (value) {
    return _then(_self.copyWith(page: value));
  });
}/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationCopyWith<$Res>? get selectedNotification {
    if (_self.selectedNotification == null) {
    return null;
  }

  return $NotificationCopyWith<$Res>(_self.selectedNotification!, (value) {
    return _then(_self.copyWith(selectedNotification: value));
  });
}
}

// dart format on
