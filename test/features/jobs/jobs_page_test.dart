import 'package:enterprise_app/core/i18n/app_localizations_delegates.dart';
import 'package:enterprise_app/features/employees/domain/entities/employee.dart';
import 'package:enterprise_app/features/employees/domain/repositories/employees_repository.dart';
import 'package:enterprise_app/features/employees/presentation/providers/employees_providers.dart';
import 'package:enterprise_app/features/jobs/presentation/pages/jobs_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class FakeOrgStructureRepository implements OrgStructureRepository {
  @override
  Future<List<Job>> getJobs() async => const [
    Job(id: 'j1', title: 'QA Engineer', code: 'QA-ENG', jobFamilyId: 'f1'),
    Job(
      id: 'j2',
      title: 'Operations Analyst',
      code: 'OPS-ANL',
      jobFamilyId: 'f1',
    ),
  ];

  @override
  Future<List<JobFamily>> getJobFamilies() async => const [
    JobFamily(id: 'f1', name: 'Engineering & Operations', code: 'ENG_OPS'),
  ];

  @override
  Future<Job> createJob(CreateJobParams params) async => Job(
    id: 'j3',
    title: params.title,
    code: params.code,
    jobFamilyId: params.jobFamilyId,
  );

  @override
  Future<List<Department>> getDepartments() async => const [];
}

void main() {
  testWidgets(
    'lista puestos y abre el formulario de alta sin errores de layout',
    (tester) async {
      tester.view.physicalSize = const Size(1440, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            orgStructureRepositoryProvider.overrideWith(
              (ref) async => FakeOrgStructureRepository(),
            ),
          ],
          child: MaterialApp(
            locale: const Locale('es'),
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: appSupportedLocales,
            theme: ThemeData.dark(useMaterial3: true)
                .copyWith(splashFactory: InkRipple.splashFactory),
            home: const Scaffold(body: JobsPage()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('QA Engineer'), findsOneWidget);
      expect(find.text('Operations Analyst'), findsOneWidget);

      await tester.tap(find.text('Nuevo Puesto'));
      await tester.pumpAndSettle();

      expect(find.text('Familia de puestos'), findsOneWidget);
      expect(find.text('Selecciona una familia'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
