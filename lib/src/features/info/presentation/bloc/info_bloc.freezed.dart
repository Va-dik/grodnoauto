// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'info_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InfoEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InfoEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'InfoEvent()';
}


}

/// @nodoc
class $InfoEventCopyWith<$Res>  {
$InfoEventCopyWith(InfoEvent _, $Res Function(InfoEvent) __);
}


/// Adds pattern-matching-related methods to [InfoEvent].
extension InfoEventPatterns on InfoEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadInfo value)?  loadInfo,TResult Function( _LoadInfoItem value)?  loadInfoItem,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadInfo() when loadInfo != null:
return loadInfo(_that);case _LoadInfoItem() when loadInfoItem != null:
return loadInfoItem(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadInfo value)  loadInfo,required TResult Function( _LoadInfoItem value)  loadInfoItem,}){
final _that = this;
switch (_that) {
case _LoadInfo():
return loadInfo(_that);case _LoadInfoItem():
return loadInfoItem(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadInfo value)?  loadInfo,TResult? Function( _LoadInfoItem value)?  loadInfoItem,}){
final _that = this;
switch (_that) {
case _LoadInfo() when loadInfo != null:
return loadInfo(_that);case _LoadInfoItem() when loadInfoItem != null:
return loadInfoItem(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadInfo,TResult Function( String slug)?  loadInfoItem,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadInfo() when loadInfo != null:
return loadInfo();case _LoadInfoItem() when loadInfoItem != null:
return loadInfoItem(_that.slug);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadInfo,required TResult Function( String slug)  loadInfoItem,}) {final _that = this;
switch (_that) {
case _LoadInfo():
return loadInfo();case _LoadInfoItem():
return loadInfoItem(_that.slug);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadInfo,TResult? Function( String slug)?  loadInfoItem,}) {final _that = this;
switch (_that) {
case _LoadInfo() when loadInfo != null:
return loadInfo();case _LoadInfoItem() when loadInfoItem != null:
return loadInfoItem(_that.slug);case _:
  return null;

}
}

}

/// @nodoc


class _LoadInfo implements InfoEvent {
  const _LoadInfo();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadInfo);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'InfoEvent.loadInfo()';
}


}




/// @nodoc


class _LoadInfoItem implements InfoEvent {
  const _LoadInfoItem(this.slug);
  

 final  String slug;

/// Create a copy of InfoEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadInfoItemCopyWith<_LoadInfoItem> get copyWith => __$LoadInfoItemCopyWithImpl<_LoadInfoItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadInfoItem&&(identical(other.slug, slug) || other.slug == slug));
}


@override
int get hashCode {
    return Object.hash(runtimeType,slug);
}

@override
String toString() {
    return 'InfoEvent.loadInfoItem(slug: $slug)';
}


}

/// @nodoc
abstract mixin class _$LoadInfoItemCopyWith<$Res> implements $InfoEventCopyWith<$Res> {
  factory _$LoadInfoItemCopyWith(_LoadInfoItem value, $Res Function(_LoadInfoItem) _then) = __$LoadInfoItemCopyWithImpl;
@useResult
$Res call({
 String slug
});




}
/// @nodoc
class __$LoadInfoItemCopyWithImpl<$Res>
    implements _$LoadInfoItemCopyWith<$Res> {
  __$LoadInfoItemCopyWithImpl(this._self, this._then);

  final _LoadInfoItem _self;
  final $Res Function(_LoadInfoItem) _then;

/// Create a copy of InfoEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? slug = null,}) {
  return _then(_LoadInfoItem(
null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$InfoState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InfoState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'InfoState()';
}


}

/// @nodoc
class $InfoStateCopyWith<$Res>  {
$InfoStateCopyWith(InfoState _, $Res Function(InfoState) __);
}


/// Adds pattern-matching-related methods to [InfoState].
extension InfoStatePatterns on InfoState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Error value)?  error,TResult Function( _ListLoaded value)?  listLoaded,TResult Function( _ItemLoaded value)?  itemLoaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Error() when error != null:
return error(_that);case _ListLoaded() when listLoaded != null:
return listLoaded(_that);case _ItemLoaded() when itemLoaded != null:
return itemLoaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Error value)  error,required TResult Function( _ListLoaded value)  listLoaded,required TResult Function( _ItemLoaded value)  itemLoaded,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Error():
return error(_that);case _ListLoaded():
return listLoaded(_that);case _ItemLoaded():
return itemLoaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Error value)?  error,TResult? Function( _ListLoaded value)?  listLoaded,TResult? Function( _ItemLoaded value)?  itemLoaded,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Error() when error != null:
return error(_that);case _ListLoaded() when listLoaded != null:
return listLoaded(_that);case _ItemLoaded() when itemLoaded != null:
return itemLoaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( String message)?  error,TResult Function( List<InfoItem> items)?  listLoaded,TResult Function( InfoItem item)?  itemLoaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Error() when error != null:
return error(_that.message);case _ListLoaded() when listLoaded != null:
return listLoaded(_that.items);case _ItemLoaded() when itemLoaded != null:
return itemLoaded(_that.item);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( String message)  error,required TResult Function( List<InfoItem> items)  listLoaded,required TResult Function( InfoItem item)  itemLoaded,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Error():
return error(_that.message);case _ListLoaded():
return listLoaded(_that.items);case _ItemLoaded():
return itemLoaded(_that.item);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( String message)?  error,TResult? Function( List<InfoItem> items)?  listLoaded,TResult? Function( InfoItem item)?  itemLoaded,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Error() when error != null:
return error(_that.message);case _ListLoaded() when listLoaded != null:
return listLoaded(_that.items);case _ItemLoaded() when itemLoaded != null:
return itemLoaded(_that.item);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements InfoState {
  const _Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'InfoState.initial()';
}


}




