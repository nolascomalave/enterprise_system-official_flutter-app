import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ProviderScope(
      // Los reintentos automáticos de Riverpod ocultan los errores 4xx y
      // multiplican las peticiones. Cada pantalla ya ofrece "Reintentar".
      retry: (retryCount, error) => null,
      child: const EnterpriseApp(),
    ),
  );
}
