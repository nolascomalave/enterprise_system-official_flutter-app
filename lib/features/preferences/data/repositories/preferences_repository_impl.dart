import 'package:dio/dio.dart';

import '../../../../core/network/api_exception.dart';
import '../../domain/entities/user_preferences.dart';
import '../../domain/repositories/preferences_repository.dart';
import '../dto/user_preferences_dto.dart';

/// Implementación contra la API Go.
///
/// El header `X-App-Client-ID` lo añade `AuthInterceptor` globalmente.
class PreferencesRepositoryImpl implements PreferencesRepository {
  PreferencesRepositoryImpl(this._dio);

  final Dio _dio;

  static const String _path = '/users/me/preferences';

  @override
  Future<UserPreferences> fetch() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(_path);
      return _parse(response.data);
    } on DioException catch (error) {
      throw _toApiException(error);
    }
  }

  @override
  Future<UserPreferences> update(Map<String, dynamic> preferences) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        _path,
        data: UserPreferencesDto(preferences: preferences).toJson(),
      );
      // Si el backend no devuelve body (204), aplicamos lo enviado.
      if (response.data == null) {
        return UserPreferences.fromMap(preferences);
      }
      return _parse(response.data);
    } on DioException catch (error) {
      throw _toApiException(error);
    }
  }

  UserPreferences _parse(Map<String, dynamic>? body) {
    if (body == null) return UserPreferences.defaults;
    final data = body['data'];
    if (data is Map) {
      final raw = data['preferences'];
      if (raw is Map) {
        return UserPreferences.fromMap(Map<String, dynamic>.from(raw));
      }
      return UserPreferences.fromMap(Map<String, dynamic>.from(data));
    }
    // Algunos backends devuelven el mapa directamente.
    if (body['preferences'] is Map) {
      return UserPreferences.fromMap(
        Map<String, dynamic>.from(body['preferences'] as Map),
      );
    }
    return UserPreferences.fromMap(body);
  }

  ApiException _toApiException(DioException error) {
    final wrapped = error.error;
    if (wrapped is ApiException) return wrapped;
    return ApiException.fromDio(error);
  }
}
