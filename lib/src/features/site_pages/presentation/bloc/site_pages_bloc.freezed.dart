// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'site_pages_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SitePagesEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SitePagesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SitePagesEvent()';
}


}

/// @nodoc
class $SitePagesEventCopyWith<$Res>  {
$SitePagesEventCopyWith(SitePagesEvent _, $Res Function(SitePagesEvent) __);
}


/// Adds pattern-matching-related methods to [SitePagesEvent].
extension SitePagesEventPatterns on SitePagesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadPages value)?  loadPages,TResult Function( _LoadPage value)?  loadPage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadPages() when loadPages != null:
return loadPages(_that);case _LoadPage() when loadPage != null:
return loadPage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadPages value)  loadPages,required TResult Function( _LoadPage value)  loadPage,}){
final _that = this;
switch (_that) {
case _LoadPages():
return loadPages(_that);case _LoadPage():
return loadPage(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadPages value)?  loadPages,TResult? Function( _LoadPage value)?  loadPage,}){
final _that = this;
switch (_that) {
case _LoadPages() when loadPages != null:
return loadPages(_that);case _LoadPage() when loadPage != null:
return loadPage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool showInServicesOnly)?  loadPages,TResult Function( String slug)?  loadPage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadPages() when loadPages != null:
return loadPages(_that.showInServicesOnly);case _LoadPage() when loadPage != null:
return loadPage(_that.slug);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool showInServicesOnly)  loadPages,required TResult Function( String slug)  loadPage,}) {final _that = this;
switch (_that) {
case _LoadPages():
return loadPages(_that.showInServicesOnly);case _LoadPage():
return loadPage(_that.slug);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool showInServicesOnly)?  loadPages,TResult? Function( String slug)?  loadPage,}) {final _that = this;
switch (_that) {
case _LoadPages() when loadPages != null:
return loadPages(_that.showInServicesOnly);case _LoadPage() when loadPage != null:
return loadPage(_that.slug);case _:
  return null;

}
}

}

/// @nodoc


class _LoadPages implements SitePagesEvent {
  const _LoadPages({this.showInServicesOnly = false});
  

@JsonKey() final  bool showInServicesOnly;

/// Create a copy of SitePagesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadPagesCopyWith<_LoadPages> get copyWith => __$LoadPagesCopyWithImpl<_LoadPages>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadPages&&(identical(other.showInServicesOnly, showInServicesOnly) || other.showInServicesOnly == showInServicesOnly));
}


@override
int get hashCode {
    return Object.hash(runtimeType,showInServicesOnly);
}

@override
String toString() {
    return 'SitePagesEvent.loadPages(showInServicesOnly: $showInServicesOnly)';
}


}

/// @nodoc
abstract mixin class _$LoadPagesCopyWith<$Res> implements $SitePagesEventCopyWith<$Res> {
  factory _$LoadPagesCopyWith(_LoadPages value, $Res Function(_LoadPages) _then) = __$LoadPagesCopyWithImpl;
@useResult
$Res call({
 bool showInServicesOnly
});




}
/// @nodoc
class __$LoadPagesCopyWithImpl<$Res>
    implements _$LoadPagesCopyWith<$Res> {
  __$LoadPagesCopyWithImpl(this._self, this._then);

  final _LoadPages _self;
  final $Res Function(_LoadPages) _then;

/// Create a copy of SitePagesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? showInServicesOnly = null,}) {
  return _then(_LoadPages(
showInServicesOnly: null == showInServicesOnly ? _self.showInServicesOnly : showInServicesOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _LoadPage implements SitePagesEvent {
  const _LoadPage(this.slug);
  

 final  String slug;

/// Create a copy of SitePagesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadPageCopyWith<_LoadPage> get copyWith => __$LoadPageCopyWithImpl<_LoadPage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadPage&&(identical(other.slug, slug) || other.slug == slug));
}


@override
int get hashCode {
    return Object.hash(runtimeType,slug);
}

@override
String toString() {
    return 'SitePagesEvent.loadPage(slug: $slug)';
}


}

/// @nodoc
abstract mixin class _$LoadPageCopyWith<$Res> implements $SitePagesEventCopyWith<$Res> {
  factory _$LoadPageCopyWith(_LoadPage value, $Res Function(_LoadPage) _then) = __$LoadPageCopyWithImpl;
@useResult
$Res call({
 String slug
});




}
/// @nodoc
class __$LoadPageCopyWithImpl<$Res>
    implements _$LoadPageCopyWith<$Res> {
  __$LoadPageCopyWithImpl(this._self, this._then);

  final _LoadPage _self;
  final $Res Function(_LoadPage) _then;

/// Create a copy of SitePagesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? slug = null,}) {
  return _then(_LoadPage(
null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SitePagesState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SitePagesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SitePagesState()';
}


}

/// @nodoc
class $SitePagesStateCopyWith<$Res>  {
$SitePagesStateCopyWith(SitePagesState _, $Res Function(SitePagesState) __);
}


/// Adds pattern-matching-related methods to [SitePagesState].
extension SitePagesStatePatterns on SitePagesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Error value)?  error,TResult Function( _ListLoaded value)?  listLoaded,TResult Function( _PageLoaded value)?  pageLoaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Error() when error != null:
return error(_that);case _ListLoaded() when listLoaded != null:
return listLoaded(_that);case _PageLoaded() when pageLoaded != null:
return pageLoaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Error value)  error,required TResult Function( _ListLoaded value)  listLoaded,required TResult Function( _PageLoaded value)  pageLoaded,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Error():
return error(_that);case _ListLoaded():
return listLoaded(_that);case _PageLoaded():
return pageLoaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Error value)?  error,TResult? Function( _ListLoaded value)?  listLoaded,TResult? Function( _PageLoaded value)?  pageLoaded,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Error() when error != null:
return error(_that);case _ListLoaded() when listLoaded != null:
return listLoaded(_that);case _PageLoaded() when pageLoaded != null:
return pageLoaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( String message)?  error,TResult Function( List<SitePageSummary> pages)?  listLoaded,TResult Function( SitePage page)?  pageLoaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Error() when error != null:
return error(_that.message);case _ListLoaded() when listLoaded != null:
return listLoaded(_that.pages);case _PageLoaded() when pageLoaded != null:
return pageLoaded(_that.page);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( String message)  error,required TResult Function( List<SitePageSummary> pages)  listLoaded,required TResult Function( SitePage page)  pageLoaded,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Error():
return error(_that.message);case _ListLoaded():
return listLoaded(_that.pages);case _PageLoaded():
return pageLoaded(_that.page);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( String message)?  error,TResult? Function( List<SitePageSummary> pages)?  listLoaded,TResult? Function( SitePage page)?  pageLoaded,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Error() when error != null:
return error(_that.message);case _ListLoaded() when listLoaded != null:
return listLoaded(_that.pages);case _PageLoaded() when pageLoaded != null:
return pageLoaded(_that.page);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements SitePagesState {
  const _Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SitePagesState.initial()';
}


}




