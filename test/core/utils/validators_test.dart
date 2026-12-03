import 'package:enterprise_app/core/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('required rechaza vacíos y acepta texto', () {
    expect(Validators.required(null), 'Requerido');
    expect(Validators.required('   '), 'Requerido');
    expect(Validators.required('Acme'), isNull);
  });

  test('email valida formato y requerido', () {
    expect(Validators.email(null), 'Requerido');
    expect(Validators.email('no-es-email'), 'Correo inválido');
    expect(Validators.email('ana@acme.com'), isNull);
  });

  test('minLength valida mínimo', () {
    expect(Validators.minLength(null, 8), 'Requerido');
    expect(Validators.minLength('short', 8), 'Mínimo 8 caracteres');
    expect(Validators.minLength('supersecret', 8), isNull);
  });

  test('uuid valida formato UUID', () {
    expect(Validators.uuid(null), 'Requerido');
    expect(Validators.uuid('tenant-uuid'), 'UUID inválido');
    expect(Validators.uuid('01a23d66-7ada-77f7-ba2c-8c4eb834c938'), isNull);
  });
}
