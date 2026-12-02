import '../widgets/notification.dart' as notif;
import 'package:material_ui/material_ui.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  final List<Map<String, String>> notifications = const [
    {
      'name': 'Bernadette',
      'post': 'Flutter is awesome!',
      'description': 'Bernadette liked your post.',
    },
    {
      'name': 'Janine Anne',
      'post': 'Check out my new blog post.',
      'description': 'Janine Anne commented on your post.',
    },
    {
      'name': 'Beverly',
      'post': 'Just finished a great book.',
      'description': 'Beverly shared your post.',
    },
    {
      'name': 'Niana',
      'post': 'Excited for the weekend!',
      'description': 'Niana liked your post.',
    },
    {
      'name': 'Jasmine',
      'post': 'Had a great time at the concert.',
      'description': 'Jasmine commented on your post.',
    },
    {
      'name': 'Katrina',
      'post': 'Just started a new project.',
      'description': 'Katrina shared your post.',
    },  
    {
      'name': 'Megan',
      'post': 'Loving the new features in Flutter.',
      'description': 'Megan liked your post.',
    },
    {
      'name': 'Sophia',
      'post': 'Cant wait for the weekend!',
      'description': 'Sophia commented on your post.',
    },
    {
      'name': 'Olivia',
      'post': 'Just finished a great book.',
      'description': 'Olivia shared your post.',
    },
    {
      'name': 'Ava',
      'post': 'Excited for the weekend!',
      'description': 'Ava liked your post.',
    },
    {
      'name': 'Isabella',
      'post': 'Had a great time at the concert.',
      'description': 'Isabella commented on your post.',
    },
    {
      'name': 'Mia',
      'post': 'Just started a new project.',
      'description': 'Mia shared your post.',
    },
    {
      'name': 'Charlotte',
      'post': 'Loving the new features in Flutter.',
      'description': 'Charlotte liked your post.',
    },
    {
      'name': 'Amelia',
      'post': 'Cant wait for the weekend!',
      'description': 'Amelia commented on your post.',
    },
    {
      'name': 'Harper',
      'post': 'Just finished a great book.',
      'description': 'Harper shared your post.',
    },
    {
      'name': 'Evelyn',
      'post': 'Excited for the weekend!',
      'description': 'Evelyn liked your post.',
    },
    {
      'name': 'Abigail',
      'post': 'Had a great time at the concert.',
      'description': 'Abigail commented on your post.',
    },
    {
      'name': 'Ella',
      'post': 'Just started a new project.',
      'description': 'Ella shared your post.',
    },
    {
      'name': 'Scarlett',
      'post': 'Loving the new features in Flutter.',
      'description': 'Scarlett liked your post.',
    },
    {
      'name': 'Grace',
      'post': 'Cant wait for the weekend!',
      'description': 'Grace commented on your post.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        return notif.NotificationWidget(
          name: notifications[index]['name']!,
          post: notifications[index]['post']!,
          description: notifications[index]['description']!,
        );
      },
      separatorBuilder: (context, index) => const Divider(height: 1),
    );
  }
}