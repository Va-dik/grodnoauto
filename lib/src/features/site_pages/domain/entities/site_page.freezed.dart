// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'site_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SitePageSummary {

 int get id; String get title; String get slug; bool get showInServices; String? get description; String? get image;
/// Create a copy of SitePageSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SitePageSummaryCopyWith<SitePageSummary> get copyWith => _$SitePageSummaryCopyWithImpl<SitePageSummary>(this as SitePageSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SitePageSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SitePageSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.showInServices, _this.showInServices) || other.showInServices == _this.showInServices)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.image, _this.image) || other.image == _this.image));
}


@override
int get hashCode {
  final _this = this as SitePageSummary;
  return Object.hash(runtimeType,_this.id,_this.title,_this.slug,_this.showInServices,_this.description,_this.image);
}

@override
String toString() {
  final _this = this as SitePageSummary;
  return 'SitePageSummary(id: ${_this.id}, title: ${_this.title}, slug: ${_this.slug}, showInServices: ${_this.showInServices}, description: ${_this.description}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $SitePageSummaryCopyWith<$Res>  {
  factory $SitePageSummaryCopyWith(SitePageSummary value, $Res Function(SitePageSummary) _then) = _$SitePageSummaryCopyWithImpl;
@useResult
$Res call({
 int id, String title, String slug, bool showInServices, String? description, String? image
});




}
/// @nodoc
class _$SitePageSummaryCopyWithImpl<$Res>
    implements $SitePageSummaryCopyWith<$Res> {
  _$SitePageSummaryCopyWithImpl(this._self, this._then);

  final SitePageSummary _self;
  final $Res Function(SitePageSummary) _then;

/// Create a copy of SitePageSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? slug = null,Object? showInServices = null,Object? description = freezed,Object? image = freezed,}) {
  return _then(SitePageSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,showInServices: null == showInServices ? _self.showInServices : showInServices // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SitePageSummary].
extension SitePageSummaryPatterns on SitePageSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SitePageSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SitePageSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SitePageSummary value)  $default,){
final _that = this;
switch (_that) {
case _SitePageSummary():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SitePageSummary value)?  $default,){
final _that = this;
switch (_that) {
case _SitePageSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String slug,  bool showInServices,  String? description,  String? image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SitePageSummary() when $default != null:
return $default(_that.id,_that.title,_that.slug,_that.showInServices,_that.description,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String slug,  bool showInServices,  String? description,  String? image)  $default,) {final _that = this;
switch (_that) {
case _SitePageSummary():
return $default(_that.id,_that.title,_that.slug,_that.showInServices,_that.description,_that.image);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String slug,  bool showInServices,  String? description,  String? image)?  $default,) {final _that = this;
switch (_that) {
case _SitePageSummary() when $default != null:
return $default(_that.id,_that.title,_that.slug,_that.showInServices,_that.description,_that.image);case _:
  return null;

}
}

}

/// @nodoc


class _SitePageSummary implements SitePageSummary {
  const _SitePageSummary({required this.id, required this.title, required this.slug, this.showInServices = false, this.description, this.image});
  

@override final  int id;
@override final  String title;
@override final  String slug;
@override@JsonKey() final  bool showInServices;
@override final  String? description;
@override final  String? image;

/// Create a copy of SitePageSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SitePageSummaryCopyWith<_SitePageSummary> get copyWith => __$SitePageSummaryCopyWithImpl<_SitePageSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SitePageSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.showInServices, showInServices) || other.showInServices == showInServices)&&(identical(other.description, description) || other.description == description)&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,slug,showInServices,description,image);
}

@override
String toString() {
    return 'SitePageSummary(id: $id, title: $title, slug: $slug, showInServices: $showInServices, description: $description, image: $image)';
}


}

