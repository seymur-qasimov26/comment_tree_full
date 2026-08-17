import 'package:flutter/material.dart';
import 'comment_data.dart';

/// Configuration class for customizing the comment tree widget
class CommentTreeConfig {
  /// Maximum number of lines to show before "Read more" link
  final int maxLinesBeforeExpand;

  /// Text for "Read more" link
  final String readMoreText;

  /// Text for "Read less" link
  final String readLessText;

  /// Text for "View more replies" button
  final String viewMoreRepliesText;

  /// Text for "Reply" button
  final String replyButtonText;

  /// Text for "Edit" menu item
  final String editText;

  /// Text for "Delete" menu item
  final String deleteText;

  /// Text for "Cancel" button
  final String cancelText;

  /// Text for "Save" button
  final String saveText;

  /// Text for "Replying to" above input
  final String replyingToText;

  /// Text for "Reply to" in node
  final String replyToText;

  /// Text for "No comments yet"
  final String noCommentsYetText;

  /// Text for "Load 1 more reply" in placeholder
  final String load1MoreReplyText;

  /// Text for "Load {0} more replies" in placeholder
  final String loadMoreRepliesText;

  /// Placeholder text for comment input
  final String commentInputPlaceholder;

  /// Text shown for anonymous users
  final String anonymousUserText;

  /// Whether to show like/dislike buttons
  final bool showReactions;

  /// Whether to show media attachments
  final bool showMedia;

  /// Whether to show reply button
  final bool showReplyButton;

  /// Whether to show edit/delete options for own comments
  final bool showEditDeleteOptions;

  /// Whether to enable audio recording
  final bool enableAudioRecording;

  /// Whether to enable video recording
  final bool enableVideoRecording;

  /// Whether to enable image picker
  final bool enableImagePicker;

  /// Maximum media items allowed per comment
  final int maxMediaItems;

  /// Avatar size
  final double avatarSize;

  /// Spacing between tree levels (indentation)
  final double levelSpacing;

  /// Corner radius for comment bubbles
  final double commentBorderRadius;

  /// Padding inside comment bubbles
  final EdgeInsets commentPadding;

  /// Custom avatar builder
  final Widget Function(String? imageUrl, String userName)? avatarBuilder;

  /// Custom time formatter
  final String Function(String time)? timeFormatter;

  /// Custom media preview builder
  final Widget Function(CommentMediaItem media)? mediaPreviewBuilder;

  /// Callback when upvote is tapped
  final Future<void> Function(String commentId)? onUpvote;

  /// Callback when downvote is tapped
  final Future<void> Function(String commentId)? onDownvote;

  /// Callback when reply is tapped
  final void Function(String commentId, String userName)? onReply;

  /// Callback when edit is tapped
  final void Function(String commentId, String content, List<CommentMediaItem>? media)? onEdit;

  /// Callback when delete is tapped
  final Future<void> Function(String commentId)? onDelete;

  /// Callback when "load more replies" is tapped
  final Future<void> Function(String parentId)? onLoadMoreReplies;

  /// Callback when a new comment is submitted
  final Future<void> Function(String content, List<CommentMediaItem>? media, String? replyToId)? onSubmitComment;

  const CommentTreeConfig({
    this.maxLinesBeforeExpand = 3,
    this.readMoreText = 'Read more',
    this.readLessText = 'Read less',
    this.viewMoreRepliesText = 'View more replies',
    this.replyButtonText = 'Reply',
    this.editText = 'Edit',
    this.deleteText = 'Delete',
    this.cancelText = 'Cancel',
    this.saveText = 'Save',
    this.replyingToText = 'Replying to',
    this.replyToText = 'Reply to',
    this.noCommentsYetText = 'No comments yet',
    this.load1MoreReplyText = 'Load 1 more reply',
    this.loadMoreRepliesText = 'Load {0} more replies',
    this.commentInputPlaceholder = 'Write a comment...',
    this.anonymousUserText = 'Anonymous User',
    this.showReactions = true,
    this.showMedia = true,
    this.showReplyButton = true,
    this.showEditDeleteOptions = true,
    this.enableAudioRecording = true,
    this.enableVideoRecording = true,
    this.enableImagePicker = true,
    this.maxMediaItems = 10,
    this.avatarSize = 36.0,
    this.levelSpacing = 40.0,
    this.commentBorderRadius = 14.0,
    this.commentPadding = const EdgeInsets.all(10.0),
    this.avatarBuilder,
    this.timeFormatter,
    this.mediaPreviewBuilder,
    this.onUpvote,
    this.onDownvote,
    this.onReply,
    this.onEdit,
    this.onDelete,
    this.onLoadMoreReplies,
    this.onSubmitComment,
  });

