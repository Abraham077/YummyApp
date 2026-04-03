import 'package:flutter/material.dart';

class Category {
  final String name;
  final IconData icon;
  final Color color;
  final int itemCount;

  const Category({
    required this.name,
    required this.icon,
    required this.color,
    required this.itemCount,
  });
}

class Post {
  final String title;
  final String author;
  final String timeAgo;
  final String description;
  final Color imageColor;
  final IconData imageIcon;
  final int likes;
  final int comments;

  const Post({
    required this.title,
    required this.author,
    required this.timeAgo,
    required this.description,
    required this.imageColor,
    required this.imageIcon,
    required this.likes,
    required this.comments,
  });
}

class Restaurant {
  final String name;
  final String cuisine;
  final double rating;
  final String deliveryTime;
  final String deliveryFee;
  final Color imageColor;
  final IconData imageIcon;
  final bool isOpen;
  final List<String> tags;

  const Restaurant({
    required this.name,
    required this.cuisine,
    required this.rating,
    required this.deliveryTime,
    required this.deliveryFee,
    required this.imageColor,
    required this.imageIcon,
    required this.isOpen,
    required this.tags,
  });
}

class AppData {
  static const List<Category> categories = [
    Category(name: 'Burgers', icon: Icons.lunch_dining, color: Color(0xFFFF6B35), itemCount: 24),
    Category(name: 'Pizza', icon: Icons.local_pizza, color: Color(0xFF2EC4B6), itemCount: 18),
    Category(name: 'Sushi', icon: Icons.set_meal, color: Color(0xFF9B5DE5), itemCount: 12),
    Category(name: 'Salads', icon: Icons.eco, color: Color(0xFF06D6A0), itemCount: 15),
    Category(name: 'Desserts', icon: Icons.cake, color: Color(0xFFFFBF69), itemCount: 21),
    Category(name: 'Drinks', icon: Icons.local_bar, color: Color(0xFFEF233C), itemCount: 30),
    Category(name: 'Ramen', icon: Icons.ramen_dining, color: Color(0xFF4361EE), itemCount: 9),
    Category(name: 'Tacos', icon: Icons.fastfood, color: Color(0xFFF77F00), itemCount: 16),
  ];

  static const List<Post> posts = [
    Post(
      title: 'Best Smash Burgers in Town',
      author: 'Alex Chen',
      timeAgo: '2h ago',
      description: 'Finally tried the new smash burger place downtown. The crispy edges and juicy center are absolutely incredible!',
      imageColor: Color(0xFFFF6B35),
      imageIcon: Icons.lunch_dining,
      likes: 142,
      comments: 38,
    ),
    Post(
      title: 'Hidden Ramen Gem Found',
      author: 'Mia Johnson',
      timeAgo: '5h ago',
      description: 'This tiny ramen spot tucked away in the alley serves the most authentic tonkotsu broth I have ever tasted.',
      imageColor: Color(0xFF4361EE),
      imageIcon: Icons.ramen_dining,
      likes: 98,
      comments: 21,
    ),
    Post(
      title: 'Vegan Taco Tuesday Done Right',
      author: 'Carlos Rivera',
      timeAgo: '1d ago',
      description: 'Who says tacos need meat? These jackfruit tacos with mango salsa are blowing my mind.',
      imageColor: Color(0xFF06D6A0),
      imageIcon: Icons.eco,
      likes: 213,
      comments: 55,
    ),
    Post(
      title: 'Neapolitan Pizza Night',
      author: 'Sofia Rossi',
      timeAgo: '2d ago',
      description: 'Authentic wood-fired Neapolitan pizza with San Marzano tomatoes. The char on the crust is perfection.',
      imageColor: Color(0xFF2EC4B6),
      imageIcon: Icons.local_pizza,
      likes: 176,
      comments: 43,
    ),
    Post(
      title: 'Mango Sticky Rice Heaven',
      author: 'Lin Park',
      timeAgo: '3d ago',
      description: 'Thai dessert done right. Fresh ripe mango with perfectly sweetened coconut sticky rice.',
      imageColor: Color(0xFFFFBF69),
      imageIcon: Icons.cake,
      likes: 89,
      comments: 17,
    ),
  ];

  static const List<Restaurant> restaurants = [
    Restaurant(
      name: 'Burger Bros',
      cuisine: 'American · Burgers',
      rating: 4.8,
      deliveryTime: '20-30 min',
      deliveryFee: 'Free delivery',
      imageColor: Color(0xFFFF6B35),
      imageIcon: Icons.lunch_dining,
      isOpen: true,
      tags: ['Popular', 'Fast'],
    ),
    Restaurant(
      name: 'Sakura Ramen',
      cuisine: 'Japanese · Ramen',
      rating: 4.6,
      deliveryTime: '30-45 min',
      deliveryFee: '\$1.99 delivery',
      imageColor: Color(0xFF4361EE),
      imageIcon: Icons.ramen_dining,
      isOpen: true,
      tags: ['Trending'],
    ),
    Restaurant(
      name: 'Mama Mia Pizza',
      cuisine: 'Italian · Pizza',
      rating: 4.7,
      deliveryTime: '25-35 min',
      deliveryFee: 'Free delivery',
      imageColor: Color(0xFF2EC4B6),
      imageIcon: Icons.local_pizza,
      isOpen: true,
      tags: ['Top Rated'],
    ),
    Restaurant(
      name: 'Taco Fiesta',
      cuisine: 'Mexican · Tacos',
      rating: 4.5,
      deliveryTime: '15-25 min',
      deliveryFee: '\$0.99 delivery',
      imageColor: Color(0xFFF77F00),
      imageIcon: Icons.fastfood,
      isOpen: false,
      tags: ['New'],
    ),
    Restaurant(
      name: 'Green Bowl',
      cuisine: 'Healthy · Salads',
      rating: 4.4,
      deliveryTime: '20-30 min',
      deliveryFee: 'Free delivery',
      imageColor: Color(0xFF06D6A0),
      imageIcon: Icons.eco,
      isOpen: true,
      tags: ['Healthy'],
    ),
    Restaurant(
      name: 'Sweet Dreams',
      cuisine: 'Desserts · Bakery',
      rating: 4.9,
      deliveryTime: '35-50 min',
      deliveryFee: '\$2.49 delivery',
      imageColor: Color(0xFFFFBF69),
      imageIcon: Icons.cake,
      isOpen: true,
      tags: ['Popular', 'Sweet'],
    ),
  ];
}