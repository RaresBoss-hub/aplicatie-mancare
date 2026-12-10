import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:masamea/core/database/database_provider.dart';
import 'package:masamea/features/onboarding/presentation/onboarding_screen.dart';
import 'package:masamea/features/pantry/presentation/pantry_screen.dart';
import 'package:masamea/features/planner/presentation/history_screen.dart';
import 'package:masamea/features/planner/presentation/nutrition_screen.dart';
import 'package:masamea/features/planner/presentation/planner_screen.dart';
import 'package:masamea/features/recipes/data/recipe_repository.dart';
import 'package:masamea/features/recipes/presentation/cook_mode_screen.dart';
import 'package:masamea/features/recipes/presentation/recipe_detail_screen.dart';
import 'package:masamea/features/recipes/presentation/recipe_editor_screen.dart';
import 'package:masamea/features/recipes/presentation/recipe_import_screen.dart';
import 'package:masamea/features/recipes/presentation/recipes_screen.dart';
import 'package:masamea/features/settings/presentation/settings_screen.dart';
import 'package:masamea/features/shopping/presentation/shopping_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final prefsAsync = ref.watch(userPreferencesProvider);
  final onboardingDone = prefsAsync.asData?.value.onboardingCompleted ?? false;

  return GoRouter(
    initialLocation: onboardingDone ? '/planner' : '/onboarding',
    redirect: (context, state) {
      if (prefsAsync.isLoading) return null;
      final isOnboarding = state.matchedLocation == '/onboarding';
      if (!onboardingDone && !isOnboarding) {
        return '/onboarding';
      }
      if (onboardingDone && isOnboarding) {
        return '/planner';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/settings/preferences',
        builder: (context, state) => const OnboardingScreen(isEditing: true),
      ),
      GoRoute(
        path: '/planner/nutrition',
        builder: (context, state) => const NutritionScreen(),
      ),
      GoRoute(
        path: '/planner/history',
        builder: (context, state) => const HistoryScreen(),
      ),
      GoRoute(
        path: '/recipes/new',
        builder: (context, state) => RecipeEditorScreen(
          initialDraft: state.extra is RecipeDraft
              ? state.extra as RecipeDraft
              : null,
        ),
      ),
      GoRoute(
        path: '/recipes/import',
        builder: (context, state) => RecipeImportScreen(
          initialTab: state.uri.queryParameters['tab'] ?? 'url',
        ),
      ),
      GoRoute(
        path: '/recipes/:id',
        builder: (context, state) => RecipeDetailScreen(
          recipeId: state.pathParameters['id']!,
          initialServings: int.tryParse(
            state.uri.queryParameters['servings'] ?? '',
          ),
        ),
      ),
      GoRoute(
        path: '/recipes/:id/edit',
        builder: (context, state) => RecipeEditorScreen(
          recipeId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/recipes/:id/cook',
        builder: (context, state) => CookModeScreen(
          recipeId: state.pathParameters['id']!,
          servings: int.tryParse(
                state.uri.queryParameters['servings'] ?? '',
              ) ??
              2,
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _AppShellScaffold(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/planner',
                builder: (context, state) => const PlannerScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/recipes',
                builder: (context, state) => const RecipesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/shopping',
                builder: (context, state) => const ShoppingScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/pantry',
                builder: (context, state) => const PantryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

class _AppShellScaffold extends StatelessWidget {
  const _AppShellScaffold({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          HapticFeedback.selectionClick();
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_rounded),
            label: 'Plan',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Rețete',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            selectedIcon: Icon(Icons.shopping_cart_rounded),
            label: 'Listă',
          ),
          NavigationDestination(
            icon: Icon(Icons.kitchen_outlined),
            selectedIcon: Icon(Icons.kitchen_rounded),
            label: 'Cămară',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings_rounded),
            label: 'Setări',
          ),
        ],
      ),
    );
  }
}
