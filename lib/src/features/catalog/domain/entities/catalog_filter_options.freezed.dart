// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_filter_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogFilterOption {

 int get id; String get name;
/// Create a copy of CatalogFilterOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogFilterOptionCopyWith<CatalogFilterOption> get copyWith => _$CatalogFilterOptionCopyWithImpl<CatalogFilterOption>(this as CatalogFilterOption, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CatalogFilterOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogFilterOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}


@override
int get hashCode {
  final _this = this as CatalogFilterOption;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as CatalogFilterOption;
  return 'CatalogFilterOption(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $CatalogFilterOptionCopyWith<$Res>  {
  factory $CatalogFilterOptionCopyWith(CatalogFilterOption value, $Res Function(CatalogFilterOption) _then) = _$CatalogFilterOptionCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$CatalogFilterOptionCopyWithImpl<$Res>
    implements $CatalogFilterOptionCopyWith<$Res> {
  _$CatalogFilterOptionCopyWithImpl(this._self, this._then);

  final CatalogFilterOption _self;
  final $Res Function(CatalogFilterOption) _then;

/// Create a copy of CatalogFilterOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(CatalogFilterOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogFilterOption].
extension CatalogFilterOptionPatterns on CatalogFilterOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogFilterOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogFilterOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogFilterOption value)  $default,){
final _that = this;
switch (_that) {
case _CatalogFilterOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogFilterOption value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogFilterOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogFilterOption() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name)  $default,) {final _that = this;
switch (_that) {
case _CatalogFilterOption():
return $default(_that.id,_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _CatalogFilterOption() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogFilterOption implements CatalogFilterOption {
  const _CatalogFilterOption({required this.id, required this.name});
  

@override final  int id;
@override final  String name;

/// Create a copy of CatalogFilterOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogFilterOptionCopyWith<_CatalogFilterOption> get copyWith => __$CatalogFilterOptionCopyWithImpl<_CatalogFilterOption>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogFilterOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'CatalogFilterOption(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$CatalogFilterOptionCopyWith<$Res> implements $CatalogFilterOptionCopyWith<$Res> {
  factory _$CatalogFilterOptionCopyWith(_CatalogFilterOption value, $Res Function(_CatalogFilterOption) _then) = __$CatalogFilterOptionCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$CatalogFilterOptionCopyWithImpl<$Res>
    implements _$CatalogFilterOptionCopyWith<$Res> {
  __$CatalogFilterOptionCopyWithImpl(this._self, this._then);

  final _CatalogFilterOption _self;
  final $Res Function(_CatalogFilterOption) _then;

/// Create a copy of CatalogFilterOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_CatalogFilterOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CatalogAttributeFilter {

 String get name; String get slug; List<CatalogFilterOption> get variants;
/// Create a copy of CatalogAttributeFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogAttributeFilterCopyWith<CatalogAttributeFilter> get copyWith => _$CatalogAttributeFilterCopyWithImpl<CatalogAttributeFilter>(this as CatalogAttributeFilter, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CatalogAttributeFilter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogAttributeFilter&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&const DeepCollectionEquality().equals(other.variants, _this.variants));
}


@override
int get hashCode {
  final _this = this as CatalogAttributeFilter;
  return Object.hash(runtimeType,_this.name,_this.slug,const DeepCollectionEquality().hash(_this.variants));
}

@override
String toString() {
  final _this = this as CatalogAttributeFilter;
  return 'CatalogAttributeFilter(name: ${_this.name}, slug: ${_this.slug}, variants: ${_this.variants})';
}


}

/// @nodoc
abstract mixin class $CatalogAttributeFilterCopyWith<$Res>  {
  factory $CatalogAttributeFilterCopyWith(CatalogAttributeFilter value, $Res Function(CatalogAttributeFilter) _then) = _$CatalogAttributeFilterCopyWithImpl;
@useResult
$Res call({
 String name, String slug, List<CatalogFilterOption> variants
});




}
/// @nodoc
class _$CatalogAttributeFilterCopyWithImpl<$Res>
    implements $CatalogAttributeFilterCopyWith<$Res> {
  _$CatalogAttributeFilterCopyWithImpl(this._self, this._then);

  final CatalogAttributeFilter _self;
  final $Res Function(CatalogAttributeFilter) _then;

/// Create a copy of CatalogAttributeFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? slug = null,Object? variants = null,}) {
  return _then(CatalogAttributeFilter(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,variants: null == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<CatalogFilterOption>,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogAttributeFilter].
extension CatalogAttributeFilterPatterns on CatalogAttributeFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogAttributeFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogAttributeFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogAttributeFilter value)  $default,){
final _that = this;
switch (_that) {
case _CatalogAttributeFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogAttributeFilter value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogAttributeFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String slug,  List<CatalogFilterOption> variants)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogAttributeFilter() when $default != null:
return $default(_that.name,_that.slug,_that.variants);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String slug,  List<CatalogFilterOption> variants)  $default,) {final _that = this;
switch (_that) {
case _CatalogAttributeFilter():
return $default(_that.name,_that.slug,_that.variants);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String slug,  List<CatalogFilterOption> variants)?  $default,) {final _that = this;
switch (_that) {
case _CatalogAttributeFilter() when $default != null:
return $default(_that.name,_that.slug,_that.variants);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogAttributeFilter implements CatalogAttributeFilter {
  const _CatalogAttributeFilter({required this.name, required this.slug, required  List<CatalogFilterOption> variants}): _variants = variants;
  

@override final  String name;
@override final  String slug;
 final  List<CatalogFilterOption> _variants;
@override List<CatalogFilterOption> get variants {
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variants);
}


/// Create a copy of CatalogAttributeFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogAttributeFilterCopyWith<_CatalogAttributeFilter> get copyWith => __$CatalogAttributeFilterCopyWithImpl<_CatalogAttributeFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogAttributeFilter&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&const DeepCollectionEquality().equals(other.variants, _variants));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,slug,const DeepCollectionEquality().hash(_variants));
}

@override
String toString() {
    return 'CatalogAttributeFilter(name: $name, slug: $slug, variants: $variants)';
}


}

/// @nodoc
abstract mixin class _$CatalogAttributeFilterCopyWith<$Res> implements $CatalogAttributeFilterCopyWith<$Res> {
  factory _$CatalogAttributeFilterCopyWith(_CatalogAttributeFilter value, $Res Function(_CatalogAttributeFilter) _then) = __$CatalogAttributeFilterCopyWithImpl;
@override @useResult
$Res call({
 String name, String slug, List<CatalogFilterOption> variants
});




}
/// @nodoc
class __$CatalogAttributeFilterCopyWithImpl<$Res>
    implements _$CatalogAttributeFilterCopyWith<$Res> {
  __$CatalogAttributeFilterCopyWithImpl(this._self, this._then);

  final _CatalogAttributeFilter _self;
  final $Res Function(_CatalogAttributeFilter) _then;

/// Create a copy of CatalogAttributeFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? slug = null,Object? variants = null,}) {
  return _then(_CatalogAttributeFilter(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,variants: null == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<CatalogFilterOption>,
  ));
}


}

/// @nodoc
mixin _$CatalogFilterOptions {

 List<CatalogFilterOption> get brands; List<CatalogFilterOption> get shops; List<CatalogFilterOption> get metkas; List<CatalogAttributeFilter> get attributes;
/// Create a copy of CatalogFilterOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogFilterOptionsCopyWith<CatalogFilterOptions> get copyWith => _$CatalogFilterOptionsCopyWithImpl<CatalogFilterOptions>(this as CatalogFilterOptions, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CatalogFilterOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogFilterOptions&&const DeepCollectionEquality().equals(other.brands, _this.brands)&&const DeepCollectionEquality().equals(other.shops, _this.shops)&&const DeepCollectionEquality().equals(other.metkas, _this.metkas)&&const DeepCollectionEquality().equals(other.attributes, _this.attributes));
}


@override
int get hashCode {
  final _this = this as CatalogFilterOptions;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.brands),const DeepCollectionEquality().hash(_this.shops),const DeepCollectionEquality().hash(_this.metkas),const DeepCollectionEquality().hash(_this.attributes));
}

