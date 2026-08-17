import 'package:flutter/material.dart';
import '../models/comment_data.dart';
import '../models/comment_tree_config.dart';
import '../utils/comment_tree_theme.dart';
import 'comment_node_widget.dart';

/// A customizable comment tree widget with support for nested replies,
/// media attachments, reactions, and more.
class CommentTreeWidget extends StatefulWidget {
  /// List of root-level comments
  final List<CommentData> comments;

  /// Configuration for the comment tree
  final CommentTreeConfig config;

  /// Theme configuration
  final CommentTreeTheme? theme;

  /// Current user ID (for permission checks)
  final String? currentUserId;

  /// Whether to show loading indicator
  final bool isLoading;

  /// Custom loading widget
  final Widget? loadingWidget;

  /// Custom empty state widget
  final Widget? emptyWidget;

  /// Scroll controller for the list
  final ScrollController? scrollController;

  /// Callback when scrolled to bottom (for pagination)
  final VoidCallback? onScrollToBottom;

  /// Padding around the comment list
  final EdgeInsets? padding;

  const CommentTreeWidget({
    super.key,
    required this.comments,
    required this.config,
    this.theme,
    this.currentUserId,
    this.isLoading = false,
    this.loadingWidget,
    this.emptyWidget,
    this.scrollController,
    this.onScrollToBottom,
    this.padding,
  });

  @override
  State<CommentTreeWidget> createState() => _CommentTreeWidgetState();
}

class _CommentTreeWidgetState extends State<CommentTreeWidget> {
  late ScrollController _scrollController;
  final Map<String, bool> _expandedComments = {};

  @override
  void initState() {
    super.initState();
    _scrollController = widget.scrollController ?? ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    if (widget.scrollController == null) {
      _scrollController.dispose();
    }
    super.dispose();
  }

  void _onScroll() {
    if (widget.onScrollToBottom != null &&
        _scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200) {
      widget.onScrollToBottom!();
    }
  }

  void _toggleExpanded(String commentId) {
    setState(() {
      _expandedComments[commentId] = !(_expandedComments[commentId] ?? false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme ??
        CommentTreeTheme.fromBrightness(Theme.of(context).brightness);

    if (widget.isLoading && widget.comments.isEmpty) {
      return Center(
        child: widget.loadingWidget ?? const CircularProgressIndicator(),
      );
    }

    if (widget.comments.isEmpty) {
      return Center(
        child: widget.emptyWidget ??
            Padding(
              padding: const EdgeInsets.all(32.0),
              child: Text(
                widget.config.noCommentsYetText,
                style: TextStyle(
                  color: theme.timeColor,
                  fontSize: 16,
                ),
              ),
            ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: widget.padding ?? const EdgeInsets.all(16.0),
      itemCount: widget.comments.length + (widget.isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= widget.comments.length) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: widget.loadingWidget ?? const CircularProgressIndicator(),
            ),
          );
        }

        final comment = widget.comments[index];
        return CommentNodeWidget(
          comment: comment,
          config: widget.config,
          theme: theme,
          currentUserId: widget.currentUserId,
          level: 0,
          isExpanded: _expandedComments[comment.id] ?? false,
          onToggleExpanded: () => _toggleExpanded(comment.id),
          expandedReplies: _expandedComments,
        );
      },
    );
  }
}
