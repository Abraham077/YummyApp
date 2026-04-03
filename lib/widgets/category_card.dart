import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/yummy_theme.dart';

// Chapter 4 — extracted sub-widgets

class _CategoryIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  const _CategoryIcon({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52, height: 52,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 28),
    );
  }
}

class _CategoryBadge extends StatelessWidget {
  final int count;
  const _CategoryBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: YummyTheme.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$count items',
        style: YummyTheme.caption.copyWith(
          color: YummyTheme.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _CategoryColorBar extends StatelessWidget {
  final Color color;
  const _CategoryColorBar({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 4, height: 40,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final Category category;
  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Stack(
        children: [
          // Background tint block
          Positioned(
            right: 0, top: 0, bottom: 0,
            child: Container(
              width: 80,
              decoration: BoxDecoration(
                color: category.color.withOpacity(0.08),
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
            ),
          ),
          // Faded decorative icon
          Positioned(
            right: 10, top: 0, bottom: 0,
            child: Center(
              child: Icon(category.icon, size: 55,
                  color: category.color.withOpacity(0.18)),
            ),
          ),
          // Main content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _CategoryColorBar(color: category.color),
                const SizedBox(width: 14),
                _CategoryIcon(icon: category.icon, color: category.color),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(category.name, style: YummyTheme.heading3),
                    const SizedBox(height: 6),
                    _CategoryBadge(count: category.itemCount),
                  ],
                ),
                const Spacer(),
                Icon(Icons.arrow_forward_ios, size: 16, color: category.color),
                const SizedBox(width: 70),
              ],
            ),
          ),
        ],
      ),
    );
  }
}