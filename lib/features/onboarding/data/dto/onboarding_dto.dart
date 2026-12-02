import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/registered_tenant.dart';

part 'onboarding_dto.freezed.dart';
part 'onboarding_dto.g.dart';

@freezed
abstract class RegisterTenantRequestDto with _$RegisterTenantRequestDto {
  const factory RegisterTenantRequestDto({
    @JsonKey(name: 'company_name') required String companyName,
    @JsonKey(name: 'tax_id') required String taxId,
    required String slug,
    @JsonKey(name: 'admin_first_name') required String adminFirstName,
    @JsonKey(name: 'admin_last_name') required String adminLastName,
    @JsonKey(name: 'admin_email') required String adminEmail,
    @JsonKey(name: 'admin_password') required String adminPassword,
  }) = _RegisterTenantRequestDto;

  factory RegisterTenantRequestDto.fromJson(Map<String, dynamic> json) =>
      _$RegisterTenantRequestDtoFromJson(json);
}

@freezed
abstract class RegisterTenantResponseDto with _$RegisterTenantResponseDto {
  const factory RegisterTenantResponseDto({
    @JsonKey(name: 'tenant_id') String? tenantId,
    String? slug,
    @JsonKey(name: 'admin_party_id') String? adminPartyId,
    @JsonKey(name: 'organization_party_id') String? organizationPartyId,
  }) = _RegisterTenantResponseDto;

  factory RegisterTenantResponseDto.fromJson(Map<String, dynamic> json) =>
      _$RegisterTenantResponseDtoFromJson(json);
}

extension RegisterTenantResponseDtoMapper on RegisterTenantResponseDto {
  RegisteredTenant toEntity() => RegisteredTenant(
    tenantId: tenantId ?? '',
    slug: slug ?? '',
    adminPartyId: adminPartyId ?? '',
    organizationPartyId: organizationPartyId ?? '',
  );
}
