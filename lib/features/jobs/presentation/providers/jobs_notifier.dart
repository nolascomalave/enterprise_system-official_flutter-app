import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../employees/domain/entities/employee.dart';
import '../../../employees/domain/repositories/employees_repository.dart';
import '../../../employees/presentation/providers/employees_providers.dart';

part 'jobs_notifier.g.dart';

/// Acción de alta de puesto. La lista se refresca en segundo plano.
@riverpod
class CreateJobNotifier extends _$CreateJobNotifier {
  @override
  Future<void> build() async {}

  Future<Job> create(CreateJobParams params) async {
    final link = ref.keepAlive();
    state = const AsyncLoading();
    try {
      final useCase = await ref.read(createJobUseCaseProvider.future);
      final job = await useCase(params);
      ref.invalidate(jobsProvider);
      state = const AsyncData(null);
      return job;
    } catch (error, stack) {
      state = AsyncError(error, stack);
      rethrow;
    } finally {
      link.close();
    }
  }
}
