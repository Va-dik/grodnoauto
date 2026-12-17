// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogEvent()';
}


}

/// @nodoc
class $CatalogEventCopyWith<$Res>  {
$CatalogEventCopyWith(CatalogEvent _, $Res Function(CatalogEvent) __);
}


/// Adds pattern-matching-related methods to [CatalogEvent].
extension CatalogEventPatterns on CatalogEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CatalogEventLoadCatalog value)?  loadCatalog,TResult Function( _CatalogEventLoadMore value)?  loadMore,TResult Function( _CatalogEventRefresh value)?  refresh,TResult Function( _CatalogEventSearch value)?  search,TResult Function( _CatalogEventApplyFilters value)?  applyFilters,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogEventLoadCatalog() when loadCatalog != null:
return loadCatalog(_that);case _CatalogEventLoadMore() when loadMore != null:
return loadMore(_that);case _CatalogEventRefresh() when refresh != null:
return refresh(_that);case _CatalogEventSearch() when search != null:
return search(_that);case _CatalogEventApplyFilters() when applyFilters != null:
return applyFilters(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CatalogEventLoadCatalog value)  loadCatalog,required TResult Function( _CatalogEventLoadMore value)  loadMore,required TResult Function( _CatalogEventRefresh value)  refresh,required TResult Function( _CatalogEventSearch value)  search,required TResult Function( _CatalogEventApplyFilters value)  applyFilters,}){
final _that = this;
switch (_that) {
case _CatalogEventLoadCatalog():
return loadCatalog(_that);case _CatalogEventLoadMore():
return loadMore(_that);case _CatalogEventRefresh():
return refresh(_that);case _CatalogEventSearch():
return search(_that);case _CatalogEventApplyFilters():
return applyFilters(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CatalogEventLoadCatalog value)?  loadCatalog,TResult? Function( _CatalogEventLoadMore value)?  loadMore,TResult? Function( _CatalogEventRefresh value)?  refresh,TResult? Function( _CatalogEventSearch value)?  search,TResult? Function( _CatalogEventApplyFilters value)?  applyFilters,}){
final _that = this;
switch (_that) {
case _CatalogEventLoadCatalog() when loadCatalog != null:
return loadCatalog(_that);case _CatalogEventLoadMore() when loadMore != null:
return loadMore(_that);case _CatalogEventRefresh() when refresh != null:
return refresh(_that);case _CatalogEventSearch() when search != null:
return search(_that);case _CatalogEventApplyFilters() when applyFilters != null:
return applyFilters(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadCatalog,TResult Function()?  loadMore,TResult Function()?  refresh,TResult Function( String query)?  search,TResult Function( CatalogFilterSelection filters)?  applyFilters,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogEventLoadCatalog() when loadCatalog != null:
return loadCatalog();case _CatalogEventLoadMore() when loadMore != null:
return loadMore();case _CatalogEventRefresh() when refresh != null:
return refresh();case _CatalogEventSearch() when search != null:
return search(_that.query);case _CatalogEventApplyFilters() when applyFilters != null:
return applyFilters(_that.filters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadCatalog,required TResult Function()  loadMore,required TResult Function()  refresh,required TResult Function( String query)  search,required TResult Function( CatalogFilterSelection filters)  applyFilters,}) {final _that = this;
switch (_that) {
case _CatalogEventLoadCatalog():
return loadCatalog();case _CatalogEventLoadMore():
return loadMore();case _CatalogEventRefresh():
return refresh();case _CatalogEventSearch():
return search(_that.query);case _CatalogEventApplyFilters():
return applyFilters(_that.filters);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadCatalog,TResult? Function()?  loadMore,TResult? Function()?  refresh,TResult? Function( String query)?  search,TResult? Function( CatalogFilterSelection filters)?  applyFilters,}) {final _that = this;
switch (_that) {
case _CatalogEventLoadCatalog() when loadCatalog != null:
return loadCatalog();case _CatalogEventLoadMore() when loadMore != null:
return loadMore();case _CatalogEventRefresh() when refresh != null:
return refresh();case _CatalogEventSearch() when search != null:
return search(_that.query);case _CatalogEventApplyFilters() when applyFilters != null:
return applyFilters(_that.filters);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogEventLoadCatalog implements CatalogEvent {
  const _CatalogEventLoadCatalog();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogEventLoadCatalog);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogEvent.loadCatalog()';
}


}




/// @nodoc


class _CatalogEventLoadMore implements CatalogEvent {
  const _CatalogEventLoadMore();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogEventLoadMore);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogEvent.loadMore()';
}


}