@override
String toString() {
  final _this = this as CatalogFilterOptions;
  return 'CatalogFilterOptions(brands: ${_this.brands}, shops: ${_this.shops}, metkas: ${_this.metkas}, attributes: ${_this.attributes})';
}


}

/// @nodoc
abstract mixin class $CatalogFilterOptionsCopyWith<$Res>  {
  factory $CatalogFilterOptionsCopyWith(CatalogFilterOptions value, $Res Function(CatalogFilterOptions) _then) = _$CatalogFilterOptionsCopyWithImpl;
@useResult
$Res call({
 List<CatalogFilterOption> brands, List<CatalogFilterOption> shops, List<CatalogFilterOption> metkas, List<CatalogAttributeFilter> attributes
});




}
/// @nodoc
class _$CatalogFilterOptionsCopyWithImpl<$Res>
    implements $CatalogFilterOptionsCopyWith<$Res> {
  _$CatalogFilterOptionsCopyWithImpl(this._self, this._then);

  final CatalogFilterOptions _self;
  final $Res Function(CatalogFilterOptions) _then;

/// Create a copy of CatalogFilterOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? brands = null,Object? shops = null,Object? metkas = null,Object? attributes = null,}) {
  return _then(CatalogFilterOptions(
brands: null == brands ? _self.brands : brands // ignore: cast_nullable_to_non_nullable
as List<CatalogFilterOption>,shops: null == shops ? _self.shops : shops // ignore: cast_nullable_to_non_nullable
as List<CatalogFilterOption>,metkas: null == metkas ? _self.metkas : metkas // ignore: cast_nullable_to_non_nullable
as List<CatalogFilterOption>,attributes: null == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as List<CatalogAttributeFilter>,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogFilterOptions].
extension CatalogFilterOptionsPatterns on CatalogFilterOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogFilterOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogFilterOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogFilterOptions value)  $default,){
final _that = this;
switch (_that) {
case _CatalogFilterOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogFilterOptions value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogFilterOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CatalogFilterOption> brands,  List<CatalogFilterOption> shops,  List<CatalogFilterOption> metkas,  List<CatalogAttributeFilter> attributes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogFilterOptions() when $default != null:
return $default(_that.brands,_that.shops,_that.metkas,_that.attributes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CatalogFilterOption> brands,  List<CatalogFilterOption> shops,  List<CatalogFilterOption> metkas,  List<CatalogAttributeFilter> attributes)  $default,) {final _that = this;
switch (_that) {
case _CatalogFilterOptions():
return $default(_that.brands,_that.shops,_that.metkas,_that.attributes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CatalogFilterOption> brands,  List<CatalogFilterOption> shops,  List<CatalogFilterOption> metkas,  List<CatalogAttributeFilter> attributes)?  $default,) {final _that = this;
switch (_that) {
case _CatalogFilterOptions() when $default != null:
return $default(_that.brands,_that.shops,_that.metkas,_that.attributes);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogFilterOptions implements CatalogFilterOptions {
  const _CatalogFilterOptions({ List<CatalogFilterOption> brands = const [],  List<CatalogFilterOption> shops = const [],  List<CatalogFilterOption> metkas = const [],  List<CatalogAttributeFilter> attributes = const []}): _brands = brands,_shops = shops,_metkas = metkas,_attributes = attributes;
  

 final  List<CatalogFilterOption> _brands;
@override@JsonKey() List<CatalogFilterOption> get brands {
  if (_brands is EqualUnmodifiableListView) return _brands;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_brands);
}

 final  List<CatalogFilterOption> _shops;
@override@JsonKey() List<CatalogFilterOption> get shops {
  if (_shops is EqualUnmodifiableListView) return _shops;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shops);
}

 final  List<CatalogFilterOption> _metkas;
@override@JsonKey() List<CatalogFilterOption> get metkas {
  if (_metkas is EqualUnmodifiableListView) return _metkas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_metkas);
}

 final  List<CatalogAttributeFilter> _attributes;
@override@JsonKey() List<CatalogAttributeFilter> get attributes {
  if (_attributes is EqualUnmodifiableListView) return _attributes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attributes);
}


/// Create a copy of CatalogFilterOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogFilterOptionsCopyWith<_CatalogFilterOptions> get copyWith => __$CatalogFilterOptionsCopyWithImpl<_CatalogFilterOptions>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogFilterOptions&&const DeepCollectionEquality().equals(other.brands, _brands)&&const DeepCollectionEquality().equals(other.shops, _shops)&&const DeepCollectionEquality().equals(other.metkas, _metkas)&&const DeepCollectionEquality().equals(other.attributes, _attributes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_brands),const DeepCollectionEquality().hash(_shops),const DeepCollectionEquality().hash(_metkas),const DeepCollectionEquality().hash(_attributes));
}

