// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegisterTenantRequestDto _$RegisterTenantRequestDtoFromJson(
  Map<String, dynamic> json,
) => _RegisterTenantRequestDto(
  companyName: json['company_name'] as String,
  taxId: json['tax_id'] as String,
  slug: json['slug'] as String,
  adminFirstName: json['admin_first_name'] as String,
  adminLastName: json['admin_last_name'] as String,
  adminEmail: json['admin_email'] as String,
  adminPassword: json['admin_password'] as String,
);

Map<String, dynamic> _$RegisterTenantRequestDtoToJson(
  _RegisterTenantRequestDto instance,
) => <String, dynamic>{
  'company_name': instance.companyName,
  'tax_id': instance.taxId,
  'slug': instance.slug,
  'admin_first_name': instance.adminFirstName,
  'admin_last_name': instance.adminLastName,
  'admin_email': instance.adminEmail,
  'admin_password': instance.adminPassword,
};

_RegisterTenantResponseDto _$RegisterTenantResponseDtoFromJson(
  Map<String, dynamic> json,
) => _RegisterTenantResponseDto(
  tenantId: json['tenant_id'] as String?,
  slug: json['slug'] as String?,
  adminPartyId: json['admin_party_id'] as String?,
  organizationPartyId: json['organization_party_id'] as String?,
);

Map<String, dynamic> _$RegisterTenantResponseDtoToJson(
  _RegisterTenantResponseDto instance,
) => <String, dynamic>{
  'tenant_id': instance.tenantId,
  'slug': instance.slug,
  'admin_party_id': instance.adminPartyId,
  'organization_party_id': instance.organizationPartyId,
};
