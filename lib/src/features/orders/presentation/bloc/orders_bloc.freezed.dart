// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'orders_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrdersEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrdersEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrdersEvent()';
}


}

/// @nodoc
class $OrdersEventCopyWith<$Res>  {
$OrdersEventCopyWith(OrdersEvent _, $Res Function(OrdersEvent) __);
}


/// Adds pattern-matching-related methods to [OrdersEvent].
extension OrdersEventPatterns on OrdersEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadOrders value)?  loadOrders,TResult Function( _LoadOrder value)?  loadOrder,TResult Function( _RefreshOrders value)?  refreshOrders,TResult Function( _RefreshOrder value)?  refreshOrder,TResult Function( _CreateOrder value)?  createOrder,TResult Function( _CreateModalOrder value)?  createModalOrder,TResult Function( _AddComment value)?  addComment,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadOrders() when loadOrders != null:
return loadOrders(_that);case _LoadOrder() when loadOrder != null:
return loadOrder(_that);case _RefreshOrders() when refreshOrders != null:
return refreshOrders(_that);case _RefreshOrder() when refreshOrder != null:
return refreshOrder(_that);case _CreateOrder() when createOrder != null:
return createOrder(_that);case _CreateModalOrder() when createModalOrder != null:
return createModalOrder(_that);case _AddComment() when addComment != null:
return addComment(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadOrders value)  loadOrders,required TResult Function( _LoadOrder value)  loadOrder,required TResult Function( _RefreshOrders value)  refreshOrders,required TResult Function( _RefreshOrder value)  refreshOrder,required TResult Function( _CreateOrder value)  createOrder,required TResult Function( _CreateModalOrder value)  createModalOrder,required TResult Function( _AddComment value)  addComment,}){
final _that = this;
switch (_that) {
case _LoadOrders():
return loadOrders(_that);case _LoadOrder():
return loadOrder(_that);case _RefreshOrders():
return refreshOrders(_that);case _RefreshOrder():
return refreshOrder(_that);case _CreateOrder():
return createOrder(_that);case _CreateModalOrder():
return createModalOrder(_that);case _AddComment():
return addComment(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadOrders value)?  loadOrders,TResult? Function( _LoadOrder value)?  loadOrder,TResult? Function( _RefreshOrders value)?  refreshOrders,TResult? Function( _RefreshOrder value)?  refreshOrder,TResult? Function( _CreateOrder value)?  createOrder,TResult? Function( _CreateModalOrder value)?  createModalOrder,TResult? Function( _AddComment value)?  addComment,}){
final _that = this;
switch (_that) {
case _LoadOrders() when loadOrders != null:
return loadOrders(_that);case _LoadOrder() when loadOrder != null:
return loadOrder(_that);case _RefreshOrders() when refreshOrders != null:
return refreshOrders(_that);case _RefreshOrder() when refreshOrder != null:
return refreshOrder(_that);case _CreateOrder() when createOrder != null:
return createOrder(_that);case _CreateModalOrder() when createModalOrder != null:
return createModalOrder(_that);case _AddComment() when addComment != null:
return addComment(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadOrders,TResult Function( int id)?  loadOrder,TResult Function()?  refreshOrders,TResult Function( int id)?  refreshOrder,TResult Function( CreateOrderInput input)?  createOrder,TResult Function( CreateModalOrderInput input)?  createModalOrder,TResult Function( AddOrderCommentInput input)?  addComment,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadOrders() when loadOrders != null:
return loadOrders();case _LoadOrder() when loadOrder != null:
return loadOrder(_that.id);case _RefreshOrders() when refreshOrders != null:
return refreshOrders();case _RefreshOrder() when refreshOrder != null:
return refreshOrder(_that.id);case _CreateOrder() when createOrder != null:
return createOrder(_that.input);case _CreateModalOrder() when createModalOrder != null:
return createModalOrder(_that.input);case _AddComment() when addComment != null:
return addComment(_that.input);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadOrders,required TResult Function( int id)  loadOrder,required TResult Function()  refreshOrders,required TResult Function( int id)  refreshOrder,required TResult Function( CreateOrderInput input)  createOrder,required TResult Function( CreateModalOrderInput input)  createModalOrder,required TResult Function( AddOrderCommentInput input)  addComment,}) {final _that = this;
switch (_that) {
case _LoadOrders():
return loadOrders();case _LoadOrder():
return loadOrder(_that.id);case _RefreshOrders():
return refreshOrders();case _RefreshOrder():
return refreshOrder(_that.id);case _CreateOrder():
return createOrder(_that.input);case _CreateModalOrder():
return createModalOrder(_that.input);case _AddComment():
return addComment(_that.input);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadOrders,TResult? Function( int id)?  loadOrder,TResult? Function()?  refreshOrders,TResult? Function( int id)?  refreshOrder,TResult? Function( CreateOrderInput input)?  createOrder,TResult? Function( CreateModalOrderInput input)?  createModalOrder,TResult? Function( AddOrderCommentInput input)?  addComment,}) {final _that = this;
switch (_that) {
case _LoadOrders() when loadOrders != null:
return loadOrders();case _LoadOrder() when loadOrder != null:
return loadOrder(_that.id);case _RefreshOrders() when refreshOrders != null:
return refreshOrders();case _RefreshOrder() when refreshOrder != null:
return refreshOrder(_that.id);case _CreateOrder() when createOrder != null:
return createOrder(_that.input);case _CreateModalOrder() when createModalOrder != null:
return createModalOrder(_that.input);case _AddComment() when addComment != null:
return addComment(_that.input);case _:
  return null;

}
}

}

