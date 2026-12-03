/// Validadores estándar para formularios Flutter.
///
/// Los mensajes son personalizables para respetar la internacionalización.
abstract final class Validators {
  static String? required(String? value, {String message = 'Requerido'}) {
    if (value == null || value.trim().isEmpty) return message;
    return null;
  }

  static String? email(
    String? value, {
    String requiredMessage = 'Requerido',
    String invalidMessage = 'Correo inválido',
  }) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return requiredMessage;
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(text)) {
      return invalidMessage;
    }
    return null;
  }

  static String? minLength(
    String? value,
    int min, {
    String requiredMessage = 'Requerido',
    String? message,
  }) {
    final text = value ?? '';
    if (text.isEmpty) return requiredMessage;
    if (text.length < min) return message ?? 'Mínimo $min caracteres';
    return null;
  }

  static String? uuid(
    String? value, {
    String requiredMessage = 'Requerido',
    String invalidMessage = 'UUID inválido',
  }) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return requiredMessage;
    final match = RegExp(
      r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[1-8][0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12}$',
    ).hasMatch(text);
    return match ? null : invalidMessage;
  }
}
