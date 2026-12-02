import 'package:enterprise_app/features/onboarding/domain/entities/registered_tenant.dart';
import 'package:enterprise_app/features/onboarding/domain/errors/onboarding_conflict_exception.dart';
import 'package:enterprise_app/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:enterprise_app/features/onboarding/presentation/providers/onboarding_notifier.dart';
import 'package:enterprise_app/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:enterprise_app/features/onboarding/presentation/state/onboarding_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeOnboardingRepository implements OnboardingRepository {
  Object? error;
  RegisterTenantParams? captured;

  @override
  Future<RegisteredTenant> registerTenant(RegisterTenantParams params) async {
    captured = params;
    if (error != null) throw error!;
    return const RegisteredTenant(
      tenantId: 't1',
      slug: 'acme-corporation',
      adminPartyId: 'p1',
      organizationPartyId: 'p2',
    );
  }
}

const params = RegisterTenantParams(
  companyName: 'Acme Corporation',
  taxId: 'B12345678',
  slug: 'acme-corporation',
  adminFirstName: 'Ana',
  adminLastName: 'García',
  adminEmail: 'ana@acme.com',
  adminPassword: 'supersecret',
);

void main() {
  late FakeOnboardingRepository repository;
  late ProviderContainer container;

  setUp(() {
    repository = FakeOnboardingRepository();
    container = ProviderContainer(
      overrides: [
        onboardingRepositoryProvider.overrideWith((ref) async => repository),
      ],
    );
    addTearDown(container.dispose);
  });

  test('registro exitoso guarda el resultado', () async {
    final sub = container.listen(onboardingProvider, (previous, next) {});
    addTearDown(sub.close);

    await container.read(onboardingProvider.notifier).register(params);

    expect(repository.captured?.companyName, 'Acme Corporation');
    expect(repository.captured?.slug, 'acme-corporation');
    final state = container.read(onboardingProvider);
    expect(state, isA<OnboardingSuccess>());
    expect((state as OnboardingSuccess).result.slug, 'acme-corporation');
  });

  test('conflicto 409 guarda el campo afectado', () async {
    repository.error = const OnboardingConflictException(
      field: OnboardingConflictField.email,
      message: 'conflict',
    );
    final sub = container.listen(onboardingProvider, (previous, next) {});
    addTearDown(sub.close);

    await container.read(onboardingProvider.notifier).register(params);

    final state = container.read(onboardingProvider);
    expect(state, isA<OnboardingError>());
    final error = state as OnboardingError;
    expect(error.conflict, isTrue);
    expect(error.conflictField, OnboardingConflictField.email);
  });
}
