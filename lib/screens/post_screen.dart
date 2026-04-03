import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/yummy_theme.dart';
import '../widgets/post_card.dart';

class PostScreen extends StatelessWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Community Posts', style: YummyTheme.heading1),
        toolbarHeight: 70,
        actions: [
          IconButton(icon: const Icon(Icons.tune_rounded), onPressed: () {}),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: ['All', 'Trending', 'New', 'Following']
                  .asMap()
                  .entries
                  .map((e) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(e.value),
                  selected: e.key == 0,
                  onSelected: (_) {},
                  selectedColor:
                  YummyTheme.primary.withOpacity(0.15),
                  checkmarkColor: YummyTheme.primary,
                  labelStyle: TextStyle(
                    color: e.key == 0
                        ? YummyTheme.primary
                        : YummyTheme.grey,
                    fontWeight: e.key == 0
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
              ))
                  .toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: AppData.posts.length,
              padding: const EdgeInsets.only(bottom: 16),
              itemBuilder: (context, index) =>
                  PostCard(post: AppData.posts[index]),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: YummyTheme.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}