@override
String toString() {
    return 'CatalogFilterOptions(brands: $brands, shops: $shops, metkas: $metkas, attributes: $attributes)';
}


}

/// @nodoc
abstract mixin class _$CatalogFilterOptionsCopyWith<$Res> implements $CatalogFilterOptionsCopyWith<$Res> {
  factory _$CatalogFilterOptionsCopyWith(_CatalogFilterOptions value, $Res Function(_CatalogFilterOptions) _then) = __$CatalogFilterOptionsCopyWithImpl;
@override @useResult
$Res call({
 List<CatalogFilterOption> brands, List<CatalogFilterOption> shops, List<CatalogFilterOption> metkas, List<CatalogAttributeFilter> attributes
});




}
/// @nodoc
class __$CatalogFilterOptionsCopyWithImpl<$Res>
    implements _$CatalogFilterOptionsCopyWith<$Res> {
  __$CatalogFilterOptionsCopyWithImpl(this._self, this._then);

  final _CatalogFilterOptions _self;
  final $Res Function(_CatalogFilterOptions) _then;

/// Create a copy of CatalogFilterOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? brands = null,Object? shops = null,Object? metkas = null,Object? attributes = null,}) {
  return _then(_CatalogFilterOptions(
brands: null == brands ? _self._brands : brands // ignore: cast_nullable_to_non_nullable
as List<CatalogFilterOption>,shops: null == shops ? _self._shops : shops // ignore: cast_nullable_to_non_nullable
as List<CatalogFilterOption>,metkas: null == metkas ? _self._metkas : metkas // ignore: cast_nullable_to_non_nullable
as List<CatalogFilterOption>,attributes: null == attributes ? _self._attributes : attributes // ignore: cast_nullable_to_non_nullable
as List<CatalogAttributeFilter>,
  ));
}


}

