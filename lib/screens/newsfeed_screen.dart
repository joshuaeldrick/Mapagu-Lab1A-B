import 'package:material_ui/material_ui.dart';
import '../widgets/post_card.dart';

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    this.avatarAsset,
    this.avatarUrl,
    this.imageAsset,
    this.imageUrl,
    this.isLiked = false,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  int comments;
  bool isLiked;
  final String? avatarAsset;
  final String? avatarUrl;
  final String? imageAsset;
  final String? imageUrl;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Joshua Mapagu',
      date: 'November 22',
      text: 'Kamusta mga idol!',
      likes: 100,
      comments: 42,
      avatarAsset: 'assets/images/avatar_me.png',
      imageAsset: null,
    ),
    Post(
      authorName: 'Clefford M. Canoy',
      date: 'December 2',
      text: 'Kicking off the holiday season! Bagong baby',
      likes: 218,
      comments: 36,
      avatarAsset: 'assets/images/avatar_classmate1.png',
      imageAsset: 'assets/images/post_image1.jpg',
    ),
    Post(
      authorName: 'Mika Santos',
      date: 'December 3',
      text: 'Enjoying a peaceful morning with coffee.',
      likes: 84,
      comments: 12,
      avatarAsset: 'assets/images/avatar_classmate2.png',
    ),
    Post(
      authorName: 'Joshua Mapagu',
      date: 'December 4',
      text: 'Another productive day in the books!',
      likes: 56,
      comments: 8,
      avatarAsset: 'assets/images/avatar_me.png',
      imageAsset: 'assets/images/post_image2.jpg',
    ),
    Post(
      authorName: 'Andrea Reyes',
      date: 'December 5',
      text: 'Found a new favorite place to unwind.',
      likes: 132,
      comments: 19,
      avatarAsset: 'assets/images/avatar_classmate3.png',
    ),
    Post(
      authorName: 'Paolo Garcia',
      date: 'December 6',
      text: 'Weekend plans are finally here!',
      likes: 97,
      comments: 15,
      avatarAsset: 'assets/images/avatar_classmate4.png',
    ),
    Post(
      authorName: 'Joshua Mapagu',
      date: 'December 7',
      text: 'Thanks everyone for the kind messages.',
      likes: 143,
      comments: 27,
      avatarAsset: 'assets/images/avatar_me.png',
      imageAsset: 'assets/images/post_image3.jpg',
    ),
    Post(
      authorName: 'Ella Cruz',
      date: 'December 8',
      text: 'A little progress is still progress.',
      likes: 68,
      comments: 9,
      avatarAsset: 'assets/images/avatar_classmate5.jpg',
    ),
    Post(
      authorName: 'Nathan Lim',
      date: 'December 9',
      text: 'Sharing some highlights from this week.',
      likes: 176,
      comments: 31,
      avatarAsset: 'assets/images/avatar_classmate6.jpg',
      imageAsset: 'assets/images/post_image4.jpg',
    ),
    Post(
      authorName: 'Mika Santos',
      date: 'December 10',
      text: 'Wishing everyone a wonderful day!',
      likes: 127,
      comments: 22,
      avatarAsset: 'assets/images/avatar_classmate7.jpg',
      imageAsset: 'assets/images/post_image5.jpg',
    ),
    Post(
      authorName: 'Joshua Mapagu',
      date: 'Today',
      text: 'A new day to learn something in Flutter.',
      likes: 18,
      comments: 4,
      avatarUrl:
          'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=160',
      imageUrl:
          'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=900',
    ),
  ];

  void _toggleLike(int index) {
    setState(() {
      final post = _posts[index];
      post.isLiked = !post.isLiked;
      post.likes += post.isLiked ? 1 : -1;
    });
  }

  void _addComment(int index) {
    setState(() {
      _posts[index].comments++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return PostCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          comments: post.comments,
          isLiked: post.isLiked,
          avatarAsset: post.avatarAsset,
          avatarUrl: post.avatarUrl,
          imageAsset: post.imageAsset,
          imageUrl: post.imageUrl,
          onLike: () => _toggleLike(index),
          onComment: () => _addComment(index),
        );
      },
    );
  }
}
