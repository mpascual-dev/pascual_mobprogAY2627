
import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed contains two posts.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.avatarAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
  final String? avatarAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Mherylle Pascual',
      date: 'December 10, 2026',
      text: 'Kamusta! Enjoying the little moments and making new memories.',
      likes: 100,
      avatarAsset: 'assets/images/profile_mherylle.png',
    ),
    Post(
      authorName: 'Iris Santos',
      date: 'December 2, 2026',
      text: 'Kicking off the holiday season!',
      likes: 200,
      imageAsset: 'assets/images/post_image.png',
      avatarAsset: 'assets/images/profile_iris.png',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];

        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          imageAsset: post.imageAsset,
          avatarAsset: post.avatarAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
