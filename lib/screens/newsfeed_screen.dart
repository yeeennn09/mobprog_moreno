
import 'package:material_ui/material_ui.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of two posts.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    this.imageAsset,
    required this.avatarAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final List<String> comments;
  final String? imageAsset;
  final String avatarAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    // YOUR POST
    Post(
      authorName: 'Noreen Moreno',
      date: 'October 11',
      text: 'Kamusta!',
      likes: 100,
      comments: [],
      avatarAsset: 'assets/images/Me.jpg',
    ),

    // CLASSMATE'S POST
    Post(
      authorName: 'Bernadette Ferrer',
      date: 'December 2',
      text: 'Kicking off the holiday season!',
      likes: 200,
      comments: [],
      avatarAsset: 'assets/images/classmate.png',
      imageAsset: 'assets/images/9.jpg',
    ),

    // ANOTHER CLASSMATE'S POST
    Post(
      authorName: 'Janine Anne',
      date: 'December 5',
      text: 'Just finished a great book!',
      likes: 150,
      comments: [],
      avatarAsset: 'assets/images/1.jpg',
      imageAsset: 'assets/images/10.jpeg',
    ),

    // ANOTHER CLASSMATE'S POST
    Post(
      authorName: 'Beverly',
      date: 'December 10',
      text: 'Excited for the weekend!',
      likes: 75,
      comments: [],
      avatarAsset: 'assets/images/2.jpg',
      imageAsset: 'assets/images/post_image.png',
    ),

    // ANOTHER CLASSMATE'S POST
    Post(
      authorName: 'Niana',
      date: 'December 15',
      text: 'Had a great time at the concert!',
      likes: 120,
      comments: [],
      avatarAsset: 'assets/images/3.jpg',
      imageAsset: 'assets/images/post_image.png',
    ),

    // ANOTHER CLASSMATE'S POST
    Post(
      authorName: 'Jasmine',
      date: 'December 20',
      text: 'Just started a new project!',
      likes: 90,
      comments: [],
      avatarAsset: 'assets/images/4.jpg',
      imageAsset: 'assets/images/post_image.png',
    ),

    // ANOTHER CLASSMATE'S POST
    Post(
      authorName: 'Katrina',
      date: 'December 25',
      text: 'Loving the new features in Flutter!',
      likes: 180,
      comments: [],
      avatarAsset: 'assets/images/5.jpg',
      imageAsset: 'assets/images/post_image.png',
    ),

    // ANOTHER CLASSMATE'S POST
    Post(
      authorName: 'Megan',
      date: 'December 30',
      text: 'Cant wait for the weekend!',
      likes: 60,
      comments: [],
      avatarAsset: 'assets/images/6.jpg',
      imageAsset: 'assets/images/post_image.png',
    ),

    // ANOTHER CLASSMATE'S POST
    Post(
      authorName: 'Sophia',
      date: 'January 5',
      text: 'Just finished a great book!',
      likes: 110,
      comments: [],
      avatarAsset: 'assets/images/7.jpg',
      imageAsset: 'assets/images/post_image.png',
    ),

    // ANOTHER CLASSMATE'S POST
    Post(
      authorName: 'Olivia',
      date: 'January 10',
      text: 'Excited for the weekend!',
      likes: 95,
      comments: [],
      avatarAsset: 'assets/images/8.jpg',
      imageAsset: 'assets/images/post_image.png',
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

