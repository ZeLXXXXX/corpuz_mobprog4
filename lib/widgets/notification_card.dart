import 'package:flutter/material.dart';
import 'package:corpuz_comprog1/constants.dart';
import 'package:corpuz_comprog1/widgets/custom_text.dart';

class NotificationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String timeAgo;
  final IconData icon;
  final bool isUnread;
  final String? avatarUrl;
  final String? avatarAssetUrl;
  final VoidCallback? onTap;

  const NotificationCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.timeAgo,
    this.icon = Icons.notifications,
    this.isUnread = false,
    this.avatarUrl,
    this.avatarAssetUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620),
        child: Card(
          color: isUnread ? gardenGreen : lightCream,
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: isUnread
                  ? gardenGreen
                  : gardenGreen.withValues(alpha: 0.45),
              width: 1,
            ),
          ),
          child: ListTile(
            onTap: onTap,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 6,
            ),
            leading: Stack(
              clipBehavior: Clip.none,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: lightCream,
                  backgroundImage:
                      avatarAssetUrl != null &&
                          avatarAssetUrl!.trim().isNotEmpty
                      ? AssetImage(avatarAssetUrl!)
                      : avatarUrl != null && avatarUrl!.trim().isNotEmpty
                      ? NetworkImage(avatarUrl!)
                      : null,
                  child:
                      (avatarAssetUrl == null ||
                              avatarAssetUrl!.trim().isEmpty) &&
                          (avatarUrl == null || avatarUrl!.trim().isEmpty)
                      ? const Icon(Icons.person, color: gardenGreen, size: 22)
                      : null,
                ),
                Positioned(
                  right: -2,
                  bottom: -2,
                  child: CircleAvatar(
                    radius: 11,
                    backgroundColor: lightCream,
                    child: Icon(icon, color: gardenGreen, size: 13),
                  ),
                ),
              ],
            ),
            title: CustomText(
              text: title,
              fontSize: 14,
              color: isUnread ? lightCream : darkBrown,
              fontWeight: FontWeight.bold,
              fontFamily: 'Frutiger',
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: CustomText(
                text: subtitle,
                fontSize: 12,
                color: isUnread
                    ? lightCream.withValues(alpha: 0.85)
                    : darkBrown.withValues(alpha: 0.85),
                fontFamily: 'Frutiger',
              ),
            ),
            trailing: CustomText(
              text: timeAgo,
              fontSize: 11,
              color: isUnread ? lightCream : darkBrown,
              fontFamily: 'Frutiger',
            ),
          ),
        ),
      ),
    );
  }
}
