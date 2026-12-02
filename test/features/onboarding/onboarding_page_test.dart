import 'package:enterprise_app/core/i18n/app_localizations_delegates.dart';
import 'package:enterprise_app/features/onboarding/domain/entities/registered_tenant.dart';
import 'package:enterprise_app/features/onboarding/domain/errors/onboarding_conflict_exception.dart';
import 'package:enterprise_app/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:enterprise_app/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:enterprise_app/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class FakeOnboardingRepository implements OnboardingRepository {
  FakeOnboardingRepository({this.error});

  final Object? error;
  RegisterTenantParams? captured;

  @override
  Future<RegisteredTenant> registerTenant(RegisterTenantParams params) async {
    captured = params;
    if (error != null) throw error!;
    return RegisteredTenant(
      tenantId: 't1',
      slug: params.slug,
      adminPartyId: 'p1',
      organizationPartyId: 'p2',
    );
  }
}

Widget buildApp(FakeOnboardingRepository repository) {
  final router = GoRouter(
    initialLocation: '/register',
    routes: [
      GoRoute(path: '/register', builder: (_, _) => const OnboardingPage()),
      GoRoute(
        path: '/login',
        builder: (_, _) => const Scaffold(body: Text('LOGIN')),
      ),
    ],
  );

  return ProviderScope(
    overrides: [
      onboardingRepositoryProvider.overrideWith((ref) async => repository),
    ],
    child: MaterialApp.router(
      locale: const Locale('es'),
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: appSupportedLocales,
      theme: ThemeData.dark(useMaterial3: true)
          .copyWith(splashFactory: InkRipple.splashFactory),
      routerConfig: router,
    ),
  );
}

Finder input(Key key) =>
    find.descendant(of: find.byKey(key), matching: find.byType(TextFormField));

Future<void> fillForm(WidgetTester tester) async {
  await tester.enterText(input(const Key('company_name')), 'Acme Corporation');
  await tester.enterText(input(const Key('tax_id')), 'B12345678');
  await tester.enterText(input(const Key('admin_first_name')), 'Ana');
  await tester.enterText(input(const Key('admin_last_name')), 'García');
  await tester.enterText(input(const Key('admin_email')), 'ana@acme.com');
  await tester.enterText(input(const Key('admin_password')), 'supersecret');
  await tester.enterText(
    input(const Key('admin_password_confirm')),
    'supersecret',
  );
}

void main() {
  testWidgets('envía el payload, muestra éxito y navega al login', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final repository = FakeOnboardingRepository();
    await tester.pumpWidget(buildApp(repository));
    await tester.pumpAndSettle();

    await fillForm(tester);
    await tester.tap(find.byKey(const Key('register_submit')));
    await tester.pumpAndSettle();

    expect(repository.captured, isNotNull);
    expect(repository.captured!.companyName, 'Acme Corporation');
    expect(repository.captured!.slug, 'acme-corporation');
    expect(repository.captured!.adminEmail, 'ana@acme.com');
    expect(repository.captured!.adminPassword, 'supersecret');
    expect(repository.captured!.taxId, 'B12345678');

    expect(find.text('¡Empresa registrada!'), findsOneWidget);
    expect(find.textContaining('acme-corporation'), findsWidgets);

    await tester.tap(find.byKey(const Key('onboarding_go_login')));
    await tester.pumpAndSettle();
    expect(find.text('LOGIN'), findsOneWidget);
  });

  testWidgets('muestra el error de conflicto bajo el email', (tester) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final repository = FakeOnboardingRepository(
      error: const OnboardingConflictException(
        field: OnboardingConflictField.email,
      ),
    );
    await tester.pumpWidget(buildApp(repository));
    await tester.pumpAndSettle();

    await fillForm(tester);
    await tester.tap(find.byKey(const Key('register_submit')));
    await tester.pumpAndSettle();

    expect(find.text('Este correo ya está registrado.'), findsOneWidget);
    expect(find.text('LOGIN'), findsNothing);
  });
}
