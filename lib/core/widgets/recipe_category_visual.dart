import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Afișează poza locală a rețetei sau un placeholder cald, ilustrativ,
/// potrivit categoriei de preparat.
class RecipeImageCard extends StatelessWidget {
  const RecipeImageCard({
    super.key,
    required this.category,
    this.imagePath,
    this.height = 160,
    this.borderRadius = 16,
    this.badge,
  });

  final String category;
  final String? imagePath;
  final double height;
  final double borderRadius;
  final Widget? badge;

  @override
  Widget build(BuildContext context) {
    final style = _styleForCategory(category);
    final hasLocalFile =
        !kIsWeb && imagePath != null && imagePath!.isNotEmpty && File(imagePath!).existsSync();

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (hasLocalFile)
              Image.file(
                File(imagePath!),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _PlaceholderArt(style: style),
              )
            else
              _PlaceholderArt(style: style),
            if (badge != null)
              Positioned(
                top: 10,
                left: 10,
                child: badge!,
              ),
          ],
        ),
      ),
    );
  }

  static _CategoryStyle _styleForCategory(String category) {
    switch (category) {
      case 'breakfast':
        return const _CategoryStyle(
          colors: [Color(0xFFF6C270), Color(0xFFE58C45)],
          icon: Icons.egg_alt_rounded,
        );
      case 'soup':
        return const _CategoryStyle(
          colors: [Color(0xFFE8875B), Color(0xFFC75233)],
          icon: Icons.soup_kitchen_rounded,
        );
      case 'stew':
        return const _CategoryStyle(
          colors: [Color(0xFFD97943), Color(0xFF9C4221)],
          icon: Icons.rice_bowl_rounded,
        );
      case 'pasta':
        return const _CategoryStyle(
          colors: [Color(0xFFF0B45A), Color(0xFFD16A2E)],
          icon: Icons.ramen_dining_rounded,
        );
      case 'rice':
        return const _CategoryStyle(
          colors: [Color(0xFFE7C582), Color(0xFFB7853C)],
          icon: Icons.dining_rounded,
        );
      case 'salad':
        return const _CategoryStyle(
          colors: [Color(0xFF66B27C), Color(0xFF2D7A4F)],
          icon: Icons.eco_rounded,
        );
      case 'bowl':
        return const _CategoryStyle(
          colors: [Color(0xFF56A88F), Color(0xFF2B6F5C)],
          icon: Icons.lunch_dining_rounded,
        );
      case 'fish':
        return const _CategoryStyle(
          colors: [Color(0xFF5FA8C6), Color(0xFF286B8A)],
          icon: Icons.set_meal_rounded,
        );
      case 'baked':
        return const _CategoryStyle(
          colors: [Color(0xFFD98B5F), Color(0xFF9E532E)],
          icon: Icons.local_fire_department_rounded,
        );
      case 'snack':
        return const _CategoryStyle(
          colors: [Color(0xFF90BE6D), Color(0xFF4D9056)],
          icon: Icons.apple_rounded,
        );
      default:
        return const _CategoryStyle(
          colors: [Color(0xFF5BA177), Color(0xFF2D7A4F)],
          icon: Icons.restaurant_rounded,
        );
    }
  }
}

class _CategoryStyle {
  const _CategoryStyle({required this.colors, required this.icon});
  final List<Color> colors;
  final IconData icon;
}

class _PlaceholderArt extends StatelessWidget {
  const _PlaceholderArt({required this.style});
  final _CategoryStyle style;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: style.colors,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -18,
            bottom: -18,
            child: Icon(
              style.icon,
              size: 112,
              color: Colors.white.withValues(alpha: 0.16),
            ),
          ),
          Center(
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.22),
                shape: BoxShape.circle,
              ),
              child: Icon(
                style.icon,
                size: 36,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
