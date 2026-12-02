// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RegisterTenantRequestDto {

@JsonKey(name: 'company_name') String get companyName;@JsonKey(name: 'tax_id') String get taxId; String get slug;@JsonKey(name: 'admin_first_name') String get adminFirstName;@JsonKey(name: 'admin_last_name') String get adminLastName;@JsonKey(name: 'admin_email') String get adminEmail;@JsonKey(name: 'admin_password') String get adminPassword;
/// Create a copy of RegisterTenantRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterTenantRequestDtoCopyWith<RegisterTenantRequestDto> get copyWith => _$RegisterTenantRequestDtoCopyWithImpl<RegisterTenantRequestDto>(this as RegisterTenantRequestDto, _$identity);

  /// Serializes this RegisterTenantRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RegisterTenantRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterTenantRequestDto&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.taxId, _this.taxId) || other.taxId == _this.taxId)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.adminFirstName, _this.adminFirstName) || other.adminFirstName == _this.adminFirstName)&&(identical(other.adminLastName, _this.adminLastName) || other.adminLastName == _this.adminLastName)&&(identical(other.adminEmail, _this.adminEmail) || other.adminEmail == _this.adminEmail)&&(identical(other.adminPassword, _this.adminPassword) || other.adminPassword == _this.adminPassword));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RegisterTenantRequestDto;
  return Object.hash(runtimeType,_this.companyName,_this.taxId,_this.slug,_this.adminFirstName,_this.adminLastName,_this.adminEmail,_this.adminPassword);
}

@override
String toString() {
  final _this = this as RegisterTenantRequestDto;
  return 'RegisterTenantRequestDto(companyName: ${_this.companyName}, taxId: ${_this.taxId}, slug: ${_this.slug}, adminFirstName: ${_this.adminFirstName}, adminLastName: ${_this.adminLastName}, adminEmail: ${_this.adminEmail}, adminPassword: ${_this.adminPassword})';
}


}

