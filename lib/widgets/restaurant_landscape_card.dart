import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/yummy_theme.dart';

class _RestaurantImage extends StatelessWidget {
  final Color color;
  final IconData icon;
  final bool isOpen;
  const _RestaurantImage(
      {required this.color, required this.icon, required this.isOpen});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          bottomLeft: Radius.circular(16),
        ),
      ),
      child: Stack(
        children: [
          Center(
            child: Icon(icon, size: 48, color: Colors.white.withOpacity(0.8)),
          ),
          Positioned(
            bottom: 8, left: 0, right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: isOpen ? const Color(0xFF06D6A0) : Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(isOpen ? 'Open' : 'Closed',
                    style: YummyTheme.tagStyle.copyWith(fontSize: 10)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingChip extends StatelessWidget {
  final double rating;
  const _RatingChip({required this.rating});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.star_rounded, size: 15, color: Color(0xFFFFBF69)),
        const SizedBox(width: 2),
        Text(rating.toString(),
            style: YummyTheme.caption.copyWith(
                fontWeight: FontWeight.bold, color: YummyTheme.dark)),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String deliveryTime;
  final String deliveryFee;
  const _InfoRow({required this.deliveryTime, required this.deliveryFee});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.access_time_rounded, size: 13, color: YummyTheme.grey),
        const SizedBox(width: 3),
        Text(deliveryTime, style: YummyTheme.caption),
        const SizedBox(width: 10),
        Icon(Icons.delivery_dining, size: 13, color: YummyTheme.grey),
        const SizedBox(width: 3),
        Expanded(
          child: Text(
            deliveryFee,
            style: YummyTheme.caption.copyWith(
              color: deliveryFee.startsWith('Free')
                  ? const Color(0xFF06D6A0)
                  : YummyTheme.grey,
              fontWeight: deliveryFee.startsWith('Free')
                  ? FontWeight.w600
                  : FontWeight.normal,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _TagsRow extends StatelessWidget {
  final List<String> tags;
  const _TagsRow({required this.tags});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: tags.map((tag) => Padding(
        padding: const EdgeInsets.only(right: 6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: YummyTheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(tag,
              style: YummyTheme.caption.copyWith(
                  color: YummyTheme.primary, fontWeight: FontWeight.w600)),
        ),
      )).toList(),
    );
  }
}

class RestaurantLandscapeCard extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantLandscapeCard({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: SizedBox(
        height: 120,
        child: Stack(
          children: [
            Row(
              children: [
                _RestaurantImage(
                  color: restaurant.imageColor,
                  icon: restaurant.imageIcon,
                  isOpen: restaurant.isOpen,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(restaurant.name,
                                  style: YummyTheme.heading3,
                                  overflow: TextOverflow.ellipsis),
                            ),
                            _RatingChip(rating: restaurant.rating),
                          ],
                        ),
                        Text(restaurant.cuisine, style: YummyTheme.caption),
                        _InfoRow(
                          deliveryTime: restaurant.deliveryTime,
                          deliveryFee: restaurant.deliveryFee,
                        ),
                        _TagsRow(tags: restaurant.tags),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // Favourite button via Positioned
            Positioned(
              top: 8, right: 8,
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 4)
                  ],
                ),
                child: const Icon(Icons.favorite_border, size: 16,
                    color: Color(0xFFFF6B35)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}