  CommentTreeConfig copyWith({
    int? maxLinesBeforeExpand,
    String? readMoreText,
    String? readLessText,
    String? viewMoreRepliesText,
    String? replyButtonText,
    String? editText,
    String? deleteText,
    String? cancelText,
    String? saveText,
    String? replyingToText,
    String? replyToText,
    String? noCommentsYetText,
    String? load1MoreReplyText,
    String? loadMoreRepliesText,
    String? commentInputPlaceholder,
    String? anonymousUserText,
    bool? showReactions,
    bool? showMedia,
    bool? showReplyButton,
    bool? showEditDeleteOptions,
    bool? enableAudioRecording,
    bool? enableVideoRecording,
    bool? enableImagePicker,
    int? maxMediaItems,
    double? avatarSize,
    double? levelSpacing,
    double? commentBorderRadius,
    EdgeInsets? commentPadding,
    Widget Function(String? imageUrl, String userName)? avatarBuilder,
    String Function(String time)? timeFormatter,
    Widget Function(CommentMediaItem media)? mediaPreviewBuilder,
    Future<void> Function(String commentId)? onUpvote,
    Future<void> Function(String commentId)? onDownvote,
    void Function(String commentId, String userName)? onReply,
    void Function(String commentId, String content, List<CommentMediaItem>? media)? onEdit,
    Future<void> Function(String commentId)? onDelete,
    Future<void> Function(String parentId)? onLoadMoreReplies,
    Future<void> Function(String content, List<CommentMediaItem>? media, String? replyToId)? onSubmitComment,
  }) {
    return CommentTreeConfig(
      maxLinesBeforeExpand: maxLinesBeforeExpand ?? this.maxLinesBeforeExpand,
      readMoreText: readMoreText ?? this.readMoreText,
      readLessText: readLessText ?? this.readLessText,
      viewMoreRepliesText: viewMoreRepliesText ?? this.viewMoreRepliesText,
      replyButtonText: replyButtonText ?? this.replyButtonText,
      editText: editText ?? this.editText,
      deleteText: deleteText ?? this.deleteText,
      cancelText: cancelText ?? this.cancelText,
      saveText: saveText ?? this.saveText,
      replyingToText: replyingToText ?? this.replyingToText,
      replyToText: replyToText ?? this.replyToText,
      noCommentsYetText: noCommentsYetText ?? this.noCommentsYetText,
      load1MoreReplyText: load1MoreReplyText ?? this.load1MoreReplyText,
      loadMoreRepliesText: loadMoreRepliesText ?? this.loadMoreRepliesText,
      commentInputPlaceholder: commentInputPlaceholder ?? this.commentInputPlaceholder,
      anonymousUserText: anonymousUserText ?? this.anonymousUserText,
      showReactions: showReactions ?? this.showReactions,
      showMedia: showMedia ?? this.showMedia,
      showReplyButton: showReplyButton ?? this.showReplyButton,
      showEditDeleteOptions: showEditDeleteOptions ?? this.showEditDeleteOptions,
      enableAudioRecording: enableAudioRecording ?? this.enableAudioRecording,
      enableVideoRecording: enableVideoRecording ?? this.enableVideoRecording,
      enableImagePicker: enableImagePicker ?? this.enableImagePicker,
      maxMediaItems: maxMediaItems ?? this.maxMediaItems,
      avatarSize: avatarSize ?? this.avatarSize,
      levelSpacing: levelSpacing ?? this.levelSpacing,
      commentBorderRadius: commentBorderRadius ?? this.commentBorderRadius,
      commentPadding: commentPadding ?? this.commentPadding,
      avatarBuilder: avatarBuilder ?? this.avatarBuilder,
      timeFormatter: timeFormatter ?? this.timeFormatter,
      mediaPreviewBuilder: mediaPreviewBuilder ?? this.mediaPreviewBuilder,
      onUpvote: onUpvote ?? this.onUpvote,
      onDownvote: onDownvote ?? this.onDownvote,
      onReply: onReply ?? this.onReply,
      onEdit: onEdit ?? this.onEdit,
      onDelete: onDelete ?? this.onDelete,
      onLoadMoreReplies: onLoadMoreReplies ?? this.onLoadMoreReplies,
      onSubmitComment: onSubmitComment ?? this.onSubmitComment,
    );
  }
}
