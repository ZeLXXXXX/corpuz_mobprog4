import 'package:flutter/material.dart';
import 'package:corpuz_comprog1/models/post_data.dart';
import 'package:corpuz_comprog1/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 10),
      itemCount: feedPosts.length,
      itemBuilder: (context, index) => NewsfeedCard(post: feedPosts[index]),
    );
  }
}