/// @nodoc
abstract mixin class $RegisterTenantRequestDtoCopyWith<$Res>  {
  factory $RegisterTenantRequestDtoCopyWith(RegisterTenantRequestDto value, $Res Function(RegisterTenantRequestDto) _then) = _$RegisterTenantRequestDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'company_name') String companyName,@JsonKey(name: 'tax_id') String taxId, String slug,@JsonKey(name: 'admin_first_name') String adminFirstName,@JsonKey(name: 'admin_last_name') String adminLastName,@JsonKey(name: 'admin_email') String adminEmail,@JsonKey(name: 'admin_password') String adminPassword
});




}
/// @nodoc
class _$RegisterTenantRequestDtoCopyWithImpl<$Res>
    implements $RegisterTenantRequestDtoCopyWith<$Res> {
  _$RegisterTenantRequestDtoCopyWithImpl(this._self, this._then);

  final RegisterTenantRequestDto _self;
  final $Res Function(RegisterTenantRequestDto) _then;

/// Create a copy of RegisterTenantRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? companyName = null,Object? taxId = null,Object? slug = null,Object? adminFirstName = null,Object? adminLastName = null,Object? adminEmail = null,Object? adminPassword = null,}) {
  return _then(RegisterTenantRequestDto(
companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,taxId: null == taxId ? _self.taxId : taxId // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,adminFirstName: null == adminFirstName ? _self.adminFirstName : adminFirstName // ignore: cast_nullable_to_non_nullable
as String,adminLastName: null == adminLastName ? _self.adminLastName : adminLastName // ignore: cast_nullable_to_non_nullable
as String,adminEmail: null == adminEmail ? _self.adminEmail : adminEmail // ignore: cast_nullable_to_non_nullable
as String,adminPassword: null == adminPassword ? _self.adminPassword : adminPassword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RegisterTenantRequestDto].
extension RegisterTenantRequestDtoPatterns on RegisterTenantRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegisterTenantRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisterTenantRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegisterTenantRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _RegisterTenantRequestDto():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegisterTenantRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _RegisterTenantRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'company_name')  String companyName, @JsonKey(name: 'tax_id')  String taxId,  String slug, @JsonKey(name: 'admin_first_name')  String adminFirstName, @JsonKey(name: 'admin_last_name')  String adminLastName, @JsonKey(name: 'admin_email')  String adminEmail, @JsonKey(name: 'admin_password')  String adminPassword)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegisterTenantRequestDto() when $default != null:
return $default(_that.companyName,_that.taxId,_that.slug,_that.adminFirstName,_that.adminLastName,_that.adminEmail,_that.adminPassword);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'company_name')  String companyName, @JsonKey(name: 'tax_id')  String taxId,  String slug, @JsonKey(name: 'admin_first_name')  String adminFirstName, @JsonKey(name: 'admin_last_name')  String adminLastName, @JsonKey(name: 'admin_email')  String adminEmail, @JsonKey(name: 'admin_password')  String adminPassword)  $default,) {final _that = this;
switch (_that) {
case _RegisterTenantRequestDto():
return $default(_that.companyName,_that.taxId,_that.slug,_that.adminFirstName,_that.adminLastName,_that.adminEmail,_that.adminPassword);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'company_name')  String companyName, @JsonKey(name: 'tax_id')  String taxId,  String slug, @JsonKey(name: 'admin_first_name')  String adminFirstName, @JsonKey(name: 'admin_last_name')  String adminLastName, @JsonKey(name: 'admin_email')  String adminEmail, @JsonKey(name: 'admin_password')  String adminPassword)?  $default,) {final _that = this;
switch (_that) {
case _RegisterTenantRequestDto() when $default != null:
return $default(_that.companyName,_that.taxId,_that.slug,_that.adminFirstName,_that.adminLastName,_that.adminEmail,_that.adminPassword);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegisterTenantRequestDto implements RegisterTenantRequestDto {
  const _RegisterTenantRequestDto({@JsonKey(name: 'company_name') required this.companyName, @JsonKey(name: 'tax_id') required this.taxId, required this.slug, @JsonKey(name: 'admin_first_name') required this.adminFirstName, @JsonKey(name: 'admin_last_name') required this.adminLastName, @JsonKey(name: 'admin_email') required this.adminEmail, @JsonKey(name: 'admin_password') required this.adminPassword});
  factory _RegisterTenantRequestDto.fromJson(Map<String, dynamic> json) => _$RegisterTenantRequestDtoFromJson(json);

@override@JsonKey(name: 'company_name') final  String companyName;
@override@JsonKey(name: 'tax_id') final  String taxId;
@override final  String slug;
@override@JsonKey(name: 'admin_first_name') final  String adminFirstName;
@override@JsonKey(name: 'admin_last_name') final  String adminLastName;
@override@JsonKey(name: 'admin_email') final  String adminEmail;
@override@JsonKey(name: 'admin_password') final  String adminPassword;

/// Create a copy of RegisterTenantRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterTenantRequestDtoCopyWith<_RegisterTenantRequestDto> get copyWith => __$RegisterTenantRequestDtoCopyWithImpl<_RegisterTenantRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegisterTenantRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterTenantRequestDto&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.taxId, taxId) || other.taxId == taxId)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.adminFirstName, adminFirstName) || other.adminFirstName == adminFirstName)&&(identical(other.adminLastName, adminLastName) || other.adminLastName == adminLastName)&&(identical(other.adminEmail, adminEmail) || other.adminEmail == adminEmail)&&(identical(other.adminPassword, adminPassword) || other.adminPassword == adminPassword));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,companyName,taxId,slug,adminFirstName,adminLastName,adminEmail,adminPassword);
}

@override
String toString() {
    return 'RegisterTenantRequestDto(companyName: $companyName, taxId: $taxId, slug: $slug, adminFirstName: $adminFirstName, adminLastName: $adminLastName, adminEmail: $adminEmail, adminPassword: $adminPassword)';
}


}

/// @nodoc
abstract mixin class _$RegisterTenantRequestDtoCopyWith<$Res> implements $RegisterTenantRequestDtoCopyWith<$Res> {
  factory _$RegisterTenantRequestDtoCopyWith(_RegisterTenantRequestDto value, $Res Function(_RegisterTenantRequestDto) _then) = __$RegisterTenantRequestDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'company_name') String companyName,@JsonKey(name: 'tax_id') String taxId, String slug,@JsonKey(name: 'admin_first_name') String adminFirstName,@JsonKey(name: 'admin_last_name') String adminLastName,@JsonKey(name: 'admin_email') String adminEmail,@JsonKey(name: 'admin_password') String adminPassword
});




}
/// @nodoc
class __$RegisterTenantRequestDtoCopyWithImpl<$Res>
    implements _$RegisterTenantRequestDtoCopyWith<$Res> {
  __$RegisterTenantRequestDtoCopyWithImpl(this._self, this._then);

  final _RegisterTenantRequestDto _self;
  final $Res Function(_RegisterTenantRequestDto) _then;

/// Create a copy of RegisterTenantRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? companyName = null,Object? taxId = null,Object? slug = null,Object? adminFirstName = null,Object? adminLastName = null,Object? adminEmail = null,Object? adminPassword = null,}) {
  return _then(_RegisterTenantRequestDto(
companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,taxId: null == taxId ? _self.taxId : taxId // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,adminFirstName: null == adminFirstName ? _self.adminFirstName : adminFirstName // ignore: cast_nullable_to_non_nullable
as String,adminLastName: null == adminLastName ? _self.adminLastName : adminLastName // ignore: cast_nullable_to_non_nullable
as String,adminEmail: null == adminEmail ? _self.adminEmail : adminEmail // ignore: cast_nullable_to_non_nullable
as String,adminPassword: null == adminPassword ? _self.adminPassword : adminPassword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RegisterTenantResponseDto {

@JsonKey(name: 'tenant_id') String? get tenantId; String? get slug;@JsonKey(name: 'admin_party_id') String? get adminPartyId;@JsonKey(name: 'organization_party_id') String? get organizationPartyId;
/// Create a copy of RegisterTenantResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterTenantResponseDtoCopyWith<RegisterTenantResponseDto> get copyWith => _$RegisterTenantResponseDtoCopyWithImpl<RegisterTenantResponseDto>(this as RegisterTenantResponseDto, _$identity);

  /// Serializes this RegisterTenantResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RegisterTenantResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterTenantResponseDto&&(identical(other.tenantId, _this.tenantId) || other.tenantId == _this.tenantId)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.adminPartyId, _this.adminPartyId) || other.adminPartyId == _this.adminPartyId)&&(identical(other.organizationPartyId, _this.organizationPartyId) || other.organizationPartyId == _this.organizationPartyId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RegisterTenantResponseDto;
  return Object.hash(runtimeType,_this.tenantId,_this.slug,_this.adminPartyId,_this.organizationPartyId);
}

@override
String toString() {
  final _this = this as RegisterTenantResponseDto;
  return 'RegisterTenantResponseDto(tenantId: ${_this.tenantId}, slug: ${_this.slug}, adminPartyId: ${_this.adminPartyId}, organizationPartyId: ${_this.organizationPartyId})';
}


}

/// @nodoc
abstract mixin class $RegisterTenantResponseDtoCopyWith<$Res>  {
  factory $RegisterTenantResponseDtoCopyWith(RegisterTenantResponseDto value, $Res Function(RegisterTenantResponseDto) _then) = _$RegisterTenantResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'tenant_id') String? tenantId, String? slug,@JsonKey(name: 'admin_party_id') String? adminPartyId,@JsonKey(name: 'organization_party_id') String? organizationPartyId
});




}
/// @nodoc
class _$RegisterTenantResponseDtoCopyWithImpl<$Res>
    implements $RegisterTenantResponseDtoCopyWith<$Res> {
  _$RegisterTenantResponseDtoCopyWithImpl(this._self, this._then);

  final RegisterTenantResponseDto _self;
  final $Res Function(RegisterTenantResponseDto) _then;

/// Create a copy of RegisterTenantResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tenantId = freezed,Object? slug = freezed,Object? adminPartyId = freezed,Object? organizationPartyId = freezed,}) {
  return _then(RegisterTenantResponseDto(
tenantId: freezed == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,adminPartyId: freezed == adminPartyId ? _self.adminPartyId : adminPartyId // ignore: cast_nullable_to_non_nullable
as String?,organizationPartyId: freezed == organizationPartyId ? _self.organizationPartyId : organizationPartyId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RegisterTenantResponseDto].
extension RegisterTenantResponseDtoPatterns on RegisterTenantResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegisterTenantResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisterTenantResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegisterTenantResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _RegisterTenantResponseDto():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegisterTenantResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _RegisterTenantResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'tenant_id')  String? tenantId,  String? slug, @JsonKey(name: 'admin_party_id')  String? adminPartyId, @JsonKey(name: 'organization_party_id')  String? organizationPartyId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegisterTenantResponseDto() when $default != null:
return $default(_that.tenantId,_that.slug,_that.adminPartyId,_that.organizationPartyId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'tenant_id')  String? tenantId,  String? slug, @JsonKey(name: 'admin_party_id')  String? adminPartyId, @JsonKey(name: 'organization_party_id')  String? organizationPartyId)  $default,) {final _that = this;
switch (_that) {
case _RegisterTenantResponseDto():
return $default(_that.tenantId,_that.slug,_that.adminPartyId,_that.organizationPartyId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'tenant_id')  String? tenantId,  String? slug, @JsonKey(name: 'admin_party_id')  String? adminPartyId, @JsonKey(name: 'organization_party_id')  String? organizationPartyId)?  $default,) {final _that = this;
switch (_that) {
case _RegisterTenantResponseDto() when $default != null:
return $default(_that.tenantId,_that.slug,_that.adminPartyId,_that.organizationPartyId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegisterTenantResponseDto implements RegisterTenantResponseDto {
  const _RegisterTenantResponseDto({@JsonKey(name: 'tenant_id') this.tenantId, this.slug, @JsonKey(name: 'admin_party_id') this.adminPartyId, @JsonKey(name: 'organization_party_id') this.organizationPartyId});
  factory _RegisterTenantResponseDto.fromJson(Map<String, dynamic> json) => _$RegisterTenantResponseDtoFromJson(json);

@override@JsonKey(name: 'tenant_id') final  String? tenantId;
@override final  String? slug;
@override@JsonKey(name: 'admin_party_id') final  String? adminPartyId;
@override@JsonKey(name: 'organization_party_id') final  String? organizationPartyId;

/// Create a copy of RegisterTenantResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterTenantResponseDtoCopyWith<_RegisterTenantResponseDto> get copyWith => __$RegisterTenantResponseDtoCopyWithImpl<_RegisterTenantResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegisterTenantResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterTenantResponseDto&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.adminPartyId, adminPartyId) || other.adminPartyId == adminPartyId)&&(identical(other.organizationPartyId, organizationPartyId) || other.organizationPartyId == organizationPartyId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tenantId,slug,adminPartyId,organizationPartyId);
}

@override
String toString() {
    return 'RegisterTenantResponseDto(tenantId: $tenantId, slug: $slug, adminPartyId: $adminPartyId, organizationPartyId: $organizationPartyId)';
}


}

/// @nodoc
abstract mixin class _$RegisterTenantResponseDtoCopyWith<$Res> implements $RegisterTenantResponseDtoCopyWith<$Res> {
  factory _$RegisterTenantResponseDtoCopyWith(_RegisterTenantResponseDto value, $Res Function(_RegisterTenantResponseDto) _then) = __$RegisterTenantResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'tenant_id') String? tenantId, String? slug,@JsonKey(name: 'admin_party_id') String? adminPartyId,@JsonKey(name: 'organization_party_id') String? organizationPartyId
});




}
/// @nodoc
class __$RegisterTenantResponseDtoCopyWithImpl<$Res>
    implements _$RegisterTenantResponseDtoCopyWith<$Res> {
  __$RegisterTenantResponseDtoCopyWithImpl(this._self, this._then);

  final _RegisterTenantResponseDto _self;
  final $Res Function(_RegisterTenantResponseDto) _then;

/// Create a copy of RegisterTenantResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tenantId = freezed,Object? slug = freezed,Object? adminPartyId = freezed,Object? organizationPartyId = freezed,}) {
  return _then(_RegisterTenantResponseDto(
tenantId: freezed == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String?,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,adminPartyId: freezed == adminPartyId ? _self.adminPartyId : adminPartyId // ignore: cast_nullable_to_non_nullable
as String?,organizationPartyId: freezed == organizationPartyId ? _self.organizationPartyId : organizationPartyId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
