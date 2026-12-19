class PostModel {
  final String id;
  final String authorName;
  final String authorAvatar;
  final String image;
  final String caption;
  final String timeLabel;
  final int likes;
  final int comments;
  final int shares;
  final bool isLiked;
  final bool isBookmarked;

  const PostModel({required this.id, required this.authorName, required this.authorAvatar, required this.image, required this.caption, required this.timeLabel, required this.likes, required this.comments, required this.shares, required this.isLiked, required this.isBookmarked,});

  PostModel copyWith({int? likes, bool? isLiked, bool? isBookmarked,}) => PostModel(id: id, authorName: authorName, authorAvatar: authorAvatar, image: image, caption: caption, timeLabel: timeLabel, likes: likes ?? this.likes, comments: comments, shares: shares, isLiked: isLiked ?? this.isLiked, isBookmarked: isBookmarked ?? this.isBookmarked,);
}