/// @nodoc
mixin _$CatalogFilterSelection {

 List<int> get brandIds; List<int> get shopIds; List<int> get metkaIds; Map<String, List<int>> get attributeVariantIds; double? get minPrice; double? get maxPrice; String? get sort;
/// Create a copy of CatalogFilterSelection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogFilterSelectionCopyWith<CatalogFilterSelection> get copyWith => _$CatalogFilterSelectionCopyWithImpl<CatalogFilterSelection>(this as CatalogFilterSelection, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CatalogFilterSelection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogFilterSelection&&const DeepCollectionEquality().equals(other.brandIds, _this.brandIds)&&const DeepCollectionEquality().equals(other.shopIds, _this.shopIds)&&const DeepCollectionEquality().equals(other.metkaIds, _this.metkaIds)&&const DeepCollectionEquality().equals(other.attributeVariantIds, _this.attributeVariantIds)&&(identical(other.minPrice, _this.minPrice) || other.minPrice == _this.minPrice)&&(identical(other.maxPrice, _this.maxPrice) || other.maxPrice == _this.maxPrice)&&(identical(other.sort, _this.sort) || other.sort == _this.sort));
}


@override
int get hashCode {
  final _this = this as CatalogFilterSelection;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.brandIds),const DeepCollectionEquality().hash(_this.shopIds),const DeepCollectionEquality().hash(_this.metkaIds),const DeepCollectionEquality().hash(_this.attributeVariantIds),_this.minPrice,_this.maxPrice,_this.sort);
}

