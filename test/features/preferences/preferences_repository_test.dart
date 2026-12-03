import 'package:dio/dio.dart';
import 'package:enterprise_app/core/network/interceptors.dart';
import 'package:enterprise_app/core/network/secure_storage_service.dart';
import 'package:enterprise_app/features/preferences/data/repositories/preferences_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/mock_dio.dart';

class _FakeStorage extends SecureStorageService {
  @override
  Future<String?> readAccessToken() async => 'token';
}

const clientId = '01a23d66-7ada-77f7-ba2c-8c4eb834c938';

void main() {
  late MockAdapter adapter;

  Dio buildDio() => Dio(BaseOptions(baseUrl: 'http://test.local/api/v1'))
    ..httpClientAdapter = adapter
    ..interceptors.add(AuthInterceptor(_FakeStorage(), appClientId: clientId));

  test(
    'GET envía X-App-Client-ID y parsea el envelope de preferencias',
    () async {
      adapter = MockAdapter((options, body) async {
        expect(options.path, '/users/me/preferences');
        expect(options.method, 'GET');
        expect(options.headers['X-App-Client-ID'], clientId);
        return jsonResponse({
          'data': {
            'preferences': {'theme': 'dark', 'locale': 'en'},
          },
        });
      });

      final repository = PreferencesRepositoryImpl(buildDio());
      final prefs = await repository.fetch();

      expect(prefs.theme.apiValue, 'dark');
      expect(prefs.localeCode, 'en');
    },
  );

  test(
    'PUT envía {preferences: {...}} con el header y conserva el mapa',
    () async {
      adapter = MockAdapter((options, body) async {
        expect(options.path, '/users/me/preferences');
        expect(options.method, 'PUT');
        expect(options.headers['X-App-Client-ID'], clientId);
        return ResponseBody.fromString('', 204);
      });

      final repository = PreferencesRepositoryImpl(buildDio());
      final prefs = await repository.update({'theme': 'light', 'locale': 'es'});

      expect(adapter.lastBody, contains('"preferences"'));
      expect(adapter.lastBody, contains('"theme":"light"'));
      expect(adapter.lastBody, contains('"locale":"es"'));
      // 204 → se aplica lo enviado.
      expect(prefs.theme.apiValue, 'light');
      expect(prefs.localeCode, 'es');
    },
  );
}
