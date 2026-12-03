import 'package:dio/dio.dart';
import 'package:enterprise_app/core/network/api_exception.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ApiException.fromDio conserva el mapa de details', () {
    final request = RequestOptions(path: '/auth/login');
    final exception = DioException(
      requestOptions: request,
      response: Response<Map<String, dynamic>>(
        requestOptions: request,
        statusCode: 400,
        data: {
          'error': 'Datos inválidos',
          'code': 'validation_failed',
          'details': {'email': 'formato inválido', 'password': 'es requerido'},
        },
      ),
      type: DioExceptionType.badResponse,
    );

    final apiException = ApiException.fromDio(exception);

    expect(apiException.message, 'Datos inválidos');
    expect(apiException.statusCode, 400);
    expect(apiException.details['email'], 'formato inválido');
    expect(apiException.details['password'], 'es requerido');
  });
}