/// @nodoc


class _LoadOrders implements OrdersEvent {
  const _LoadOrders();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadOrders);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrdersEvent.loadOrders()';
}


}




/// @nodoc


class _LoadOrder implements OrdersEvent {
  const _LoadOrder(this.id);
  

 final  int id;

/// Create a copy of OrdersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadOrderCopyWith<_LoadOrder> get copyWith => __$LoadOrderCopyWithImpl<_LoadOrder>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadOrder&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'OrdersEvent.loadOrder(id: $id)';
}


}

/// @nodoc
abstract mixin class _$LoadOrderCopyWith<$Res> implements $OrdersEventCopyWith<$Res> {
  factory _$LoadOrderCopyWith(_LoadOrder value, $Res Function(_LoadOrder) _then) = __$LoadOrderCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class __$LoadOrderCopyWithImpl<$Res>
    implements _$LoadOrderCopyWith<$Res> {
  __$LoadOrderCopyWithImpl(this._self, this._then);

  final _LoadOrder _self;
  final $Res Function(_LoadOrder) _then;

/// Create a copy of OrdersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_LoadOrder(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _RefreshOrders implements OrdersEvent {
  const _RefreshOrders();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshOrders);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrdersEvent.refreshOrders()';
}


}




/// @nodoc


class _RefreshOrder implements OrdersEvent {
  const _RefreshOrder(this.id);
  

 final  int id;

/// Create a copy of OrdersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RefreshOrderCopyWith<_RefreshOrder> get copyWith => __$RefreshOrderCopyWithImpl<_RefreshOrder>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshOrder&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'OrdersEvent.refreshOrder(id: $id)';
}


}

/// @nodoc
abstract mixin class _$RefreshOrderCopyWith<$Res> implements $OrdersEventCopyWith<$Res> {
  factory _$RefreshOrderCopyWith(_RefreshOrder value, $Res Function(_RefreshOrder) _then) = __$RefreshOrderCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class __$RefreshOrderCopyWithImpl<$Res>
    implements _$RefreshOrderCopyWith<$Res> {
  __$RefreshOrderCopyWithImpl(this._self, this._then);

  final _RefreshOrder _self;
  final $Res Function(_RefreshOrder) _then;

/// Create a copy of OrdersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_RefreshOrder(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _CreateOrder implements OrdersEvent {
  const _CreateOrder(this.input);
  

 final  CreateOrderInput input;

/// Create a copy of OrdersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateOrderCopyWith<_CreateOrder> get copyWith => __$CreateOrderCopyWithImpl<_CreateOrder>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateOrder&&(identical(other.input, input) || other.input == input));
}


@override
int get hashCode {
    return Object.hash(runtimeType,input);
}

@override
String toString() {
    return 'OrdersEvent.createOrder(input: $input)';
}


}

