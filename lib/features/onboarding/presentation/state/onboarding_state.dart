import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/registered_tenant.dart';
import '../../domain/errors/onboarding_conflict_exception.dart';

part 'onboarding_state.freezed.dart';

@freezed
sealed class OnboardingState with _$OnboardingState {
  const factory OnboardingState.initial() = OnboardingInitial;

  const factory OnboardingState.loading() = OnboardingLoading;

  const factory OnboardingState.success(RegisteredTenant result) =
      OnboardingSuccess;

  const factory OnboardingState.error({
    String? message,
    OnboardingConflictField? conflictField,
    @Default(false) bool conflict,
    @Default(<String, String>{}) Map<String, String> fieldErrors,
  }) = OnboardingError;
}
