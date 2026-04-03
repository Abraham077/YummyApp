import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/yummy_theme.dart';
import '../widgets/restaurant_landscape_card.dart';

class RestaurantScreen extends StatelessWidget {
  const RestaurantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Restaurants', style: YummyTheme.heading1),
        toolbarHeight: 70,
        actions: [
          IconButton(icon: const Icon(Icons.search_rounded), onPressed: () {}),
          IconButton(icon: const Icon(Icons.tune_rounded), onPressed: () {}),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Row(
              children: [
                _SummaryChip(
                  icon: Icons.store_rounded,
                  label: '${AppData.restaurants.length} Nearby',
                  color: YummyTheme.secondary,
                ),
                const SizedBox(width: 8),
                _SummaryChip(
                  icon: Icons.check_circle_rounded,
                  label:
                  '${AppData.restaurants.where((r) => r.isOpen).length} Open Now',
                  color: const Color(0xFF06D6A0),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text('Near you', style: YummyTheme.heading3),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: AppData.restaurants.length,
              padding: const EdgeInsets.only(bottom: 16),
              itemBuilder: (context, index) => RestaurantLandscapeCard(
                  restaurant: AppData.restaurants[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _SummaryChip(
      {required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Text(label,
              style: YummyTheme.caption.copyWith(
                  color: color, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}