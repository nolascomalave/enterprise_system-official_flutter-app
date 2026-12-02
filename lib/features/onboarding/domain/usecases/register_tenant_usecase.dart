import '../entities/registered_tenant.dart';
import '../repositories/onboarding_repository.dart';

/// Caso de uso: registrar una empresa y su administrador.
class RegisterTenantUseCase {
  const RegisterTenantUseCase(this._repository);

  final OnboardingRepository _repository;

  Future<RegisteredTenant> call(RegisterTenantParams params) =>
      _repository.registerTenant(params);
}
