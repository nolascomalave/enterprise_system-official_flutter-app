import 'package:enterprise_app/core/network/api_exception.dart';

/// Error devuelto por el submit de un formulario.
class FormSubmissionError {
  const FormSubmissionError(this.message, {this.fieldErrors = const {}});

  final String message;
  final Map<String, String> fieldErrors;

  factory FormSubmissionError.from(Object error, String fallback) {
    if (error is ApiException) {
      return FormSubmissionError(error.message, fieldErrors: error.details);
    }
    return FormSubmissionError(fallback);
  }
}
