import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

import '../models/post.dart';
import 'offline_providers.dart';

class FavoritePostsScreen extends ConsumerWidget {
  const FavoritePostsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final local = ref.watch(postLocalRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Post Favorit')),
      body: ValueListenableBuilder<Box<Post>>(
        valueListenable: local.listenable(),
        builder: (context, box, _) {
          final favorites = local.getFavorites();
          if (favorites.isEmpty) {
            return const Center(child: Text('Belum ada post favorit'));
          }

          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final post = favorites[index];
              return ListTile(
                key: ValueKey(post.id),
                title: Text(post.title),
                subtitle: Text(
                  post.body,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: IconButton(
                  tooltip: 'Hapus dari favorit',
                  icon: const Icon(Icons.favorite, color: Colors.red),
                  onPressed: () => local.toggleFavorite(post.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
