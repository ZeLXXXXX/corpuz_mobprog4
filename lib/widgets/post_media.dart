import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:corpuz_comprog1/constants.dart';

class PostMedia extends StatelessWidget {
  final String? imageAssetUrl;
  final String? imageUrl;
  final String? videoAssetUrl;

  const PostMedia({
    super.key,
    this.imageAssetUrl,
    this.imageUrl,
    this.videoAssetUrl,
  });

  @override
  Widget build(BuildContext context) {
    if (videoAssetUrl != null && videoAssetUrl!.trim().isNotEmpty) {
      return _PostVideo(assetUrl: videoAssetUrl!);
    }

    final hasAsset = imageAssetUrl != null && imageAssetUrl!.trim().isNotEmpty;
    final hasNetworkImage = imageUrl != null && imageUrl!.trim().isNotEmpty;
    if (!hasAsset && !hasNetworkImage) return const SizedBox.shrink();

    final image = hasAsset
        ? Image.asset(
            imageAssetUrl!,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const Center(
              child: Icon(Icons.image_not_supported, color: darkBrown),
            ),
          )
        : Image.network(
            imageUrl!,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const Center(
              child: Icon(Icons.image_not_supported, color: darkBrown),
            ),
          );

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: AspectRatio(aspectRatio: 16 / 9, child: image),
    );
  }
}

class _PostVideo extends StatefulWidget {
  final String assetUrl;

  const _PostVideo({required this.assetUrl});

  @override
  State<_PostVideo> createState() => _PostVideoState();
}

class _PostVideoState extends State<_PostVideo> {
  late final VideoPlayerController _controller;
  late final Future<void> _initialization;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.assetUrl);
    _initialization = _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: FutureBuilder<void>(
        future: _initialization,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return AspectRatio(
              aspectRatio: 16 / 9,
              child: ColoredBox(
                color: lightCream,
                child: Center(
                  child: Text(
                    'Unable to load video: ${snapshot.error}',
                    style: const TextStyle(color: darkBrown),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            );
          }
          if (snapshot.connectionState != ConnectionState.done) {
            return const AspectRatio(
              aspectRatio: 16 / 9,
              child: Center(
                child: CircularProgressIndicator(color: gardenGreen),
              ),
            );
          }

          final aspectRatio = _controller.value.aspectRatio;
          return AspectRatio(
            aspectRatio: aspectRatio > 0 ? aspectRatio : 16 / 9,
            child: Stack(
              alignment: Alignment.center,
              children: [
                VideoPlayer(_controller),
                ValueListenableBuilder<VideoPlayerValue>(
                  valueListenable: _controller,
                  builder: (context, value, child) => IconButton.filled(
                    onPressed: value.isPlaying
                        ? _controller.pause
                        : _controller.play,
                    style: IconButton.styleFrom(
                      backgroundColor: gardenGreen,
                      foregroundColor: lightCream,
                    ),
                    icon: Icon(
                      value.isPlaying ? Icons.pause : Icons.play_arrow,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
