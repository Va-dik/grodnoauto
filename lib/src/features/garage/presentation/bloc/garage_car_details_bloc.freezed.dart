// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'garage_car_details_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GarageCarDetailsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GarageCarDetailsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GarageCarDetailsEvent()';
}


}

/// @nodoc
class $GarageCarDetailsEventCopyWith<$Res>  {
$GarageCarDetailsEventCopyWith(GarageCarDetailsEvent _, $Res Function(GarageCarDetailsEvent) __);
}


/// Adds pattern-matching-related methods to [GarageCarDetailsEvent].
extension GarageCarDetailsEventPatterns on GarageCarDetailsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadCar value)?  loadCar,TResult Function( _LoadServiceHistory value)?  loadServiceHistory,TResult Function( _DownloadServiceHistoryReport value)?  downloadServiceHistoryReport,TResult Function( _UpdateCar value)?  updateCar,TResult Function( _DeleteCar value)?  deleteCar,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadCar() when loadCar != null:
return loadCar(_that);case _LoadServiceHistory() when loadServiceHistory != null:
return loadServiceHistory(_that);case _DownloadServiceHistoryReport() when downloadServiceHistoryReport != null:
return downloadServiceHistoryReport(_that);case _UpdateCar() when updateCar != null:
return updateCar(_that);case _DeleteCar() when deleteCar != null:
return deleteCar(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadCar value)  loadCar,required TResult Function( _LoadServiceHistory value)  loadServiceHistory,required TResult Function( _DownloadServiceHistoryReport value)  downloadServiceHistoryReport,required TResult Function( _UpdateCar value)  updateCar,required TResult Function( _DeleteCar value)  deleteCar,}){
final _that = this;
switch (_that) {
case _LoadCar():
return loadCar(_that);case _LoadServiceHistory():
return loadServiceHistory(_that);case _DownloadServiceHistoryReport():
return downloadServiceHistoryReport(_that);case _UpdateCar():
return updateCar(_that);case _DeleteCar():
return deleteCar(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadCar value)?  loadCar,TResult? Function( _LoadServiceHistory value)?  loadServiceHistory,TResult? Function( _DownloadServiceHistoryReport value)?  downloadServiceHistoryReport,TResult? Function( _UpdateCar value)?  updateCar,TResult? Function( _DeleteCar value)?  deleteCar,}){
final _that = this;
switch (_that) {
case _LoadCar() when loadCar != null:
return loadCar(_that);case _LoadServiceHistory() when loadServiceHistory != null:
return loadServiceHistory(_that);case _DownloadServiceHistoryReport() when downloadServiceHistoryReport != null:
return downloadServiceHistoryReport(_that);case _UpdateCar() when updateCar != null:
return updateCar(_that);case _DeleteCar() when deleteCar != null:
return deleteCar(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int id)?  loadCar,TResult Function()?  loadServiceHistory,TResult Function( String file)?  downloadServiceHistoryReport,TResult Function( GarageCarUpdateInput input)?  updateCar,TResult Function( int id)?  deleteCar,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadCar() when loadCar != null:
return loadCar(_that.id);case _LoadServiceHistory() when loadServiceHistory != null:
return loadServiceHistory();case _DownloadServiceHistoryReport() when downloadServiceHistoryReport != null:
return downloadServiceHistoryReport(_that.file);case _UpdateCar() when updateCar != null:
return updateCar(_that.input);case _DeleteCar() when deleteCar != null:
return deleteCar(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int id)  loadCar,required TResult Function()  loadServiceHistory,required TResult Function( String file)  downloadServiceHistoryReport,required TResult Function( GarageCarUpdateInput input)  updateCar,required TResult Function( int id)  deleteCar,}) {final _that = this;
switch (_that) {
case _LoadCar():
return loadCar(_that.id);case _LoadServiceHistory():
return loadServiceHistory();case _DownloadServiceHistoryReport():
return downloadServiceHistoryReport(_that.file);case _UpdateCar():
return updateCar(_that.input);case _DeleteCar():
return deleteCar(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int id)?  loadCar,TResult? Function()?  loadServiceHistory,TResult? Function( String file)?  downloadServiceHistoryReport,TResult? Function( GarageCarUpdateInput input)?  updateCar,TResult? Function( int id)?  deleteCar,}) {final _that = this;
switch (_that) {
case _LoadCar() when loadCar != null:
return loadCar(_that.id);case _LoadServiceHistory() when loadServiceHistory != null:
return loadServiceHistory();case _DownloadServiceHistoryReport() when downloadServiceHistoryReport != null:
return downloadServiceHistoryReport(_that.file);case _UpdateCar() when updateCar != null:
return updateCar(_that.input);case _DeleteCar() when deleteCar != null:
return deleteCar(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _LoadCar implements GarageCarDetailsEvent {
  const _LoadCar(this.id);
  

 final  int id;

/// Create a copy of GarageCarDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadCarCopyWith<_LoadCar> get copyWith => __$LoadCarCopyWithImpl<_LoadCar>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadCar&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'GarageCarDetailsEvent.loadCar(id: $id)';
}


}

/// @nodoc
abstract mixin class _$LoadCarCopyWith<$Res> implements $GarageCarDetailsEventCopyWith<$Res> {
  factory _$LoadCarCopyWith(_LoadCar value, $Res Function(_LoadCar) _then) = __$LoadCarCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class __$LoadCarCopyWithImpl<$Res>
    implements _$LoadCarCopyWith<$Res> {
  __$LoadCarCopyWithImpl(this._self, this._then);

  final _LoadCar _self;
  final $Res Function(_LoadCar) _then;

/// Create a copy of GarageCarDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_LoadCar(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _LoadServiceHistory implements GarageCarDetailsEvent {
  const _LoadServiceHistory();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadServiceHistory);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GarageCarDetailsEvent.loadServiceHistory()';
}


}




/// @nodoc


class _DownloadServiceHistoryReport implements GarageCarDetailsEvent {
  const _DownloadServiceHistoryReport(this.file);
  

 final  String file;

/// Create a copy of GarageCarDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadServiceHistoryReportCopyWith<_DownloadServiceHistoryReport> get copyWith => __$DownloadServiceHistoryReportCopyWithImpl<_DownloadServiceHistoryReport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadServiceHistoryReport&&(identical(other.file, file) || other.file == file));
}


@override
int get hashCode {
    return Object.hash(runtimeType,file);
}

@override
String toString() {
    return 'GarageCarDetailsEvent.downloadServiceHistoryReport(file: $file)';
}


}