@override
String toString() {
  final _this = this as CatalogFilterSelection;
  return 'CatalogFilterSelection(brandIds: ${_this.brandIds}, shopIds: ${_this.shopIds}, metkaIds: ${_this.metkaIds}, attributeVariantIds: ${_this.attributeVariantIds}, minPrice: ${_this.minPrice}, maxPrice: ${_this.maxPrice}, sort: ${_this.sort})';
}


}

/// @nodoc
abstract mixin class $CatalogFilterSelectionCopyWith<$Res>  {
  factory $CatalogFilterSelectionCopyWith(CatalogFilterSelection value, $Res Function(CatalogFilterSelection) _then) = _$CatalogFilterSelectionCopyWithImpl;
@useResult
$Res call({
 List<int> brandIds, List<int> shopIds, List<int> metkaIds, Map<String, List<int>> attributeVariantIds, double? minPrice, double? maxPrice, String? sort
});




}
/// @nodoc
class _$CatalogFilterSelectionCopyWithImpl<$Res>
    implements $CatalogFilterSelectionCopyWith<$Res> {
  _$CatalogFilterSelectionCopyWithImpl(this._self, this._then);

  final CatalogFilterSelection _self;
  final $Res Function(CatalogFilterSelection) _then;

/// Create a copy of CatalogFilterSelection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? brandIds = null,Object? shopIds = null,Object? metkaIds = null,Object? attributeVariantIds = null,Object? minPrice = freezed,Object? maxPrice = freezed,Object? sort = freezed,}) {
  return _then(CatalogFilterSelection(
brandIds: null == brandIds ? _self.brandIds : brandIds // ignore: cast_nullable_to_non_nullable
as List<int>,shopIds: null == shopIds ? _self.shopIds : shopIds // ignore: cast_nullable_to_non_nullable
as List<int>,metkaIds: null == metkaIds ? _self.metkaIds : metkaIds // ignore: cast_nullable_to_non_nullable
as List<int>,attributeVariantIds: null == attributeVariantIds ? _self.attributeVariantIds : attributeVariantIds // ignore: cast_nullable_to_non_nullable
as Map<String, List<int>>,minPrice: freezed == minPrice ? _self.minPrice : minPrice // ignore: cast_nullable_to_non_nullable
as double?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as double?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogFilterSelection].
extension CatalogFilterSelectionPatterns on CatalogFilterSelection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogFilterSelection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogFilterSelection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogFilterSelection value)  $default,){
final _that = this;
switch (_that) {
case _CatalogFilterSelection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogFilterSelection value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogFilterSelection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> brandIds,  List<int> shopIds,  List<int> metkaIds,  Map<String, List<int>> attributeVariantIds,  double? minPrice,  double? maxPrice,  String? sort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogFilterSelection() when $default != null:
return $default(_that.brandIds,_that.shopIds,_that.metkaIds,_that.attributeVariantIds,_that.minPrice,_that.maxPrice,_that.sort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> brandIds,  List<int> shopIds,  List<int> metkaIds,  Map<String, List<int>> attributeVariantIds,  double? minPrice,  double? maxPrice,  String? sort)  $default,) {final _that = this;
switch (_that) {
case _CatalogFilterSelection():
return $default(_that.brandIds,_that.shopIds,_that.metkaIds,_that.attributeVariantIds,_that.minPrice,_that.maxPrice,_that.sort);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> brandIds,  List<int> shopIds,  List<int> metkaIds,  Map<String, List<int>> attributeVariantIds,  double? minPrice,  double? maxPrice,  String? sort)?  $default,) {final _that = this;
switch (_that) {
case _CatalogFilterSelection() when $default != null:
return $default(_that.brandIds,_that.shopIds,_that.metkaIds,_that.attributeVariantIds,_that.minPrice,_that.maxPrice,_that.sort);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogFilterSelection implements CatalogFilterSelection {
  const _CatalogFilterSelection({ List<int> brandIds = const [],  List<int> shopIds = const [],  List<int> metkaIds = const [],  Map<String, List<int>> attributeVariantIds = const {}, this.minPrice, this.maxPrice, this.sort}): _brandIds = brandIds,_shopIds = shopIds,_metkaIds = metkaIds,_attributeVariantIds = attributeVariantIds;
  

 final  List<int> _brandIds;
@override@JsonKey() List<int> get brandIds {
  if (_brandIds is EqualUnmodifiableListView) return _brandIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_brandIds);
}

 final  List<int> _shopIds;
@override@JsonKey() List<int> get shopIds {
  if (_shopIds is EqualUnmodifiableListView) return _shopIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shopIds);
}

 final  List<int> _metkaIds;
@override@JsonKey() List<int> get metkaIds {
  if (_metkaIds is EqualUnmodifiableListView) return _metkaIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_metkaIds);
}

