import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../corporate_relationships/presentation/providers/relationships_providers.dart';
import '../../../settings/presentation/providers/security_settings_notifier.dart';
import 'auth_providers.dart';
import 'login_notifier.dart';

part 'logout_notifier.g.dart';

/// Cierra la sesión y limpia los datos de usuario en memoria.
@Riverpod(keepAlive: true)
class LogoutNotifier extends _$LogoutNotifier {
  @override
  Future<void> build() async {}

  Future<void> logout() async {
    state = const AsyncLoading();
    try {
      final useCase = await ref.read(logoutUseCaseProvider.future);
      await useCase();
      _clearSessionCaches();
      state = const AsyncData(null);
    } catch (error, stack) {
      state = AsyncError(error, stack);
      rethrow;
    }
  }

  /// Resetea solo estados locales. Los providers de red son autoDispose y se
  /// destruyen al desmontar el shell; invalidarlos aquí dispararía peticiones
  /// después de `storage.clear()` y produciría 401 en cascada.
  void _clearSessionCaches() {
    ref.invalidate(loginProvider);
    ref.invalidate(securitySettingsProvider);
    ref.invalidate(currentTenantIdProvider);
  }
}
