import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/yummy_theme.dart';

class _PostImage extends StatelessWidget {
  final Color color;
  final IconData icon;
  const _PostImage({required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Center(
        child: Icon(icon, size: 72, color: Colors.white.withOpacity(0.7)),
      ),
    );
  }
}

class _PostAuthorRow extends StatelessWidget {
  final String author;
  final String timeAgo;
  const _PostAuthorRow({required this.author, required this.timeAgo});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: YummyTheme.primary.withOpacity(0.15),
          child: Text(author[0],
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold,
                  color: YummyTheme.primary)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(author,
              style: YummyTheme.bodyText.copyWith(
                  fontWeight: FontWeight.w600, color: YummyTheme.dark)),
        ),
        Text(timeAgo, style: YummyTheme.caption),
      ],
    );
  }
}

class _PostStats extends StatelessWidget {
  final int likes;
  final int comments;
  const _PostStats({required this.likes, required this.comments});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.favorite_border, size: 16, color: YummyTheme.primary),
        const SizedBox(width: 4),
        Text('$likes', style: YummyTheme.caption.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(width: 16),
        Icon(Icons.comment_outlined, size: 16, color: YummyTheme.grey),
        const SizedBox(width: 4),
        Text('$comments', style: YummyTheme.caption),
        const Spacer(),
        Icon(Icons.bookmark_border, size: 18, color: YummyTheme.grey),
        const SizedBox(width: 8),
        Icon(Icons.share_outlined, size: 18, color: YummyTheme.grey),
      ],
    );
  }
}

class PostCard extends StatelessWidget {
  final Post post;
  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PostImage(color: post.imageColor, icon: post.imageIcon),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _PostAuthorRow(author: post.author, timeAgo: post.timeAgo),
                    const SizedBox(height: 10),
                    Text(post.title, style: YummyTheme.heading3),
                    const SizedBox(height: 6),
                    Text(post.description, style: YummyTheme.bodyText,
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 12),
                    _PostStats(likes: post.likes, comments: post.comments),
                  ],
                ),
              ),
            ],
          ),
          // "Hot" badge via Positioned
          if (post.likes > 150)
            Positioned(
              top: 12, right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: YummyTheme.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.local_fire_department, size: 13,
                        color: Colors.white),
                    const SizedBox(width: 3),
                    Text('Hot', style: YummyTheme.tagStyle),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}