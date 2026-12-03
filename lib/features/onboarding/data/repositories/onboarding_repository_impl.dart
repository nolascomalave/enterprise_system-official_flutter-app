import 'package:dio/dio.dart';

import '../../../../core/network/api_exception.dart';
import '../../domain/entities/registered_tenant.dart';
import '../../domain/errors/onboarding_conflict_exception.dart';
import '../../domain/repositories/onboarding_repository.dart';
import '../dto/onboarding_dto.dart';

/// Implementación de `POST /onboarding/register`.
class OnboardingRepositoryImpl implements OnboardingRepository {
  OnboardingRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  Future<RegisteredTenant> registerTenant(RegisterTenantParams params) async {
    final request = RegisterTenantRequestDto(
      companyName: params.companyName,
      taxId: params.taxId,
      slug: params.slug,
      adminFirstName: params.adminFirstName,
      adminLastName: params.adminLastName,
      adminEmail: params.adminEmail,
      adminPassword: params.adminPassword,
    );

    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/onboarding/register',
        data: request.toJson(),
      );
      final data = response.data?['data'];
      if (data is! Map) {
        throw const ApiException(
          'Respuesta de registro inválida del servidor.',
        );
      }
      return RegisterTenantResponseDto.fromJson(Map<String, dynamic>.from(data))
          .toEntity();
    } on DioException catch (error) {
      if (error.response?.statusCode == 409) {
        final body = error.response?.data;
        throw OnboardingConflictException(
          field: _conflictField(body),
          message: _conflictMessage(body),
          details: _conflictDetails(body),
        );
      }
      throw _toApiException(error);
    }
  }

  OnboardingConflictField? _conflictField(Object? body) {
    if (body is! Map) return null;
    final text =
        '${body['code'] ?? ''} ${body['error'] ?? ''} ${body['message'] ?? ''}'
            .toLowerCase();
    if (text.contains('email')) return OnboardingConflictField.email;
    if (text.contains('slug') || text.contains('tenant')) {
      return OnboardingConflictField.slug;
    }
    return null;
  }

  String? _conflictMessage(Object? body) {
    if (body is! Map) return null;
    final message = body['error'] ?? body['message'];
    return message is String && message.isNotEmpty ? message : null;
  }

  Map<String, String> _conflictDetails(Object? body) {
    if (body is! Map) return const {};
    final raw = body['details'] ?? body['errors'];
    if (raw is! Map) return const {};
    return {
      for (final entry in raw.entries)
        if (entry.value is String && (entry.value as String).isNotEmpty)
          entry.key.toString(): entry.value as String,
    };
  }

  ApiException _toApiException(DioException error) {
    final wrapped = error.error;
    if (wrapped is ApiException) return wrapped;
    return ApiException.fromDio(error);
  }
}
