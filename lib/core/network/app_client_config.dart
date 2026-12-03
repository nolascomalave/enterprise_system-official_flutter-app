/// UUID de la Client Application usada por el RBAC del backend.
///
/// Se configura en build/run:
/// `flutter run --dart-define=APP_CLIENT_ID=<uuid>`
const String appClientId = String.fromEnvironment(
  'APP_CLIENT_ID',
  defaultValue: '',
);

/// Valida el formato UUID (v1–v8) sin depender de paquetes externos.
bool isValidAppClientId(String value) {
  return RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[1-8][0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12}$',
  ).hasMatch(value.trim());
}