/// @nodoc


class _CatalogEventRefresh implements CatalogEvent {
  const _CatalogEventRefresh();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogEventRefresh);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogEvent.refresh()';
}


}




/// @nodoc


class _CatalogEventSearch implements CatalogEvent {
  const _CatalogEventSearch(this.query);
  

 final  String query;

/// Create a copy of CatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogEventSearchCopyWith<_CatalogEventSearch> get copyWith => __$CatalogEventSearchCopyWithImpl<_CatalogEventSearch>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogEventSearch&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'CatalogEvent.search(query: $query)';
}


}

/// @nodoc
abstract mixin class _$CatalogEventSearchCopyWith<$Res> implements $CatalogEventCopyWith<$Res> {
  factory _$CatalogEventSearchCopyWith(_CatalogEventSearch value, $Res Function(_CatalogEventSearch) _then) = __$CatalogEventSearchCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$CatalogEventSearchCopyWithImpl<$Res>
    implements _$CatalogEventSearchCopyWith<$Res> {
  __$CatalogEventSearchCopyWithImpl(this._self, this._then);

  final _CatalogEventSearch _self;
  final $Res Function(_CatalogEventSearch) _then;

/// Create a copy of CatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_CatalogEventSearch(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CatalogEventApplyFilters implements CatalogEvent {
  const _CatalogEventApplyFilters(this.filters);
  

 final  CatalogFilterSelection filters;

/// Create a copy of CatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogEventApplyFiltersCopyWith<_CatalogEventApplyFilters> get copyWith => __$CatalogEventApplyFiltersCopyWithImpl<_CatalogEventApplyFilters>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogEventApplyFilters&&(identical(other.filters, filters) || other.filters == filters));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filters);
}

@override
String toString() {
    return 'CatalogEvent.applyFilters(filters: $filters)';
}


}

/// @nodoc
abstract mixin class _$CatalogEventApplyFiltersCopyWith<$Res> implements $CatalogEventCopyWith<$Res> {
  factory _$CatalogEventApplyFiltersCopyWith(_CatalogEventApplyFilters value, $Res Function(_CatalogEventApplyFilters) _then) = __$CatalogEventApplyFiltersCopyWithImpl;
@useResult
$Res call({
 CatalogFilterSelection filters
});


$CatalogFilterSelectionCopyWith<$Res> get filters;

}
/// @nodoc
class __$CatalogEventApplyFiltersCopyWithImpl<$Res>
    implements _$CatalogEventApplyFiltersCopyWith<$Res> {
  __$CatalogEventApplyFiltersCopyWithImpl(this._self, this._then);

  final _CatalogEventApplyFilters _self;
  final $Res Function(_CatalogEventApplyFilters) _then;

/// Create a copy of CatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filters = null,}) {
  return _then(_CatalogEventApplyFilters(
null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as CatalogFilterSelection,
  ));
}

/// Create a copy of CatalogEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogFilterSelectionCopyWith<$Res> get filters {
  
  return $CatalogFilterSelectionCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}

/// @nodoc
mixin _$CatalogState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogState()';
}


}

/// @nodoc
class $CatalogStateCopyWith<$Res>  {
$CatalogStateCopyWith(CatalogState _, $Res Function(CatalogState) __);
}


