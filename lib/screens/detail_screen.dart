import 'package:flutter/material.dart';
import 'package:corpuz_comprog1/constants.dart';
import 'package:corpuz_comprog1/models/post_data.dart';
import 'package:corpuz_comprog1/widgets/custom_text.dart';
import 'package:corpuz_comprog1/widgets/post_media.dart';

class DetailScreen extends StatelessWidget {
  final PostData post;

  const DetailScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final hasMedia =
        post.postImageAssetUrl != null ||
        post.postImageUrl != null ||
        post.postVideoAssetUrl != null;

    return Scaffold(
      backgroundColor: lightCream,
      appBar: AppBar(
        backgroundColor: lightCream,
        foregroundColor: gardenGreen,
        title: CustomText(
          text: post.userName,
          fontSize: 18,
          color: darkBrown,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: ListView(
        children: [
          if (hasMedia)
            PostMedia(
              imageAssetUrl: post.postImageAssetUrl,
              imageUrl: post.postImageUrl,
              videoAssetUrl: post.postVideoAssetUrl,
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: gardenGreen,
                      backgroundImage: post.avatarAssetUrl == null
                          ? null
                          : AssetImage(post.avatarAssetUrl!),
                      child: post.avatarAssetUrl == null
                          ? const Icon(Icons.person, color: lightCream)
                          : null,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: post.userName,
                            fontSize: 15,
                            color: darkBrown,
                            fontWeight: FontWeight.bold,
                          ),
                          const SizedBox(height: 3),
                          CustomText(
                            text: post.date,
                            fontSize: 12,
                            color: darkBrown,
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.more_horiz, color: gardenGreen),
                  ],
                ),
                if (post.postContent.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  CustomText(
                    text: post.postContent,
                    fontSize: 15,
                    color: darkBrown,
                  ),
                ],
                const SizedBox(height: 18),
                const Divider(color: gardenGreen),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    AnimatedBuilder(
                      animation: post,
                      builder: (context, child) => TextButton.icon(
                        onPressed: post.toggleLike,
                        icon: Icon(
                          post.isLiked
                              ? Icons.thumb_up
                              : Icons.thumb_up_alt_outlined,
                          size: 18,
                          color: post.isLiked ? gardenGreen : darkBrown,
                        ),
                        label: CustomText(
                          text: '${post.numOfLikes}',
                          fontSize: 13,
                          color: darkBrown,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.comment,
                        size: 18,
                        color: gardenGreen,
                      ),
                      label: const CustomText(
                        text: 'Comment',
                        fontSize: 13,
                        color: darkBrown,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.share,
                        size: 18,
                        color: gardenGreen,
                      ),
                      label: const CustomText(
                        text: 'Share',
                        fontSize: 13,
                        color: darkBrown,
                      ),
                    ),
                  ],
                ),
                const Divider(color: gardenGreen),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