/// @nodoc
abstract mixin class _$SitePageSummaryCopyWith<$Res> implements $SitePageSummaryCopyWith<$Res> {
  factory _$SitePageSummaryCopyWith(_SitePageSummary value, $Res Function(_SitePageSummary) _then) = __$SitePageSummaryCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String slug, bool showInServices, String? description, String? image
});




}
/// @nodoc
class __$SitePageSummaryCopyWithImpl<$Res>
    implements _$SitePageSummaryCopyWith<$Res> {
  __$SitePageSummaryCopyWithImpl(this._self, this._then);

  final _SitePageSummary _self;
  final $Res Function(_SitePageSummary) _then;

/// Create a copy of SitePageSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? slug = null,Object? showInServices = null,Object? description = freezed,Object? image = freezed,}) {
  return _then(_SitePageSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,showInServices: null == showInServices ? _self.showInServices : showInServices // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$SitePage {

 int get id; String get title; String get slug; List<SitePageBlock> get blocks; String? get description; String? get image;
/// Create a copy of SitePage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SitePageCopyWith<SitePage> get copyWith => _$SitePageCopyWithImpl<SitePage>(this as SitePage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SitePage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SitePage&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&const DeepCollectionEquality().equals(other.blocks, _this.blocks)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.image, _this.image) || other.image == _this.image));
}


@override
int get hashCode {
  final _this = this as SitePage;
  return Object.hash(runtimeType,_this.id,_this.title,_this.slug,const DeepCollectionEquality().hash(_this.blocks),_this.description,_this.image);
}

@override
String toString() {
  final _this = this as SitePage;
  return 'SitePage(id: ${_this.id}, title: ${_this.title}, slug: ${_this.slug}, blocks: ${_this.blocks}, description: ${_this.description}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $SitePageCopyWith<$Res>  {
  factory $SitePageCopyWith(SitePage value, $Res Function(SitePage) _then) = _$SitePageCopyWithImpl;
@useResult
$Res call({
 int id, String title, String slug, List<SitePageBlock> blocks, String? description, String? image
});




}
/// @nodoc
class _$SitePageCopyWithImpl<$Res>
    implements $SitePageCopyWith<$Res> {
  _$SitePageCopyWithImpl(this._self, this._then);

  final SitePage _self;
  final $Res Function(SitePage) _then;

/// Create a copy of SitePage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? slug = null,Object? blocks = null,Object? description = freezed,Object? image = freezed,}) {
  return _then(SitePage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,blocks: null == blocks ? _self.blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<SitePageBlock>,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SitePage].
extension SitePagePatterns on SitePage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SitePage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SitePage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SitePage value)  $default,){
final _that = this;
switch (_that) {
case _SitePage():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SitePage value)?  $default,){
final _that = this;
switch (_that) {
case _SitePage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String slug,  List<SitePageBlock> blocks,  String? description,  String? image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SitePage() when $default != null:
return $default(_that.id,_that.title,_that.slug,_that.blocks,_that.description,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String slug,  List<SitePageBlock> blocks,  String? description,  String? image)  $default,) {final _that = this;
switch (_that) {
case _SitePage():
return $default(_that.id,_that.title,_that.slug,_that.blocks,_that.description,_that.image);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String slug,  List<SitePageBlock> blocks,  String? description,  String? image)?  $default,) {final _that = this;
switch (_that) {
case _SitePage() when $default != null:
return $default(_that.id,_that.title,_that.slug,_that.blocks,_that.description,_that.image);case _:
  return null;

}
}

}

/// @nodoc


class _SitePage implements SitePage {
  const _SitePage({required this.id, required this.title, required this.slug,  List<SitePageBlock> blocks = const [], this.description, this.image}): _blocks = blocks;
  

@override final  int id;
@override final  String title;
@override final  String slug;
 final  List<SitePageBlock> _blocks;
@override@JsonKey() List<SitePageBlock> get blocks {
  if (_blocks is EqualUnmodifiableListView) return _blocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_blocks);
}

@override final  String? description;
@override final  String? image;

/// Create a copy of SitePage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SitePageCopyWith<_SitePage> get copyWith => __$SitePageCopyWithImpl<_SitePage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SitePage&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.slug, slug) || other.slug == slug)&&const DeepCollectionEquality().equals(other.blocks, _blocks)&&(identical(other.description, description) || other.description == description)&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,slug,const DeepCollectionEquality().hash(_blocks),description,image);
}

@override
String toString() {
    return 'SitePage(id: $id, title: $title, slug: $slug, blocks: $blocks, description: $description, image: $image)';
}


}