/// @nodoc


class _Loading implements InfoState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'InfoState.loading()';
}


}




/// @nodoc


class _Error implements InfoState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of InfoState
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
    return 'InfoState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $InfoStateCopyWith<$Res> {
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

/// Create a copy of InfoState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ListLoaded implements InfoState {
  const _ListLoaded( List<InfoItem> items): _items = items;
  

 final  List<InfoItem> _items;
 List<InfoItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of InfoState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListLoadedCopyWith<_ListLoaded> get copyWith => __$ListLoadedCopyWithImpl<_ListLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListLoaded&&const DeepCollectionEquality().equals(other.items, _items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'InfoState.listLoaded(items: $items)';
}


}

/// @nodoc
abstract mixin class _$ListLoadedCopyWith<$Res> implements $InfoStateCopyWith<$Res> {
  factory _$ListLoadedCopyWith(_ListLoaded value, $Res Function(_ListLoaded) _then) = __$ListLoadedCopyWithImpl;
@useResult
$Res call({
 List<InfoItem> items
});




}
/// @nodoc
class __$ListLoadedCopyWithImpl<$Res>
    implements _$ListLoadedCopyWith<$Res> {
  __$ListLoadedCopyWithImpl(this._self, this._then);

  final _ListLoaded _self;
  final $Res Function(_ListLoaded) _then;

/// Create a copy of InfoState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_ListLoaded(
null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<InfoItem>,
  ));
}


}

/// @nodoc


class _ItemLoaded implements InfoState {
  const _ItemLoaded(this.item);
  

 final  InfoItem item;

/// Create a copy of InfoState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemLoadedCopyWith<_ItemLoaded> get copyWith => __$ItemLoadedCopyWithImpl<_ItemLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemLoaded&&(identical(other.item, item) || other.item == item));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item);
}

@override
String toString() {
    return 'InfoState.itemLoaded(item: $item)';
}


}

/// @nodoc
abstract mixin class _$ItemLoadedCopyWith<$Res> implements $InfoStateCopyWith<$Res> {
  factory _$ItemLoadedCopyWith(_ItemLoaded value, $Res Function(_ItemLoaded) _then) = __$ItemLoadedCopyWithImpl;
@useResult
$Res call({
 InfoItem item
});


$InfoItemCopyWith<$Res> get item;

}
/// @nodoc
class __$ItemLoadedCopyWithImpl<$Res>
    implements _$ItemLoadedCopyWith<$Res> {
  __$ItemLoadedCopyWithImpl(this._self, this._then);

  final _ItemLoaded _self;
  final $Res Function(_ItemLoaded) _then;

/// Create a copy of InfoState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? item = null,}) {
  return _then(_ItemLoaded(
null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as InfoItem,
  ));
}

/// Create a copy of InfoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InfoItemCopyWith<$Res> get item {
  
  return $InfoItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

// dart format on
