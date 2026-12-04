import 'package:dio/dio.dart';

/// En plataformas nativas el adapter de Dio gestiona las cookies con
/// `dio_cookie_manager`, por lo que no hay nada extra que configurar.
void configureHttpClientAdapter(Dio dio) {}