/// @nodoc


class _Loading implements SitePagesState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SitePagesState.loading()';
}


}




/// @nodoc


class _Error implements SitePagesState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of SitePagesState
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
    return 'SitePagesState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $SitePagesStateCopyWith<$Res> {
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

/// Create a copy of SitePagesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ListLoaded implements SitePagesState {
  const _ListLoaded( List<SitePageSummary> pages): _pages = pages;
  

 final  List<SitePageSummary> _pages;
 List<SitePageSummary> get pages {
  if (_pages is EqualUnmodifiableListView) return _pages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pages);
}


/// Create a copy of SitePagesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListLoadedCopyWith<_ListLoaded> get copyWith => __$ListLoadedCopyWithImpl<_ListLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListLoaded&&const DeepCollectionEquality().equals(other.pages, _pages));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_pages));
}

@override
String toString() {
    return 'SitePagesState.listLoaded(pages: $pages)';
}


}

/// @nodoc
abstract mixin class _$ListLoadedCopyWith<$Res> implements $SitePagesStateCopyWith<$Res> {
  factory _$ListLoadedCopyWith(_ListLoaded value, $Res Function(_ListLoaded) _then) = __$ListLoadedCopyWithImpl;
@useResult
$Res call({
 List<SitePageSummary> pages
});




}
/// @nodoc
class __$ListLoadedCopyWithImpl<$Res>
    implements _$ListLoadedCopyWith<$Res> {
  __$ListLoadedCopyWithImpl(this._self, this._then);

  final _ListLoaded _self;
  final $Res Function(_ListLoaded) _then;

/// Create a copy of SitePagesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pages = null,}) {
  return _then(_ListLoaded(
null == pages ? _self._pages : pages // ignore: cast_nullable_to_non_nullable
as List<SitePageSummary>,
  ));
}


}

/// @nodoc


class _PageLoaded implements SitePagesState {
  const _PageLoaded(this.page);
  

 final  SitePage page;

/// Create a copy of SitePagesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageLoadedCopyWith<_PageLoaded> get copyWith => __$PageLoadedCopyWithImpl<_PageLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageLoaded&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode {
    return Object.hash(runtimeType,page);
}

@override
String toString() {
    return 'SitePagesState.pageLoaded(page: $page)';
}


}

/// @nodoc
abstract mixin class _$PageLoadedCopyWith<$Res> implements $SitePagesStateCopyWith<$Res> {
  factory _$PageLoadedCopyWith(_PageLoaded value, $Res Function(_PageLoaded) _then) = __$PageLoadedCopyWithImpl;
@useResult
$Res call({
 SitePage page
});


$SitePageCopyWith<$Res> get page;

}
/// @nodoc
class __$PageLoadedCopyWithImpl<$Res>
    implements _$PageLoadedCopyWith<$Res> {
  __$PageLoadedCopyWithImpl(this._self, this._then);

  final _PageLoaded _self;
  final $Res Function(_PageLoaded) _then;

/// Create a copy of SitePagesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(_PageLoaded(
null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as SitePage,
  ));
}

/// Create a copy of SitePagesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SitePageCopyWith<$Res> get page {
  
  return $SitePageCopyWith<$Res>(_self.page, (value) {
    return _then(_self.copyWith(page: value));
  });
}
}

// dart format on
