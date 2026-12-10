import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:masamea/core/database/app_database.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/core/widgets/empty_state_view.dart';
import 'package:masamea/features/recipes/providers/recipes_providers.dart';

class _HistoryEntryWithRecipe {
  const _HistoryEntryWithRecipe(this.entry, this.recipe);
  final CookingHistoryEntry entry;
  final Recipe recipe;
}

final _cookingHistoryProvider =
    StreamProvider<List<_HistoryEntryWithRecipe>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final query = db.select(db.cookingHistoryEntries).join([
    drift.innerJoin(
      db.recipes,
      db.recipes.id.equalsExp(db.cookingHistoryEntries.recipeId),
    ),
  ])
    ..orderBy([drift.OrderingTerm.desc(db.cookingHistoryEntries.cookedAt)])
    ..limit(60);

  return query.watch().map(
        (rows) => rows
            .map(
              (r) => _HistoryEntryWithRecipe(
                r.readTable(db.cookingHistoryEntries),
                r.readTable(db.recipes),
              ),
            )
            .toList(),
      );
});

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(_cookingHistoryProvider);
    final recipesAsync = ref.watch(allRecipesStreamProvider);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Istoric & Preferințe'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Gătite recent'),
              Tab(text: 'Cele mai folosite'),
              Tab(text: 'Nu mai vreau'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // 1. Gătite recent
            historyAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Eroare: $e')),
              data: (entries) {
                if (entries.isEmpty) {
                  return const EmptyStateView(
                    icon: Icons.history_rounded,
                    title: 'Încă nu ai rețete în istoric',
                    subtitle:
                        'Marchează o masă ca gătită în Plan sau finalizează Modul „Gătește” și va apărea aici.',
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: entries.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (ctx, i) {
                    final item = entries[i];
                    final dateStr = DateFormat('d MMM, HH:mm', 'ro_RO')
                        .format(item.entry.cookedAt);
                    return Card(
                      child: ListTile(
                        title: Text(
                          item.recipe.title,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text(
                          '$dateStr • ${item.entry.servings} porții',
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => context.push('/recipes/${item.recipe.id}'),
                      ),
                    );
                  },
                );
              },
            ),
            // 2. Cele mai folosite
            recipesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Eroare: $e')),
              data: (recipes) {
                final top = recipes.where((r) => r.timesCooked > 0).toList()
                  ..sort((a, b) => b.timesCooked.compareTo(a.timesCooked));
                if (top.isEmpty) {
                  return const EmptyStateView(
                    icon: Icons.emoji_events_outlined,
                    title: 'Nicio rețetă gătită încă',
                    subtitle:
                        'Pe măsură ce gătești, aici vei vedea topul preparatelor tale preferate.',
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: top.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (ctx, i) {
                    final r = top[i];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text('#${i + 1}'),
                        ),
                        title: Text(
                          r.title,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text('${r.cuisine} • ${r.totalMinutes} min'),
                        trailing: Chip(
                          label: Text('${r.timesCooked}×'),
                        ),
                        onTap: () => context.push('/recipes/${r.id}'),
                      ),
                    );
                  },
                );
              },
            ),
            // 3. „Nu mai vreau aceasta”
            recipesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Eroare: $e')),
              data: (recipes) {
                final blocked = recipes.where((r) => r.isBlocked).toList();
                if (blocked.isEmpty) {
                  return const EmptyStateView(
                    icon: Icons.thumb_up_alt_outlined,
                    title: 'Nicio rețetă blocată',
                    subtitle:
                        'Dacă marchezi o rețetă cu „Nu mai vreau aceasta”, o vei putea gestiona sau debloca de aici.',
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: blocked.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (ctx, i) {
                    final r = blocked[i];
                    return Card(
                      child: ListTile(
                        title: Text(
                          r.title,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text(r.cuisine),
                        trailing: TextButton(
                          onPressed: () => ref
                              .read(recipeRepositoryProvider)
                              .setBlocked(r.id, false),
                          child: const Text('Deblochează'),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
