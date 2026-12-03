import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/app_client_config.dart';
import '../network/dio_client.dart';
import 'data/menu_repository.dart';

/// Client application UUID usado por `/rbac/my-menu` y el header global.
final appClientIdProvider = Provider<String>((ref) => appClientId);

final menuRepositoryProvider = FutureProvider<MenuRepository>((ref) async {
  final dio = await ref.watch(dioProvider.future);
  return MenuRepositoryImpl(dio);
});