/// @nodoc
abstract mixin class _$DownloadServiceHistoryReportCopyWith<$Res> implements $GarageCarDetailsEventCopyWith<$Res> {
  factory _$DownloadServiceHistoryReportCopyWith(_DownloadServiceHistoryReport value, $Res Function(_DownloadServiceHistoryReport) _then) = __$DownloadServiceHistoryReportCopyWithImpl;
@useResult
$Res call({
 String file
});




}
/// @nodoc
class __$DownloadServiceHistoryReportCopyWithImpl<$Res>
    implements _$DownloadServiceHistoryReportCopyWith<$Res> {
  __$DownloadServiceHistoryReportCopyWithImpl(this._self, this._then);

  final _DownloadServiceHistoryReport _self;
  final $Res Function(_DownloadServiceHistoryReport) _then;

/// Create a copy of GarageCarDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? file = null,}) {
  return _then(_DownloadServiceHistoryReport(
null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateCar implements GarageCarDetailsEvent {
  const _UpdateCar(this.input);
  

 final  GarageCarUpdateInput input;

/// Create a copy of GarageCarDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateCarCopyWith<_UpdateCar> get copyWith => __$UpdateCarCopyWithImpl<_UpdateCar>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateCar&&(identical(other.input, input) || other.input == input));
}


@override
int get hashCode {
    return Object.hash(runtimeType,input);
}

@override
String toString() {
    return 'GarageCarDetailsEvent.updateCar(input: $input)';
}


}

/// @nodoc
abstract mixin class _$UpdateCarCopyWith<$Res> implements $GarageCarDetailsEventCopyWith<$Res> {
  factory _$UpdateCarCopyWith(_UpdateCar value, $Res Function(_UpdateCar) _then) = __$UpdateCarCopyWithImpl;
@useResult
$Res call({
 GarageCarUpdateInput input
});


$GarageCarUpdateInputCopyWith<$Res> get input;

}
/// @nodoc
class __$UpdateCarCopyWithImpl<$Res>
    implements _$UpdateCarCopyWith<$Res> {
  __$UpdateCarCopyWithImpl(this._self, this._then);

  final _UpdateCar _self;
  final $Res Function(_UpdateCar) _then;

/// Create a copy of GarageCarDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? input = null,}) {
  return _then(_UpdateCar(
null == input ? _self.input : input // ignore: cast_nullable_to_non_nullable
as GarageCarUpdateInput,
  ));
}

/// Create a copy of GarageCarDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GarageCarUpdateInputCopyWith<$Res> get input {
  
  return $GarageCarUpdateInputCopyWith<$Res>(_self.input, (value) {
    return _then(_self.copyWith(input: value));
  });
}
}

