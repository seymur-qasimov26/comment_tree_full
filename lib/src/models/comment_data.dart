/// Model class representing a single comment in the tree
class CommentData {
  /// Unique identifier for the comment
  final String id;

  /// Author's display name
  final String userName;

  /// Author's profile image URL or path
  final String? userImage;

  /// Timestamp or formatted time string
  final String time;

  /// Comment text content
  final String content;

  /// Number of upvotes/likes
  final int likes;

  /// Number of downvotes/dislikes
  final int dislikes;

  /// User ID of the comment author (for permission checks)
  final String? authorUserId;

  /// Username this comment is replying to (if any)
  final String? replyTo;

  /// List of media items attached to this comment
  final List<CommentMediaItem>? mediaItems;

  /// List of child comments (replies)
  final List<CommentData>? replies;

  /// Number of remaining replies that can be loaded
  final int? remainingReplies;

  /// Whether this is a placeholder for "load more" action
  final bool isLoadMorePlaceholder;

  /// Parent comment ID for loading more replies
  final String? parentIdForLoadMore;

  /// Whether the comment author is anonymous
  final bool isAnonymous;

  /// Custom data that can be attached to the comment
  final Map<String, dynamic>? customData;

  const CommentData({
    required this.id,
    required this.userName,
    this.userImage,
    required this.time,
    required this.content,
    this.likes = 0,
    this.dislikes = 0,
    this.authorUserId,
    this.replyTo,
    this.mediaItems,
    this.replies,
    this.remainingReplies,
    this.isLoadMorePlaceholder = false,
    this.parentIdForLoadMore,
    this.isAnonymous = false,
    this.customData,
  });

  /// Creates a copy of this comment with updated fields
  CommentData copyWith({
    String? id,
    String? userName,
    String? userImage,
    String? time,
    String? content,
    int? likes,
    int? dislikes,
    String? authorUserId,
    String? replyTo,
    List<CommentMediaItem>? mediaItems,
    List<CommentData>? replies,
    int? remainingReplies,
    bool? isLoadMorePlaceholder,
    String? parentIdForLoadMore,
    bool? isAnonymous,
    Map<String, dynamic>? customData,
  }) {
    return CommentData(
      id: id ?? this.id,
      userName: userName ?? this.userName,
      userImage: userImage ?? this.userImage,
      time: time ?? this.time,
      content: content ?? this.content,
      likes: likes ?? this.likes,
      dislikes: dislikes ?? this.dislikes,
      authorUserId: authorUserId ?? this.authorUserId,
      replyTo: replyTo ?? this.replyTo,
      mediaItems: mediaItems ?? this.mediaItems,
      replies: replies ?? this.replies,
      remainingReplies: remainingReplies ?? this.remainingReplies,
      isLoadMorePlaceholder: isLoadMorePlaceholder ?? this.isLoadMorePlaceholder,
      parentIdForLoadMore: parentIdForLoadMore ?? this.parentIdForLoadMore,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      customData: customData ?? this.customData,
    );
  }
}

/// Represents a media item (image, video, or audio) attached to a comment
class CommentMediaItem {
  /// Type of media: 'image', 'video', or 'audio'
  final String type;

  /// Main URL or file path for the media
  final String url;

  /// Thumbnail URL (for videos)
  final String? thumbnailUrl;

  /// 480p quality URL (for videos)
  final String? video480pUrl;

  /// 720p quality URL (for videos)
  final String? video720pUrl;

  /// Duration of audio/video in seconds
  final int? durationSeconds;

  const CommentMediaItem({
    required this.type,
    required this.url,
    this.thumbnailUrl,
    this.video480pUrl,
    this.video720pUrl,
    this.durationSeconds,
  });

  /// Whether this is a local file path (starts with 'file:')
  bool get isLocalPath => url.startsWith('file:');

  /// Resolved path (removes 'file:' prefix if present)
  String get resolvedPath => isLocalPath ? url.replaceFirst('file:', '') : url;

  CommentMediaItem copyWith({
    String? type,
    String? url,
    String? thumbnailUrl,
    String? video480pUrl,
    String? video720pUrl,
    int? durationSeconds,
  }) {
    return CommentMediaItem(
      type: type ?? this.type,
      url: url ?? this.url,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      video480pUrl: video480pUrl ?? this.video480pUrl,
      video720pUrl: video720pUrl ?? this.video720pUrl,
      durationSeconds: durationSeconds ?? this.durationSeconds,
    );
  }
}