/// @nodoc
abstract mixin class _$CreateOrderCopyWith<$Res> implements $OrdersEventCopyWith<$Res> {
  factory _$CreateOrderCopyWith(_CreateOrder value, $Res Function(_CreateOrder) _then) = __$CreateOrderCopyWithImpl;
@useResult
$Res call({
 CreateOrderInput input
});


$CreateOrderInputCopyWith<$Res> get input;

}
/// @nodoc
class __$CreateOrderCopyWithImpl<$Res>
    implements _$CreateOrderCopyWith<$Res> {
  __$CreateOrderCopyWithImpl(this._self, this._then);

  final _CreateOrder _self;
  final $Res Function(_CreateOrder) _then;

/// Create a copy of OrdersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? input = null,}) {
  return _then(_CreateOrder(
null == input ? _self.input : input // ignore: cast_nullable_to_non_nullable
as CreateOrderInput,
  ));
}

/// Create a copy of OrdersEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreateOrderInputCopyWith<$Res> get input {
  
  return $CreateOrderInputCopyWith<$Res>(_self.input, (value) {
    return _then(_self.copyWith(input: value));
  });
}
}

/// @nodoc


class _CreateModalOrder implements OrdersEvent {
  const _CreateModalOrder(this.input);
  

 final  CreateModalOrderInput input;

/// Create a copy of OrdersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateModalOrderCopyWith<_CreateModalOrder> get copyWith => __$CreateModalOrderCopyWithImpl<_CreateModalOrder>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateModalOrder&&(identical(other.input, input) || other.input == input));
}


@override
int get hashCode {
    return Object.hash(runtimeType,input);
}

@override
String toString() {
    return 'OrdersEvent.createModalOrder(input: $input)';
}


}

/// @nodoc
abstract mixin class _$CreateModalOrderCopyWith<$Res> implements $OrdersEventCopyWith<$Res> {
  factory _$CreateModalOrderCopyWith(_CreateModalOrder value, $Res Function(_CreateModalOrder) _then) = __$CreateModalOrderCopyWithImpl;
@useResult
$Res call({
 CreateModalOrderInput input
});


$CreateModalOrderInputCopyWith<$Res> get input;

}
/// @nodoc
class __$CreateModalOrderCopyWithImpl<$Res>
    implements _$CreateModalOrderCopyWith<$Res> {
  __$CreateModalOrderCopyWithImpl(this._self, this._then);

  final _CreateModalOrder _self;
  final $Res Function(_CreateModalOrder) _then;

/// Create a copy of OrdersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? input = null,}) {
  return _then(_CreateModalOrder(
null == input ? _self.input : input // ignore: cast_nullable_to_non_nullable
as CreateModalOrderInput,
  ));
}

/// Create a copy of OrdersEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreateModalOrderInputCopyWith<$Res> get input {
  
  return $CreateModalOrderInputCopyWith<$Res>(_self.input, (value) {
    return _then(_self.copyWith(input: value));
  });
}
}

/// @nodoc


class _AddComment implements OrdersEvent {
  const _AddComment(this.input);
  

 final  AddOrderCommentInput input;

/// Create a copy of OrdersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddCommentCopyWith<_AddComment> get copyWith => __$AddCommentCopyWithImpl<_AddComment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddComment&&(identical(other.input, input) || other.input == input));
}


@override
int get hashCode {
    return Object.hash(runtimeType,input);
}

@override
String toString() {
    return 'OrdersEvent.addComment(input: $input)';
}


}

/// @nodoc
abstract mixin class _$AddCommentCopyWith<$Res> implements $OrdersEventCopyWith<$Res> {
  factory _$AddCommentCopyWith(_AddComment value, $Res Function(_AddComment) _then) = __$AddCommentCopyWithImpl;
@useResult
$Res call({
 AddOrderCommentInput input
});


$AddOrderCommentInputCopyWith<$Res> get input;

}
/// @nodoc
class __$AddCommentCopyWithImpl<$Res>
    implements _$AddCommentCopyWith<$Res> {
  __$AddCommentCopyWithImpl(this._self, this._then);

  final _AddComment _self;
  final $Res Function(_AddComment) _then;

/// Create a copy of OrdersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? input = null,}) {
  return _then(_AddComment(
null == input ? _self.input : input // ignore: cast_nullable_to_non_nullable
as AddOrderCommentInput,
  ));
}

/// Create a copy of OrdersEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddOrderCommentInputCopyWith<$Res> get input {
  
  return $AddOrderCommentInputCopyWith<$Res>(_self.input, (value) {
    return _then(_self.copyWith(input: value));
  });
}
}

