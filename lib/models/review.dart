/// Model class for a review (restaurant or dish review)
class Review {
  final String id;
  final String userId;
  final String userName;
  final String? userAvatarUrl;
  final double rating;
  final String? comment;
  final List<String> photoUrls;
  final DateTime createdAt;
  final String reviewType; // 'restaurant' or 'dish'
  final String targetId; // restaurant ID or dish ID

  Review({
    required this.id,
    required this.userId,
    required this.userName,
    this.userAvatarUrl,
    required this.rating,
    this.comment,
    this.photoUrls = const [],
    required this.createdAt,
    required this.reviewType,
    required this.targetId,
  });

  /// Create a copy of this review with some fields replaced
  Review copyWith({
    String? id,
    String? userId,
    String? userName,
    String? userAvatarUrl,
    double? rating,
    String? comment,
    List<String>? photoUrls,
    DateTime? createdAt,
    String? reviewType,
    String? targetId,
  }) {
    return Review(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userAvatarUrl: userAvatarUrl ?? this.userAvatarUrl,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
      photoUrls: photoUrls ?? this.photoUrls,
      createdAt: createdAt ?? this.createdAt,
      reviewType: reviewType ?? this.reviewType,
      targetId: targetId ?? this.targetId,
    );
  }

  /// Check if the review has a comment
  bool get hasComment => comment != null && comment!.trim().isNotEmpty;

  /// Check if the review has photos
  bool get hasPhotos => photoUrls.isNotEmpty;

  /// Get formatted date string
  String get formattedDate {
    final now = DateTime.now();
    final difference = now.difference(createdAt);

    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago';
    } else {
      return 'Just now';
    }
  }
}