/// @nodoc


class _DeleteCar implements GarageCarDetailsEvent {
  const _DeleteCar(this.id);
  

 final  int id;

/// Create a copy of GarageCarDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteCarCopyWith<_DeleteCar> get copyWith => __$DeleteCarCopyWithImpl<_DeleteCar>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteCar&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'GarageCarDetailsEvent.deleteCar(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeleteCarCopyWith<$Res> implements $GarageCarDetailsEventCopyWith<$Res> {
  factory _$DeleteCarCopyWith(_DeleteCar value, $Res Function(_DeleteCar) _then) = __$DeleteCarCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class __$DeleteCarCopyWithImpl<$Res>
    implements _$DeleteCarCopyWith<$Res> {
  __$DeleteCarCopyWithImpl(this._self, this._then);

  final _DeleteCar _self;
  final $Res Function(_DeleteCar) _then;

/// Create a copy of GarageCarDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeleteCar(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$GarageCarDetailsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GarageCarDetailsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GarageCarDetailsState()';
}


}

/// @nodoc
class $GarageCarDetailsStateCopyWith<$Res>  {
$GarageCarDetailsStateCopyWith(GarageCarDetailsState _, $Res Function(GarageCarDetailsState) __);
}


/// Adds pattern-matching-related methods to [GarageCarDetailsState].
extension GarageCarDetailsStatePatterns on GarageCarDetailsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Error value)?  error,TResult Function( _Loaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Error() when error != null:
return error(_that);case _Loaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Error value)  error,required TResult Function( _Loaded value)  loaded,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Error():
return error(_that);case _Loaded():
return loaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Error value)?  error,TResult? Function( _Loaded value)?  loaded,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Error() when error != null:
return error(_that);case _Loaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( String message)?  error,TResult Function( GarageCar car,  String? message,  bool isBusy,  bool isDeleted,  List<ServiceHistoryEntry> serviceHistory,  bool isServiceHistoryLoading,  String? serviceHistoryError,  String? downloadingServiceReport,  double? serviceReportDownloadProgress)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Error() when error != null:
return error(_that.message);case _Loaded() when loaded != null:
return loaded(_that.car,_that.message,_that.isBusy,_that.isDeleted,_that.serviceHistory,_that.isServiceHistoryLoading,_that.serviceHistoryError,_that.downloadingServiceReport,_that.serviceReportDownloadProgress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( String message)  error,required TResult Function( GarageCar car,  String? message,  bool isBusy,  bool isDeleted,  List<ServiceHistoryEntry> serviceHistory,  bool isServiceHistoryLoading,  String? serviceHistoryError,  String? downloadingServiceReport,  double? serviceReportDownloadProgress)  loaded,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Error():
return error(_that.message);case _Loaded():
return loaded(_that.car,_that.message,_that.isBusy,_that.isDeleted,_that.serviceHistory,_that.isServiceHistoryLoading,_that.serviceHistoryError,_that.downloadingServiceReport,_that.serviceReportDownloadProgress);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( String message)?  error,TResult? Function( GarageCar car,  String? message,  bool isBusy,  bool isDeleted,  List<ServiceHistoryEntry> serviceHistory,  bool isServiceHistoryLoading,  String? serviceHistoryError,  String? downloadingServiceReport,  double? serviceReportDownloadProgress)?  loaded,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Error() when error != null:
return error(_that.message);case _Loaded() when loaded != null:
return loaded(_that.car,_that.message,_that.isBusy,_that.isDeleted,_that.serviceHistory,_that.isServiceHistoryLoading,_that.serviceHistoryError,_that.downloadingServiceReport,_that.serviceReportDownloadProgress);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements GarageCarDetailsState {
  const _Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GarageCarDetailsState.initial()';
}


}




/// @nodoc


class _Loading implements GarageCarDetailsState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GarageCarDetailsState.loading()';
}


}




/// @nodoc


class _Error implements GarageCarDetailsState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of GarageCarDetailsState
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
    return 'GarageCarDetailsState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $GarageCarDetailsStateCopyWith<$Res> {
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