/// @nodoc
abstract mixin class _$SitePageCopyWith<$Res> implements $SitePageCopyWith<$Res> {
  factory _$SitePageCopyWith(_SitePage value, $Res Function(_SitePage) _then) = __$SitePageCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String slug, List<SitePageBlock> blocks, String? description, String? image
});




}
/// @nodoc
class __$SitePageCopyWithImpl<$Res>
    implements _$SitePageCopyWith<$Res> {
  __$SitePageCopyWithImpl(this._self, this._then);

  final _SitePage _self;
  final $Res Function(_SitePage) _then;

/// Create a copy of SitePage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? slug = null,Object? blocks = null,Object? description = freezed,Object? image = freezed,}) {
  return _then(_SitePage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,blocks: null == blocks ? _self._blocks : blocks // ignore: cast_nullable_to_non_nullable
as List<SitePageBlock>,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$SitePageBlock {

 int get id; String get type; int get order; Map<String, dynamic> get data;
/// Create a copy of SitePageBlock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SitePageBlockCopyWith<SitePageBlock> get copyWith => _$SitePageBlockCopyWithImpl<SitePageBlock>(this as SitePageBlock, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SitePageBlock;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SitePageBlock&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.order, _this.order) || other.order == _this.order)&&const DeepCollectionEquality().equals(other.data, _this.data));
}


@override
int get hashCode {
  final _this = this as SitePageBlock;
  return Object.hash(runtimeType,_this.id,_this.type,_this.order,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as SitePageBlock;
  return 'SitePageBlock(id: ${_this.id}, type: ${_this.type}, order: ${_this.order}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $SitePageBlockCopyWith<$Res>  {
  factory $SitePageBlockCopyWith(SitePageBlock value, $Res Function(SitePageBlock) _then) = _$SitePageBlockCopyWithImpl;
@useResult
$Res call({
 int id, String type, int order, Map<String, dynamic> data
});




}
/// @nodoc
class _$SitePageBlockCopyWithImpl<$Res>
    implements $SitePageBlockCopyWith<$Res> {
  _$SitePageBlockCopyWithImpl(this._self, this._then);

  final SitePageBlock _self;
  final $Res Function(SitePageBlock) _then;

/// Create a copy of SitePageBlock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? order = null,Object? data = null,}) {
  return _then(SitePageBlock(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [SitePageBlock].
extension SitePageBlockPatterns on SitePageBlock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SitePageBlock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SitePageBlock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SitePageBlock value)  $default,){
final _that = this;
switch (_that) {
case _SitePageBlock():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SitePageBlock value)?  $default,){
final _that = this;
switch (_that) {
case _SitePageBlock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String type,  int order,  Map<String, dynamic> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SitePageBlock() when $default != null:
return $default(_that.id,_that.type,_that.order,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String type,  int order,  Map<String, dynamic> data)  $default,) {final _that = this;
switch (_that) {
case _SitePageBlock():
return $default(_that.id,_that.type,_that.order,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String type,  int order,  Map<String, dynamic> data)?  $default,) {final _that = this;
switch (_that) {
case _SitePageBlock() when $default != null:
return $default(_that.id,_that.type,_that.order,_that.data);case _:
  return null;

}
}

}

/// @nodoc


class _SitePageBlock implements SitePageBlock {
  const _SitePageBlock({required this.id, required this.type, required this.order,  Map<String, dynamic> data = const {}}): _data = data;
  

@override final  int id;
@override final  String type;
@override final  int order;
 final  Map<String, dynamic> _data;
@override@JsonKey() Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of SitePageBlock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SitePageBlockCopyWith<_SitePageBlock> get copyWith => __$SitePageBlockCopyWithImpl<_SitePageBlock>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SitePageBlock&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.order, order) || other.order == order)&&const DeepCollectionEquality().equals(other.data, _data));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,type,order,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'SitePageBlock(id: $id, type: $type, order: $order, data: $data)';
}


}

/// @nodoc
abstract mixin class _$SitePageBlockCopyWith<$Res> implements $SitePageBlockCopyWith<$Res> {
  factory _$SitePageBlockCopyWith(_SitePageBlock value, $Res Function(_SitePageBlock) _then) = __$SitePageBlockCopyWithImpl;
@override @useResult
$Res call({
 int id, String type, int order, Map<String, dynamic> data
});




}
/// @nodoc
class __$SitePageBlockCopyWithImpl<$Res>
    implements _$SitePageBlockCopyWith<$Res> {
  __$SitePageBlockCopyWithImpl(this._self, this._then);

  final _SitePageBlock _self;
  final $Res Function(_SitePageBlock) _then;

/// Create a copy of SitePageBlock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? order = null,Object? data = null,}) {
  return _then(_SitePageBlock(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
