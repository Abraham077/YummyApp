import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/yummy_theme.dart';
import '../widgets/category_card.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Good morning! 👋', style: YummyTheme.caption),
            const Text('Explore Categories', style: YummyTheme.heading1),
          ],
        ),
        toolbarHeight: 70,
        actions: [
          IconButton(icon: const Icon(Icons.search_rounded), onPressed: () {}),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner
          Container(
            margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [YummyTheme.primary, YummyTheme.accent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('What are you\ncraving today?',
                          style: YummyTheme.heading2
                              .copyWith(color: Colors.white)),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.explore,
                                size: 14, color: YummyTheme.primary),
                            const SizedBox(width: 4),
                            Text('Browse all',
                                style: YummyTheme.caption.copyWith(
                                    color: YummyTheme.primary,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.restaurant_menu,
                    size: 64, color: Colors.white30),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text('${AppData.categories.length} Categories',
                style: YummyTheme.heading3),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: AppData.categories.length,
              padding: const EdgeInsets.only(bottom: 16),
              itemBuilder: (context, index) =>
                  CategoryCard(category: AppData.categories[index]),
            ),
          ),
        ],
      ),
    );
  }
}