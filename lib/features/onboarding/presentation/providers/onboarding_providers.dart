import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_client.dart';
import '../../data/repositories/onboarding_repository_impl.dart';
import '../../domain/repositories/onboarding_repository.dart';
import '../../domain/usecases/register_tenant_usecase.dart';

final onboardingRepositoryProvider = FutureProvider<OnboardingRepository>((
  ref,
) async {
  final dio = await ref.watch(dioProvider.future);
  return OnboardingRepositoryImpl(dio);
});

final registerTenantUseCaseProvider = FutureProvider<RegisterTenantUseCase>((
  ref,
) async {
  final repository = await ref.watch(onboardingRepositoryProvider.future);
  return RegisterTenantUseCase(repository);
});
