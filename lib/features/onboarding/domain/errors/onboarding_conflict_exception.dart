/// Campo que provocó el conflicto 409, cuando el backend lo identifica.
enum OnboardingConflictField { slug, email }

/// El slug o el correo del administrador ya existen (HTTP 409).
class OnboardingConflictException implements Exception {
  const OnboardingConflictException({this.field, this.message});

  final OnboardingConflictField? field;
  final String? message;

  @override
  String toString() => 'OnboardingConflictException($field): $message';
}
