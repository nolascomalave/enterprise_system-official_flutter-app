import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/api_exception.dart';
import '../../domain/errors/onboarding_conflict_exception.dart';
import '../../domain/repositories/onboarding_repository.dart';
import '../state/onboarding_state.dart';
import 'onboarding_providers.dart';

part 'onboarding_notifier.g.dart';

/// Estado del registro de empresa y administrador.
@riverpod
class OnboardingNotifier extends _$OnboardingNotifier {
  @override
  OnboardingState build() => const OnboardingState.initial();

  Future<void> register(RegisterTenantParams params) async {
    if (state is OnboardingLoading) return;
    state = const OnboardingState.loading();
    try {
      final useCase = await ref.read(registerTenantUseCaseProvider.future);
      final result = await useCase(params);
      state = OnboardingState.success(result);
    } on OnboardingConflictException catch (error) {
      state = OnboardingState.error(
        message: error.message,
        conflictField: error.field,
        conflict: true,
        fieldErrors: error.details,
      );
    } on ApiException catch (error) {
      state = OnboardingState.error(
        message: error.message,
        fieldErrors: error.details,
      );
    } catch (_) {
      state = const OnboardingState.error();
    }
  }
}
