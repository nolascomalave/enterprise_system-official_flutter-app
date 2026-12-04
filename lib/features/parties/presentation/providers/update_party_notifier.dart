import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/repositories/parties_repository.dart';
import 'parties_notifier.dart';
import 'parties_providers.dart';
import 'party_detail_notifier.dart';

part 'update_party_notifier.g.dart';

/// Acción de actualización de Party; refresca detalle y lista.
@riverpod
class UpdatePartyNotifier extends _$UpdatePartyNotifier {
  @override
  Future<void> build() async {}

  Future<void> updateParty({
    required String partyId,
    required UpdatePartyParams data,
  }) async {
    // La acción se lanza desde un diálogo con `ref.read`; sin keepAlive el
    // provider autoDispose se destruiría durante el await.
    final link = ref.keepAlive();
    state = const AsyncLoading();
    try {
      final useCase = await ref.read(updatePartyUseCaseProvider.future);
      await useCase(partyId, data);

      // La actualización ya se completó. El detalle y la lista se refrescan
      // en segundo plano; un fallo de refresco no debe reportarse como fallo
      // de la actualización.
      ref.invalidate(partyDetailProvider(partyId));
      ref.invalidate(partiesProvider);

      state = const AsyncData(null);
    } catch (error, stack) {
      state = AsyncError(error, stack);
      rethrow;
    } finally {
      link.close();
    }
  }
}
