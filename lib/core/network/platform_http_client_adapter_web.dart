import 'package:dio/browser.dart';
import 'package:dio/dio.dart';

/// En Flutter Web las cookies HttpOnly las gestiona el navegador. Es
/// imprescindible habilitar `withCredentials` para que el navegador acepte y
/// envíe la cookie de refresh en peticiones cross-origin (58087 → 8080).
void configureHttpClientAdapter(Dio dio) {
  dio.httpClientAdapter = BrowserHttpClientAdapter()..withCredentials = true;
}
