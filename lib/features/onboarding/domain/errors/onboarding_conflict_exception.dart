/// Campo que provocó el conflicto 409, cuando el backend lo identifica.
enum OnboardingConflictField { slug, email }

/// El slug o el correo del administrador ya existen (HTTP 409).
class OnboardingConflictException implements Exception {
  const OnboardingConflictException({
    this.field,
    this.message,
    this.details = const {},
  });

  final OnboardingConflictField? field;
  final String? message;
  final Map<String, String> details;

  @override
  String toString() => 'OnboardingConflictException($field): $message';
}