/// Create a copy of GarageCarDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Loaded implements GarageCarDetailsState {
  const _Loaded(this.car, {this.message, this.isBusy = false, this.isDeleted = false,  List<ServiceHistoryEntry> serviceHistory = const [], this.isServiceHistoryLoading = false, this.serviceHistoryError, this.downloadingServiceReport, this.serviceReportDownloadProgress}): _serviceHistory = serviceHistory;
  

 final  GarageCar car;
 final  String? message;
@JsonKey() final  bool isBusy;
@JsonKey() final  bool isDeleted;
 final  List<ServiceHistoryEntry> _serviceHistory;
@JsonKey() List<ServiceHistoryEntry> get serviceHistory {
  if (_serviceHistory is EqualUnmodifiableListView) return _serviceHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_serviceHistory);
}

@JsonKey() final  bool isServiceHistoryLoading;
 final  String? serviceHistoryError;
 final  String? downloadingServiceReport;
 final  double? serviceReportDownloadProgress;

/// Create a copy of GarageCarDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&(identical(other.car, car) || other.car == car)&&(identical(other.message, message) || other.message == message)&&(identical(other.isBusy, isBusy) || other.isBusy == isBusy)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&const DeepCollectionEquality().equals(other.serviceHistory, _serviceHistory)&&(identical(other.isServiceHistoryLoading, isServiceHistoryLoading) || other.isServiceHistoryLoading == isServiceHistoryLoading)&&(identical(other.serviceHistoryError, serviceHistoryError) || other.serviceHistoryError == serviceHistoryError)&&(identical(other.downloadingServiceReport, downloadingServiceReport) || other.downloadingServiceReport == downloadingServiceReport)&&(identical(other.serviceReportDownloadProgress, serviceReportDownloadProgress) || other.serviceReportDownloadProgress == serviceReportDownloadProgress));
}


@override
int get hashCode {
    return Object.hash(runtimeType,car,message,isBusy,isDeleted,const DeepCollectionEquality().hash(_serviceHistory),isServiceHistoryLoading,serviceHistoryError,downloadingServiceReport,serviceReportDownloadProgress);
}

@override
String toString() {
    return 'GarageCarDetailsState.loaded(car: $car, message: $message, isBusy: $isBusy, isDeleted: $isDeleted, serviceHistory: $serviceHistory, isServiceHistoryLoading: $isServiceHistoryLoading, serviceHistoryError: $serviceHistoryError, downloadingServiceReport: $downloadingServiceReport, serviceReportDownloadProgress: $serviceReportDownloadProgress)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $GarageCarDetailsStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@useResult
$Res call({
 GarageCar car, String? message, bool isBusy, bool isDeleted, List<ServiceHistoryEntry> serviceHistory, bool isServiceHistoryLoading, String? serviceHistoryError, String? downloadingServiceReport, double? serviceReportDownloadProgress
});


$GarageCarCopyWith<$Res> get car;

}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of GarageCarDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? car = null,Object? message = freezed,Object? isBusy = null,Object? isDeleted = null,Object? serviceHistory = null,Object? isServiceHistoryLoading = null,Object? serviceHistoryError = freezed,Object? downloadingServiceReport = freezed,Object? serviceReportDownloadProgress = freezed,}) {
  return _then(_Loaded(
null == car ? _self.car : car // ignore: cast_nullable_to_non_nullable
as GarageCar,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,isBusy: null == isBusy ? _self.isBusy : isBusy // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,serviceHistory: null == serviceHistory ? _self._serviceHistory : serviceHistory // ignore: cast_nullable_to_non_nullable
as List<ServiceHistoryEntry>,isServiceHistoryLoading: null == isServiceHistoryLoading ? _self.isServiceHistoryLoading : isServiceHistoryLoading // ignore: cast_nullable_to_non_nullable
as bool,serviceHistoryError: freezed == serviceHistoryError ? _self.serviceHistoryError : serviceHistoryError // ignore: cast_nullable_to_non_nullable
as String?,downloadingServiceReport: freezed == downloadingServiceReport ? _self.downloadingServiceReport : downloadingServiceReport // ignore: cast_nullable_to_non_nullable
as String?,serviceReportDownloadProgress: freezed == serviceReportDownloadProgress ? _self.serviceReportDownloadProgress : serviceReportDownloadProgress // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of GarageCarDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GarageCarCopyWith<$Res> get car {
  
  return $GarageCarCopyWith<$Res>(_self.car, (value) {
    return _then(_self.copyWith(car: value));
  });
}
}

// dart format on