/// @nodoc
mixin _$OrdersState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrdersState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrdersState()';
}


}

/// @nodoc
class $OrdersStateCopyWith<$Res>  {
$OrdersStateCopyWith(OrdersState _, $Res Function(OrdersState) __);
}


/// Adds pattern-matching-related methods to [OrdersState].
extension OrdersStatePatterns on OrdersState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Ready value)?  ready,TResult Function( _OrderReady value)?  orderReady,TResult Function( _Submitting value)?  submitting,TResult Function( _Created value)?  created,TResult Function( _CommentAdded value)?  commentAdded,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Ready() when ready != null:
return ready(_that);case _OrderReady() when orderReady != null:
return orderReady(_that);case _Submitting() when submitting != null:
return submitting(_that);case _Created() when created != null:
return created(_that);case _CommentAdded() when commentAdded != null:
return commentAdded(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Ready value)  ready,required TResult Function( _OrderReady value)  orderReady,required TResult Function( _Submitting value)  submitting,required TResult Function( _Created value)  created,required TResult Function( _CommentAdded value)  commentAdded,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Ready():
return ready(_that);case _OrderReady():
return orderReady(_that);case _Submitting():
return submitting(_that);case _Created():
return created(_that);case _CommentAdded():
return commentAdded(_that);case _Error():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Ready value)?  ready,TResult? Function( _OrderReady value)?  orderReady,TResult? Function( _Submitting value)?  submitting,TResult? Function( _Created value)?  created,TResult? Function( _CommentAdded value)?  commentAdded,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Ready() when ready != null:
return ready(_that);case _OrderReady() when orderReady != null:
return orderReady(_that);case _Submitting() when submitting != null:
return submitting(_that);case _Created() when created != null:
return created(_that);case _CommentAdded() when commentAdded != null:
return commentAdded(_that);case _Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<Order> orders)?  ready,TResult Function( Order order)?  orderReady,TResult Function()?  submitting,TResult Function( Order order)?  created,TResult Function( int ticketId)?  commentAdded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Ready() when ready != null:
return ready(_that.orders);case _OrderReady() when orderReady != null:
return orderReady(_that.order);case _Submitting() when submitting != null:
return submitting();case _Created() when created != null:
return created(_that.order);case _CommentAdded() when commentAdded != null:
return commentAdded(_that.ticketId);case _Error() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<Order> orders)  ready,required TResult Function( Order order)  orderReady,required TResult Function()  submitting,required TResult Function( Order order)  created,required TResult Function( int ticketId)  commentAdded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Ready():
return ready(_that.orders);case _OrderReady():
return orderReady(_that.order);case _Submitting():
return submitting();case _Created():
return created(_that.order);case _CommentAdded():
return commentAdded(_that.ticketId);case _Error():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<Order> orders)?  ready,TResult? Function( Order order)?  orderReady,TResult? Function()?  submitting,TResult? Function( Order order)?  created,TResult? Function( int ticketId)?  commentAdded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Ready() when ready != null:
return ready(_that.orders);case _OrderReady() when orderReady != null:
return orderReady(_that.order);case _Submitting() when submitting != null:
return submitting();case _Created() when created != null:
return created(_that.order);case _CommentAdded() when commentAdded != null:
return commentAdded(_that.ticketId);case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements OrdersState {
  const _Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrdersState.initial()';
}


}




/// @nodoc


class _Loading implements OrdersState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrdersState.loading()';
}


}




/// @nodoc


class _Ready implements OrdersState {
  const _Ready( List<Order> orders): _orders = orders;
  

 final  List<Order> _orders;
 List<Order> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}


/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadyCopyWith<_Ready> get copyWith => __$ReadyCopyWithImpl<_Ready>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ready&&const DeepCollectionEquality().equals(other.orders, _orders));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_orders));
}

@override
String toString() {
    return 'OrdersState.ready(orders: $orders)';
}


}

/// @nodoc
abstract mixin class _$ReadyCopyWith<$Res> implements $OrdersStateCopyWith<$Res> {
  factory _$ReadyCopyWith(_Ready value, $Res Function(_Ready) _then) = __$ReadyCopyWithImpl;
@useResult
$Res call({
 List<Order> orders
});




}
/// @nodoc
class __$ReadyCopyWithImpl<$Res>
    implements _$ReadyCopyWith<$Res> {
  __$ReadyCopyWithImpl(this._self, this._then);

  final _Ready _self;
  final $Res Function(_Ready) _then;

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? orders = null,}) {
  return _then(_Ready(
null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<Order>,
  ));
}


}

