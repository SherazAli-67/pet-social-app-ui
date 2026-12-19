import 'package:flutter/foundation.dart';
import 'package:pet_social_app_ui/core/app_data.dart';
import 'package:pet_social_app_ui/core/models/post_model.dart';

class SocialFeedProvider extends ChangeNotifier {
  final List<PostModel> _posts = [...AppData.posts];

  List<PostModel> get posts => List.unmodifiable(_posts);

  void toggleLike(String id) {
    final index = _posts.indexWhere((post)=> post.id == id);
    if (index < 0) return;
    final post = _posts[index];
    _posts[index] = post.copyWith(isLiked: !post.isLiked, likes: post.isLiked ? post.likes - 1 : post.likes + 1,);
    notifyListeners();
  }

  void likePost(String id) {
    final index = _posts.indexWhere((post)=> post.id == id);
    if (index < 0) return;
    final post = _posts[index];
    if (post.isLiked) return;
    _posts[index] = post.copyWith(isLiked: true, likes: post.likes + 1,);
    notifyListeners();
  }

  void toggleBookmark(String id) {
    final index = _posts.indexWhere((post)=> post.id == id);
    if (index < 0) return;
    final post = _posts[index];
    _posts[index] = post.copyWith(isBookmarked: !post.isBookmarked,);
    notifyListeners();
  }
}
