import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/characters_provider.dart';

class CharactersScreen extends ConsumerWidget {
  const CharactersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final charactersAsync = ref.watch(charactersProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Simpsons Characters")),

      body: charactersAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),

        error: (e, _) => Center(
          child: Text("Error: $e"),
        ),

        data: (characters) => ListView.builder(
          itemCount: characters.length,
          itemBuilder: (context, index) {
            final char = characters[index];

            return ListTile(
              leading: Image.network(
                char['image'] ?? '',
                width: 50,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.person),
              ),
              title: Text(char['name'] ?? 'Unknown'),
              subtitle: Text(char['description'] ?? ''),
            );
          },
        ),
      ),
    );
  }
}
    