import 'package:flutter/material.dart';

/// Theme configuration for the comment tree widget
class CommentTreeTheme {
  /// Background color for comment bubbles
  final Color commentBackgroundColor;

  /// Text color for comment content
  final Color commentTextColor;

  /// Color for user names
  final Color userNameColor;

  /// Color for timestamps
  final Color timeColor;

  /// Color for "Read more" links
  final Color readMoreColor;

  /// Color for reaction buttons
  final Color reactionColor;

  /// Color for active/selected reaction buttons
  final Color reactionActiveColor;

  /// Color for reply button
  final Color replyButtonColor;

  /// Color for the tree lines connecting comments
  final Color treeLineColor;

  /// Width of tree lines
  final double treeLineWidth;

  /// Color for media preview overlays
  final Color mediaOverlayColor;

  /// Text style for comment content
  final TextStyle? commentTextStyle;

  /// Text style for user names
  final TextStyle? userNameTextStyle;

  /// Text style for timestamps
  final TextStyle? timeTextStyle;

  /// Text style for "Read more" links
  final TextStyle? readMoreTextStyle;

  /// Text style for reaction counts
  final TextStyle? reactionTextStyle;

  const CommentTreeTheme({
    this.commentBackgroundColor = const Color(0xFFF5F5F5),
    this.commentTextColor = const Color(0xFF000000),
    this.userNameColor = const Color(0xFF1976D2),
    this.timeColor = const Color(0xFF757575),
    this.readMoreColor = const Color(0xFF1976D2),
    this.reactionColor = const Color(0xFF757575),
    this.reactionActiveColor = const Color(0xFF1976D2),
    this.replyButtonColor = const Color(0xFF757575),
    this.treeLineColor = const Color(0xFFE0E0E0),
    this.treeLineWidth = 2.0,
    this.mediaOverlayColor = const Color(0x80000000),
    this.commentTextStyle,
    this.userNameTextStyle,
    this.timeTextStyle,
    this.readMoreTextStyle,
    this.reactionTextStyle,
  });

  /// Creates a dark theme variant
  factory CommentTreeTheme.dark() {
    return const CommentTreeTheme(
      commentBackgroundColor: Color(0xFF424242),
      commentTextColor: Color(0xFFFFFFFF),
      userNameColor: Color(0xFF64B5F6),
      timeColor: Color(0xFFBDBDBD),
      readMoreColor: Color(0xFF64B5F6),
      reactionColor: Color(0xFFBDBDBD),
      reactionActiveColor: Color(0xFF64B5F6),
      replyButtonColor: Color(0xFFBDBDBD),
      treeLineColor: Color(0xFF616161),
    );
  }

  /// Creates a theme based on the current brightness
  factory CommentTreeTheme.fromBrightness(Brightness brightness) {
    return brightness == Brightness.dark
        ? CommentTreeTheme.dark()
        : const CommentTreeTheme();
  }

  CommentTreeTheme copyWith({
    Color? commentBackgroundColor,
    Color? commentTextColor,
    Color? userNameColor,
    Color? timeColor,
    Color? readMoreColor,
    Color? reactionColor,
    Color? reactionActiveColor,
    Color? replyButtonColor,
    Color? treeLineColor,
    double? treeLineWidth,
    Color? mediaOverlayColor,
    TextStyle? commentTextStyle,
    TextStyle? userNameTextStyle,
    TextStyle? timeTextStyle,
    TextStyle? readMoreTextStyle,
    TextStyle? reactionTextStyle,
  }) {
    return CommentTreeTheme(
      commentBackgroundColor: commentBackgroundColor ?? this.commentBackgroundColor,
      commentTextColor: commentTextColor ?? this.commentTextColor,
      userNameColor: userNameColor ?? this.userNameColor,
      timeColor: timeColor ?? this.timeColor,
      readMoreColor: readMoreColor ?? this.readMoreColor,
      reactionColor: reactionColor ?? this.reactionColor,
      reactionActiveColor: reactionActiveColor ?? this.reactionActiveColor,
      replyButtonColor: replyButtonColor ?? this.replyButtonColor,
      treeLineColor: treeLineColor ?? this.treeLineColor,
      treeLineWidth: treeLineWidth ?? this.treeLineWidth,
      mediaOverlayColor: mediaOverlayColor ?? this.mediaOverlayColor,
      commentTextStyle: commentTextStyle ?? this.commentTextStyle,
      userNameTextStyle: userNameTextStyle ?? this.userNameTextStyle,
      timeTextStyle: timeTextStyle ?? this.timeTextStyle,
      readMoreTextStyle: readMoreTextStyle ?? this.readMoreTextStyle,
      reactionTextStyle: reactionTextStyle ?? this.reactionTextStyle,
    );
  }
}
