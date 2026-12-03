import 'package:enterprise_app/core/i18n/app_localizations_delegates.dart';
import 'package:enterprise_app/core/network/api_exception.dart';
import 'package:enterprise_app/features/auth/domain/entities/auth_result.dart';
import 'package:enterprise_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:enterprise_app/features/auth/presentation/pages/login_page.dart';
import 'package:enterprise_app/features/auth/presentation/providers/auth_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class FakeAuthRepository implements AuthRepository {
  int loginCalls = 0;
  ApiException? error;

  @override
  Future<AuthResult> login({
    required String email,
    required String password,
    required String tenantId,
  }) async {
    loginCalls++;
    if (error != null) throw error!;
    return const AuthResult.requiresTwoFactor('temp');
  }

  @override
  Future<AuthSession> verifyTwoFactor({
    required String tempToken,
    required String code,
  }) => throw UnimplementedError();

  @override
  Future<void> logout() async {}
}

Widget buildApp(FakeAuthRepository repository) {
  return ProviderScope(
    overrides: [authRepositoryProvider.overrideWith((ref) async => repository)],
    child: MaterialApp(
      locale: const Locale('es'),
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: appSupportedLocales,
      theme: ThemeData.dark(useMaterial3: true)
          .copyWith(splashFactory: InkRipple.splashFactory),
      home: const LoginPage(),
    ),
  );
}

void main() {
  testWidgets('no envía la petición si el formulario no es válido', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final repository = FakeAuthRepository();
    await tester.pumpWidget(buildApp(repository));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('login_submit')));
    await tester.pumpAndSettle();

    expect(repository.loginCalls, 0);
    expect(find.text('Requerido'), findsWidgets);
  });

  testWidgets('mapea los details del 400 a los campos', (tester) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final repository = FakeAuthRepository()
      ..error = const ApiException(
        'Datos inválidos',
        statusCode: 400,
        details: {
          'email': 'formato inválido',
          'password': 'es requerido',
          'tenant_id': 'formato inválido',
        },
      );
    await tester.pumpWidget(buildApp(repository));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('login_email')),
      'ana@acme.com',
    );
    await tester.enterText(
      find.byKey(const Key('login_password')),
      'supersecret',
    );
    await tester.enterText(
      find.byKey(const Key('login_tenant')),
      '01a23d66-7ada-77f7-ba2c-8c4eb834c938',
    );
    await tester.tap(find.byKey(const Key('login_submit')));
    await tester.pumpAndSettle();

    expect(repository.loginCalls, 1);
    expect(find.text('formato inválido'), findsNWidgets(2));
    expect(find.text('es requerido'), findsOneWidget);
  });
}