/// @nodoc


class _OrderReady implements OrdersState {
  const _OrderReady(this.order);
  

 final  Order order;

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderReadyCopyWith<_OrderReady> get copyWith => __$OrderReadyCopyWithImpl<_OrderReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderReady&&(identical(other.order, order) || other.order == order));
}


@override
int get hashCode {
    return Object.hash(runtimeType,order);
}

@override
String toString() {
    return 'OrdersState.orderReady(order: $order)';
}


}

/// @nodoc
abstract mixin class _$OrderReadyCopyWith<$Res> implements $OrdersStateCopyWith<$Res> {
  factory _$OrderReadyCopyWith(_OrderReady value, $Res Function(_OrderReady) _then) = __$OrderReadyCopyWithImpl;
@useResult
$Res call({
 Order order
});


$OrderCopyWith<$Res> get order;

}
/// @nodoc
class __$OrderReadyCopyWithImpl<$Res>
    implements _$OrderReadyCopyWith<$Res> {
  __$OrderReadyCopyWithImpl(this._self, this._then);

  final _OrderReady _self;
  final $Res Function(_OrderReady) _then;

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? order = null,}) {
  return _then(_OrderReady(
null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as Order,
  ));
}

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res> get order {
  
  return $OrderCopyWith<$Res>(_self.order, (value) {
    return _then(_self.copyWith(order: value));
  });
}
}

/// @nodoc


class _Submitting implements OrdersState {
  const _Submitting();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Submitting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrdersState.submitting()';
}


}




/// @nodoc


class _Created implements OrdersState {
  const _Created(this.order);
  

 final  Order order;

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatedCopyWith<_Created> get copyWith => __$CreatedCopyWithImpl<_Created>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Created&&(identical(other.order, order) || other.order == order));
}


@override
int get hashCode {
    return Object.hash(runtimeType,order);
}

@override
String toString() {
    return 'OrdersState.created(order: $order)';
}


}

/// @nodoc
abstract mixin class _$CreatedCopyWith<$Res> implements $OrdersStateCopyWith<$Res> {
  factory _$CreatedCopyWith(_Created value, $Res Function(_Created) _then) = __$CreatedCopyWithImpl;
@useResult
$Res call({
 Order order
});


$OrderCopyWith<$Res> get order;

}
/// @nodoc
class __$CreatedCopyWithImpl<$Res>
    implements _$CreatedCopyWith<$Res> {
  __$CreatedCopyWithImpl(this._self, this._then);

  final _Created _self;
  final $Res Function(_Created) _then;

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? order = null,}) {
  return _then(_Created(
null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as Order,
  ));
}

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res> get order {
  
  return $OrderCopyWith<$Res>(_self.order, (value) {
    return _then(_self.copyWith(order: value));
  });
}
}

/// @nodoc


class _CommentAdded implements OrdersState {
  const _CommentAdded(this.ticketId);
  

 final  int ticketId;

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommentAddedCopyWith<_CommentAdded> get copyWith => __$CommentAddedCopyWithImpl<_CommentAdded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommentAdded&&(identical(other.ticketId, ticketId) || other.ticketId == ticketId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ticketId);
}

@override
String toString() {
    return 'OrdersState.commentAdded(ticketId: $ticketId)';
}


}

/// @nodoc
abstract mixin class _$CommentAddedCopyWith<$Res> implements $OrdersStateCopyWith<$Res> {
  factory _$CommentAddedCopyWith(_CommentAdded value, $Res Function(_CommentAdded) _then) = __$CommentAddedCopyWithImpl;
@useResult
$Res call({
 int ticketId
});




}
/// @nodoc
class __$CommentAddedCopyWithImpl<$Res>
    implements _$CommentAddedCopyWith<$Res> {
  __$CommentAddedCopyWithImpl(this._self, this._then);

  final _CommentAdded _self;
  final $Res Function(_CommentAdded) _then;

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ticketId = null,}) {
  return _then(_CommentAdded(
null == ticketId ? _self.ticketId : ticketId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _Error implements OrdersState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of OrdersState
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
    return 'OrdersState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $OrdersStateCopyWith<$Res> {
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

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
