import 'package:flutter/material.dart';
import 'package:corpuz_comprog1/models/post_data.dart';
import 'package:corpuz_comprog1/screens/detail_screen.dart';
import 'package:corpuz_comprog1/widgets/notification_card.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        'John Allen liked your post',
        'Reacted to your latest feed update.',
        '2m ago',
        Icons.thumb_up,
        true,
        'john-allen',
      ),
      (
        'Lheea commented on a photo',
        '"3rd"',
        '8m ago',
        Icons.comment,
        true,
        'cyrus-ii',
      ),
      (
        'Miguel posted a new update',
        'Posted a photo.',
        '15m ago',
        Icons.hiking,
        true,
        'cyrus-iii',
      ),
      (
        'Jerrymie shared a post',
        '"🔥🔥🔥"',
        '25m ago',
        Icons.repeat,
        false,
        'jerrymie',
      ),
      (
        'Sophia updated her status',
        '"🤒🤮🤮"',
        '40m ago',
        Icons.sentiment_very_dissatisfied,
        true,
        'sophia',
      ),
      (
        'Karl posted a photo',
        '"Photoshoot Class"',
        '1h ago',
        Icons.camera_alt,
        false,
        'karl',
      ),
      (
        'Ashton shared a post',
        '"Pickle Ball?"',
        '1h ago',
        Icons.share,
        false,
        'ashton',
      ),
      (
        'Jade ashley posted an update',
        '"Miss kona sya 😃"',
        '2h ago',
        Icons.favorite,
        false,
        'jade-ashley',
      ),
      (
        'Jerome posted a text update',
        '"alipin ni jazmine"',
        '3h ago',
        Icons.chat_bubble_outline,
        false,
        'jerome',
      ),
      (
        'King rex posted an update',
        '"tara shot 🍺🍻"',
        '4h ago',
        Icons.local_bar,
        false,
        'king-rex',
      ),
      (
        'John allen followed you',
        'Started following your Instagram profile.',
        '5h ago',
        Icons.person_add,
        false,
        'john-allen',
      ),
      (
        'Lheea liked your comment',
        'Liked your reply on the feed.',
        '6h ago',
        Icons.thumb_up_alt_outlined,
        false,
        'cyrus-ii',
      ),
      (
        'Miguel mentioned you',
        'Tagged you in a hiking post.',
        '8h ago',
        Icons.alternate_email,
        false,
        'cyrus-iii',
      ),
      (
        'Jerrymie reacted to a post',
        'Sent a reaction to a recent post.',
        '10h ago',
        Icons.emoji_emotions,
        false,
        'jerrymie',
      ),
      (
        'Sophia viewed your profile',
        'Checked out your recent activity.',
        '12h ago',
        Icons.visibility,
        false,
        'sophia',
      ),
      (
        'Karl saved a post',
        'Bookmarked a post from Photoshoot Class.',
        '14h ago',
        Icons.bookmark,
        false,
        'karl',
      ),
      (
        'Ashton replied to a comment',
        'Replied on a shared post thread.',
        '1d ago',
        Icons.reply,
        false,
        'ashton',
      ),
      (
        'Jade ashley liked 2 posts',
        'Reacted to your timeline posts.',
        '1d ago',
        Icons.favorite_border,
        false,
        'jade-ashley',
      ),
      (
        'Jerome sent a connection note',
        'Added you to his close circle.',
        '2d ago',
        Icons.people,
        false,
        'jerome',
      ),
      (
        'King rex joined the thread',
        'Active in tonight\'s feed discussion.',
        '2d ago',
        Icons.notifications_active,
        false,
        'king-rex',
      ),
    ];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 10),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final post = postById(item.$6);
        return NotificationCard(
          title: item.$1,
          subtitle: item.$2,
          timeAgo: item.$3,
          icon: item.$4,
          isUnread: item.$5,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => DetailScreen(post: post),
              ),
            );
          },
          avatarAssetUrl: item.$1.toLowerCase().startsWith('john allen')
              ? 'assets/images/john_allen_profile.jpg'
              : null,
        );
      },
    );
  }
}
