import 'package:flutter/material.dart';
import 'package:corpuz_comprog1/constants.dart';
import 'package:corpuz_comprog1/models/post_data.dart';
import 'package:corpuz_comprog1/screens/detail_screen.dart';
import 'package:corpuz_comprog1/widgets/custom_text.dart';
import 'package:corpuz_comprog1/widgets/post_media.dart';

class NewsfeedCard extends StatelessWidget {
  final PostData post;

  const NewsfeedCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620),
        child: Card(
          color: lightCream,
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: gardenGreen.withValues(alpha: 0.75)),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (context) => DetailScreen(post: post),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _DefaultAvatar(assetUrl: post.avatarAssetUrl),
                      const SizedBox(width: 12),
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
                            Row(
                              children: [
                                CustomText(
                                  text: post.date,
                                  fontSize: 12,
                                  color: darkBrown.withValues(alpha: 0.85),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.public,
                                  size: 14,
                                  color: gardenGreen,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.more_horiz, color: gardenGreen),
                    ],
                  ),
                  if (post.postContent.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    CustomText(
                      text: post.postContent,
                      fontSize: 14,
                      color: darkBrown,
                    ),
                  ],
                  if (post.postImageAssetUrl != null ||
                      post.postImageUrl != null ||
                      post.postVideoAssetUrl != null) ...[
                    const SizedBox(height: 12),
                    PostMedia(
                      imageAssetUrl: post.postImageAssetUrl,
                      imageUrl: post.postImageUrl,
                      videoAssetUrl: post.postVideoAssetUrl,
                    ),
                  ],
                  const SizedBox(height: 12),
                  Divider(
                    height: 1,
                    color: gardenGreen.withValues(alpha: 0.65),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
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
                      ],
                    ),
                  ),
                  Divider(
                    height: 1,
                    color: gardenGreen.withValues(alpha: 0.65),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const _DefaultAvatar(radius: 16),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          height: 38,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            color: lightCream,
                            borderRadius: BorderRadius.circular(19),
                            border: Border.all(color: gardenGreen),
                          ),
                          child: CustomText(
                            text: 'Write a comment...',
                            fontSize: 13,
                            color: darkBrown.withValues(alpha: 0.65),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const CustomText(
                    text: 'View all comments',
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: gardenGreen,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DefaultAvatar extends StatelessWidget {
  final String? assetUrl;
  final double radius;

  const _DefaultAvatar({this.assetUrl, this.radius = 20});

  @override
  Widget build(BuildContext context) {
    final hasAsset = assetUrl != null && assetUrl!.trim().isNotEmpty;
    return CircleAvatar(
      radius: radius,
      backgroundColor: gardenGreen,
      backgroundImage: hasAsset ? AssetImage(assetUrl!) : null,
      child: !hasAsset
          ? Icon(Icons.person, size: radius * 1.25, color: lightCream)
          : null,
    );
  }
}