/// Adds pattern-matching-related methods to [CatalogState].
extension CatalogStatePatterns on CatalogState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CatalogStateInitial value)?  initial,TResult Function( _CatalogStateLoading value)?  loading,TResult Function( _CatalogStateReady value)?  ready,TResult Function( _CatalogStateError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogStateInitial() when initial != null:
return initial(_that);case _CatalogStateLoading() when loading != null:
return loading(_that);case _CatalogStateReady() when ready != null:
return ready(_that);case _CatalogStateError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CatalogStateInitial value)  initial,required TResult Function( _CatalogStateLoading value)  loading,required TResult Function( _CatalogStateReady value)  ready,required TResult Function( _CatalogStateError value)  error,}){
final _that = this;
switch (_that) {
case _CatalogStateInitial():
return initial(_that);case _CatalogStateLoading():
return loading(_that);case _CatalogStateReady():
return ready(_that);case _CatalogStateError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CatalogStateInitial value)?  initial,TResult? Function( _CatalogStateLoading value)?  loading,TResult? Function( _CatalogStateReady value)?  ready,TResult? Function( _CatalogStateError value)?  error,}){
final _that = this;
switch (_that) {
case _CatalogStateInitial() when initial != null:
return initial(_that);case _CatalogStateLoading() when loading != null:
return loading(_that);case _CatalogStateReady() when ready != null:
return ready(_that);case _CatalogStateError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( CatalogPageResult page,  bool isLoadingMore,  String? errorMessage)?  ready,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogStateInitial() when initial != null:
return initial();case _CatalogStateLoading() when loading != null:
return loading();case _CatalogStateReady() when ready != null:
return ready(_that.page,_that.isLoadingMore,_that.errorMessage);case _CatalogStateError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( CatalogPageResult page,  bool isLoadingMore,  String? errorMessage)  ready,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _CatalogStateInitial():
return initial();case _CatalogStateLoading():
return loading();case _CatalogStateReady():
return ready(_that.page,_that.isLoadingMore,_that.errorMessage);case _CatalogStateError():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( CatalogPageResult page,  bool isLoadingMore,  String? errorMessage)?  ready,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _CatalogStateInitial() when initial != null:
return initial();case _CatalogStateLoading() when loading != null:
return loading();case _CatalogStateReady() when ready != null:
return ready(_that.page,_that.isLoadingMore,_that.errorMessage);case _CatalogStateError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogStateInitial implements CatalogState {
  const _CatalogStateInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogState.initial()';
}


}




/// @nodoc


class _CatalogStateLoading implements CatalogState {
  const _CatalogStateLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogState.loading()';
}


}




/// @nodoc


class _CatalogStateReady implements CatalogState {
  const _CatalogStateReady(this.page, {this.isLoadingMore = false, this.errorMessage});
  

 final  CatalogPageResult page;
@JsonKey() final  bool isLoadingMore;
 final  String? errorMessage;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogStateReadyCopyWith<_CatalogStateReady> get copyWith => __$CatalogStateReadyCopyWithImpl<_CatalogStateReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogStateReady&&(identical(other.page, page) || other.page == page)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,page,isLoadingMore,errorMessage);
}

@override
String toString() {
    return 'CatalogState.ready(page: $page, isLoadingMore: $isLoadingMore, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CatalogStateReadyCopyWith<$Res> implements $CatalogStateCopyWith<$Res> {
  factory _$CatalogStateReadyCopyWith(_CatalogStateReady value, $Res Function(_CatalogStateReady) _then) = __$CatalogStateReadyCopyWithImpl;
@useResult
$Res call({
 CatalogPageResult page, bool isLoadingMore, String? errorMessage
});


$CatalogPageResultCopyWith<$Res> get page;

}
/// @nodoc
class __$CatalogStateReadyCopyWithImpl<$Res>
    implements _$CatalogStateReadyCopyWith<$Res> {
  __$CatalogStateReadyCopyWithImpl(this._self, this._then);

  final _CatalogStateReady _self;
  final $Res Function(_CatalogStateReady) _then;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,Object? isLoadingMore = null,Object? errorMessage = freezed,}) {
  return _then(_CatalogStateReady(
null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as CatalogPageResult,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogPageResultCopyWith<$Res> get page {
  
  return $CatalogPageResultCopyWith<$Res>(_self.page, (value) {
    return _then(_self.copyWith(page: value));
  });
}
}

/// @nodoc


class _CatalogStateError implements CatalogState {
  const _CatalogStateError(this.message);
  

 final  String message;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogStateErrorCopyWith<_CatalogStateError> get copyWith => __$CatalogStateErrorCopyWithImpl<_CatalogStateError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogStateError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'CatalogState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$CatalogStateErrorCopyWith<$Res> implements $CatalogStateCopyWith<$Res> {
  factory _$CatalogStateErrorCopyWith(_CatalogStateError value, $Res Function(_CatalogStateError) _then) = __$CatalogStateErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$CatalogStateErrorCopyWithImpl<$Res>
    implements _$CatalogStateErrorCopyWith<$Res> {
  __$CatalogStateErrorCopyWithImpl(this._self, this._then);

  final _CatalogStateError _self;
  final $Res Function(_CatalogStateError) _then;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_CatalogStateError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
