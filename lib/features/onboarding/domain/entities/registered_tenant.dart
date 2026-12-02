/// Resultado del registro de una empresa y su administrador.
class RegisteredTenant {
  const RegisteredTenant({
    required this.tenantId,
    required this.slug,
    required this.adminPartyId,
    required this.organizationPartyId,
  });

  final String tenantId;
  final String slug;
  final String adminPartyId;
  final String organizationPartyId;
}
