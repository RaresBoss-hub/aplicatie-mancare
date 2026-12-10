import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Afișează poza locală a rețetei (cu cacheWidth/cacheHeight) sau un placeholder
/// ușor fără `ClipRRect` (evită costul GPU la scroll pe Safari/CanvasKit).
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
    final hasLocalFile = !kIsWeb &&
        imagePath != null &&
        imagePath!.isNotEmpty &&
        File(imagePath!).existsSync();
    final radius =
        borderRadius > 0 ? BorderRadius.circular(borderRadius) : null;

    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (hasLocalFile)
            radius != null
                ? ClipRRect(
                    borderRadius: radius,
                    child: Image.file(
                      File(imagePath!),
                      fit: BoxFit.cover,
                      cacheWidth: 640,
                      cacheHeight: 400,
                      errorBuilder: (_, _, _) =>
                          _LightweightPlaceholder(style: style, radius: radius),
                    ),
                  )
                : Image.file(
                    File(imagePath!),
                    fit: BoxFit.cover,
                    cacheWidth: 640,
                    cacheHeight: 400,
                    errorBuilder: (_, _, _) =>
                        _LightweightPlaceholder(style: style, radius: null),
                  )
          else
            _LightweightPlaceholder(style: style, radius: radius),
          if (badge != null)
            Positioned(
              top: 10,
              left: 10,
              child: badge!,
            ),
        ],
      ),
    );
  }

  static _CategoryStyle _styleForCategory(String category) {
    switch (category) {
      case 'breakfast':
        return const _CategoryStyle(
          bg: Color(0xFFE99B4E),
          accent: Color(0xFFF3BA79),
          icon: Icons.egg_alt_rounded,
        );
      case 'soup':
        return const _CategoryStyle(
          bg: Color(0xFFD56B45),
          accent: Color(0xFFE78E6B),
          icon: Icons.soup_kitchen_rounded,
        );
      case 'stew':
        return const _CategoryStyle(
          bg: Color(0xFFBC5E32),
          accent: Color(0xFFD98055),
          icon: Icons.rice_bowl_rounded,
        );
      case 'pasta':
        return const _CategoryStyle(
          bg: Color(0xFFDF8C3F),
          accent: Color(0xFFF0B372),
          icon: Icons.ramen_dining_rounded,
        );
      case 'rice':
        return const _CategoryStyle(
          bg: Color(0xFFC99D4E),
          accent: Color(0xFFE2BE7B),
          icon: Icons.dining_rounded,
        );
      case 'salad':
        return const _CategoryStyle(
          bg: Color(0xFF3E8E5D),
          accent: Color(0xFF66B27C),
          icon: Icons.eco_rounded,
        );
      case 'bowl':
        return const _CategoryStyle(
          bg: Color(0xFF368570),
          accent: Color(0xFF5AA892),
          icon: Icons.lunch_dining_rounded,
        );
      case 'fish':
        return const _CategoryStyle(
          bg: Color(0xFF3B82A1),
          accent: Color(0xFF63A8C4),
          icon: Icons.set_meal_rounded,
        );
      case 'baked':
        return const _CategoryStyle(
          bg: Color(0xFFBC6F43),
          accent: Color(0xFFD99166),
          icon: Icons.local_fire_department_rounded,
        );
      case 'snack':
        return const _CategoryStyle(
          bg: Color(0xFF64A05C),
          accent: Color(0xFF8CC082),
          icon: Icons.apple_rounded,
        );
      default:
        return const _CategoryStyle(
          bg: Color(0xFF3A855B),
          accent: Color(0xFF5FA77D),
          icon: Icons.restaurant_rounded,
        );
    }
  }
}

class _CategoryStyle {
  const _CategoryStyle({
    required this.bg,
    required this.accent,
    required this.icon,
  });
  final Color bg;
  final Color accent;
  final IconData icon;
}

class _LightweightPlaceholder extends StatelessWidget {
  const _LightweightPlaceholder({required this.style, required this.radius});
  final _CategoryStyle style;
  final BorderRadius? radius;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: style.bg,
        borderRadius: radius,
      ),
      child: Center(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: style.accent,
            shape: BoxShape.circle,
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Icon(
              style.icon,
              size: 34,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
