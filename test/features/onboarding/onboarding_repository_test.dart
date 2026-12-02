import 'package:dio/dio.dart';
import 'package:enterprise_app/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:enterprise_app/features/onboarding/domain/errors/onboarding_conflict_exception.dart';
import 'package:enterprise_app/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/mock_dio.dart';

void main() {
  late MockAdapter adapter;

  Dio buildDio() =>
      Dio(BaseOptions(baseUrl: 'http://test.local/api/v1'))
        ..httpClientAdapter = adapter;

  const params = RegisterTenantParams(
    companyName: 'Acme Corporation',
    taxId: 'B12345678',
    slug: 'acme-corporation',
    adminFirstName: 'Ana',
    adminLastName: 'García',
    adminEmail: 'ana@acme.com',
    adminPassword: 'supersecret',
  );

  test(
    'POST /onboarding/register envía snake_case y mapea la respuesta',
    () async {
      adapter = MockAdapter((options, body) async {
        expect(options.method, 'POST');
        expect(options.path, '/onboarding/register');
        return jsonResponse({
          'data': {
            'tenant_id': 't1',
            'slug': 'acme-corporation',
            'admin_party_id': 'p1',
            'organization_party_id': 'p2',
          },
        }, statusCode: 201);
      });

      final repository = OnboardingRepositoryImpl(buildDio());
      final result = await repository.registerTenant(params);

      expect(result.tenantId, 't1');
      expect(result.slug, 'acme-corporation');
      expect(result.adminPartyId, 'p1');
      expect(result.organizationPartyId, 'p2');

      final sent = adapter.lastBody!;
      expect(sent, contains('"company_name":"Acme Corporation"'));
      expect(sent, contains('"tax_id":"B12345678"'));
      expect(sent, contains('"slug":"acme-corporation"'));
      expect(sent, contains('"admin_first_name":"Ana"'));
      expect(sent, contains('"admin_last_name":"García"'));
      expect(sent, contains('"admin_email":"ana@acme.com"'));
      expect(sent, contains('"admin_password":"supersecret"'));
    },
  );

  test('un 409 con slug en el código se mapea a conflicto de slug', () async {
    adapter = MockAdapter((options, body) async {
      return jsonResponse({
        'error': 'tenant_slug_taken',
        'code': 'tenant_slug_taken',
      }, statusCode: 409);
    });

    final repository = OnboardingRepositoryImpl(buildDio());

    expect(
      () => repository.registerTenant(params),
      throwsA(
        isA<OnboardingConflictException>().having(
          (error) => error.field,
          'field',
          OnboardingConflictField.slug,
        ),
      ),
    );
  });
}