 final  Map<String, List<int>> _attributeVariantIds;
@override@JsonKey() Map<String, List<int>> get attributeVariantIds {
  if (_attributeVariantIds is EqualUnmodifiableMapView) return _attributeVariantIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_attributeVariantIds);
}

@override final  double? minPrice;
@override final  double? maxPrice;
@override final  String? sort;

/// Create a copy of CatalogFilterSelection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogFilterSelectionCopyWith<_CatalogFilterSelection> get copyWith => __$CatalogFilterSelectionCopyWithImpl<_CatalogFilterSelection>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogFilterSelection&&const DeepCollectionEquality().equals(other.brandIds, _brandIds)&&const DeepCollectionEquality().equals(other.shopIds, _shopIds)&&const DeepCollectionEquality().equals(other.metkaIds, _metkaIds)&&const DeepCollectionEquality().equals(other.attributeVariantIds, _attributeVariantIds)&&(identical(other.minPrice, minPrice) || other.minPrice == minPrice)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice)&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_brandIds),const DeepCollectionEquality().hash(_shopIds),const DeepCollectionEquality().hash(_metkaIds),const DeepCollectionEquality().hash(_attributeVariantIds),minPrice,maxPrice,sort);
}

@override
String toString() {
    return 'CatalogFilterSelection(brandIds: $brandIds, shopIds: $shopIds, metkaIds: $metkaIds, attributeVariantIds: $attributeVariantIds, minPrice: $minPrice, maxPrice: $maxPrice, sort: $sort)';
}


}

/// @nodoc
abstract mixin class _$CatalogFilterSelectionCopyWith<$Res> implements $CatalogFilterSelectionCopyWith<$Res> {
  factory _$CatalogFilterSelectionCopyWith(_CatalogFilterSelection value, $Res Function(_CatalogFilterSelection) _then) = __$CatalogFilterSelectionCopyWithImpl;
@override @useResult
$Res call({
 List<int> brandIds, List<int> shopIds, List<int> metkaIds, Map<String, List<int>> attributeVariantIds, double? minPrice, double? maxPrice, String? sort
});




}
/// @nodoc
class __$CatalogFilterSelectionCopyWithImpl<$Res>
    implements _$CatalogFilterSelectionCopyWith<$Res> {
  __$CatalogFilterSelectionCopyWithImpl(this._self, this._then);

  final _CatalogFilterSelection _self;
  final $Res Function(_CatalogFilterSelection) _then;

/// Create a copy of CatalogFilterSelection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? brandIds = null,Object? shopIds = null,Object? metkaIds = null,Object? attributeVariantIds = null,Object? minPrice = freezed,Object? maxPrice = freezed,Object? sort = freezed,}) {
  return _then(_CatalogFilterSelection(
brandIds: null == brandIds ? _self._brandIds : brandIds // ignore: cast_nullable_to_non_nullable
as List<int>,shopIds: null == shopIds ? _self._shopIds : shopIds // ignore: cast_nullable_to_non_nullable
as List<int>,metkaIds: null == metkaIds ? _self._metkaIds : metkaIds // ignore: cast_nullable_to_non_nullable
as List<int>,attributeVariantIds: null == attributeVariantIds ? _self._attributeVariantIds : attributeVariantIds // ignore: cast_nullable_to_non_nullable
as Map<String, List<int>>,minPrice: freezed == minPrice ? _self.minPrice : minPrice // ignore: cast_nullable_to_non_nullable
as double?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as double?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
