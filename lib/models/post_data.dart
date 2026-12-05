import 'package:flutter/foundation.dart';

class PostData extends ChangeNotifier {
  final String id;
  final String userName;
  final String postContent;
  final String date;
  final String? avatarAssetUrl;
  final String? postImageAssetUrl;
  final String? postImageUrl;
  final String? postVideoAssetUrl;

  int _numOfLikes;
  bool _isLiked = false;

  PostData({
    required this.id,
    required this.userName,
    required this.postContent,
    required this.date,
    required int numOfLikes,
    this.avatarAssetUrl,
    this.postImageAssetUrl,
    this.postImageUrl,
    this.postVideoAssetUrl,
  }) : _numOfLikes = numOfLikes;

  int get numOfLikes => _numOfLikes;
  bool get isLiked => _isLiked;

  void toggleLike() {
    _isLiked = !_isLiked;
    _numOfLikes += _isLiked ? 1 : -1;
    notifyListeners();
  }
}

final List<PostData> feedPosts = [
  PostData(
    id: 'john-allen',
    userName: 'John Allen',
    postContent: 'Ganda dito kasing ganda nung nag post sa ilalim ko',
    date: '10 mins ago',
    numOfLikes: 54,
    avatarAssetUrl: 'assets/images/john_allen_profile.jpg',
    postVideoAssetUrl: 'assets/videos/john_allen_post.mp4',
  ),
  PostData(
    id: 'cyrus-ii',
    userName: 'Lheea',
    postContent: '3rd',
    date: '28 mins ago',
    numOfLikes: 138,
    postImageAssetUrl: 'assets/images/cyrus_ii.jpg',
  ),
  PostData(
    id: 'cyrus-iii',
    userName: 'Miguel',
    postContent: '',
    date: '1 hour ago',
    numOfLikes: 96,
    postImageAssetUrl: 'assets/images/cyrus_iii.jpg',
  ),
  PostData(
    id: 'jerrymie',
    userName: 'Jerrymie',
    postContent: '🔥🔥🔥',
    date: '2 hours ago',
    numOfLikes: 72,
    postImageAssetUrl: 'assets/images/jerrymie_motorcycle.jpg',
  ),
  PostData(
    id: 'sophia',
    userName: 'Sophia',
    postContent: '🤒🤮🤮',
    date: '3 hours ago',
    numOfLikes: 184,
  ),
  PostData(
    id: 'karl',
    userName: 'Karl',
    postContent: 'Photoshoot Class',
    date: '4 hours ago',
    numOfLikes: 65,
    postImageUrl:
        'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
  ),
  PostData(
    id: 'ashton',
    userName: 'Ashton',
    postContent: 'Pickle Ball?',
    date: '6 hours ago',
    numOfLikes: 241,
    postImageAssetUrl: 'assets/images/ashton_pickleball.jpg',
  ),
  PostData(
    id: 'jade-ashley',
    userName: 'Jade ashley',
    postContent: 'Miss kona sya 😃',
    date: 'Yesterday',
    numOfLikes: 119,
  ),
  PostData(
    id: 'jerome',
    userName: 'Jerome',
    postContent: 'alipin ni jazmine',
    date: 'Yesterday',
    numOfLikes: 88,
  ),
  PostData(
    id: 'king-rex',
    userName: 'King rex',
    postContent: 'tara shot 🍺🍻',
    date: 'December 1, 2026',
    numOfLikes: 420,
  ),
];

PostData postById(String id) => feedPosts.firstWhere((post) => post.id == id);
