
import 'package:material_ui/material_ui.dart';
import '../widgets/post_card.dart';

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.profileImage,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String profileImage;
  final String? imageAsset;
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
      date: 'December 3, 2026',
      text: 'May pasok na naman! 😭',
      likes: 100,
      profileImage: 'assets/images/profile_mherylle.png',
    ),
    Post(
      authorName: 'Iris Santos',
      date: 'December 2, 2026',
      text: 'Baka sakalin ko yan! 😎',
      likes: 200,
      profileImage: 'assets/images/profile_iris.png',
      imageAsset: 'assets/images/post_image.png',
    ),
    Post(
      authorName: 'Angela Cruz',
      date: 'December 1, 2026',
      text: 'A little progress every day adds up to big results.',
      likes: 45,
      profileImage: '',
    ),
    Post(
      authorName: 'Mark Reyes',
      date: 'November 30, 2026',
      text: 'Coffee first, responsibilities later. ☕',
      likes: 68,
      profileImage: '',
    ),
    Post(
      authorName: 'Sofia Garcia',
      date: 'November 29, 2026',
      text: 'Enjoying the little things today.',
      likes: 32,
      profileImage: '',
    ),
    Post(
      authorName: 'Joshua Lim',
      date: 'November 28, 2026',
      text: 'Weekend mode: activated!',
      likes: 91,
      profileImage: '',
      imageAsset: 'assets/images/weekend_img.png',
    ),
    Post(
      authorName: 'Bea Mendoza',
      date: 'November 27, 2026',
      text: 'Surround yourself with good energy. ✨',
      likes: 57,
      profileImage: '',
    ),
    Post(
      authorName: 'Carlo Dizon',
      date: 'November 26, 2026',
      text: 'Another day, another opportunity to learn.',
      likes: 24,
      profileImage: '',
    ),
    Post(
      authorName: 'Nina Flores',
      date: 'November 25, 2026',
      text: 'Making memories with my favorite people. 💚',
      likes: 120,
      profileImage: '',
    ),
    Post(
      authorName: 'Paolo Garcia',
      date: 'November 24, 2026',
      text: 'Keep going. You are doing better than you think.',
      likes: 76,
      profileImage: '',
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
          profileImage: post.profileImage,
          imageAsset: post.imageAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
