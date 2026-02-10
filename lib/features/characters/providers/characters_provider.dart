import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_service.dart';

final apiServiceProvider = Provider((ref) => ApiService());

final charactersProvider = FutureProvider.autoDispose((ref) {
  final api = ref.read(apiServiceProvider);
  return api.fetchSimpsonsCharactersData();
});
