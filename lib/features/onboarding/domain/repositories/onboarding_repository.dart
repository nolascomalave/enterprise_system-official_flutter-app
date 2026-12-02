import '../entities/registered_tenant.dart';

/// Puerto del registro de empresas.
abstract interface class OnboardingRepository {
  /// `POST /onboarding/register`
  Future<RegisteredTenant> registerTenant(RegisterTenantParams params);
}

/// Datos del formulario de registro.
class RegisterTenantParams {
  const RegisterTenantParams({
    required this.companyName,
    required this.taxId,
    required this.slug,
    required this.adminFirstName,
    required this.adminLastName,
    required this.adminEmail,
    required this.adminPassword,
  });

  final String companyName;
  final String taxId;
  final String slug;
  final String adminFirstName;
  final String adminLastName;
  final String adminEmail;
  final String adminPassword;
}
