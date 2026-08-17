import 'package:flutter/material.dart';
import '../models/comment_data.dart';
import '../models/comment_tree_config.dart';
import '../utils/comment_tree_theme.dart';
import 'expandable_text_widget.dart';
import 'media_preview_widgets.dart';

/// A single comment node in the tree, including its replies
class CommentNodeWidget extends StatelessWidget {
  final CommentData comment;
  final CommentTreeConfig config;
  final CommentTreeTheme theme;
  final String? currentUserId;
  final int level;
  final bool isExpanded;
  final VoidCallback onToggleExpanded;
  final Map<String, bool> expandedReplies;

  const CommentNodeWidget({
    super.key,
    required this.comment,
    required this.config,
    required this.theme,
    this.currentUserId,
    required this.level,
    required this.isExpanded,
    required this.onToggleExpanded,
    required this.expandedReplies,
  });

  bool get _isOwnComment =>
      currentUserId != null &&
      comment.authorUserId != null &&
      currentUserId == comment.authorUserId;

  @override
  Widget build(BuildContext context) {
    // Handle "load more" placeholder
    if (comment.isLoadMorePlaceholder) {
      return _buildLoadMoreButton(context);
    }

    final hasReplies = comment.replies != null && comment.replies!.isNotEmpty;
    final showAllReplies = isExpanded;
    final repliesToShow = hasReplies && !showAllReplies
        ? [comment.replies!.first]
        : (comment.replies ?? []);
    final replyCount = comment.replies?.length ?? 0;

    return Padding(
      padding: EdgeInsets.only(
        left: level > 0 ? config.levelSpacing : 0,
        bottom: 12.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Main comment
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tree line connector for nested comments
              if (level > 0)
                Container(
                  width: theme.treeLineWidth,
                  height: 40,
                  margin: const EdgeInsets.only(right: 8),
                  color: theme.treeLineColor,
                ),
              // Avatar
              _buildAvatar(),
              const SizedBox(width: 12),
              // Comment content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCommentBubble(context),
                    const SizedBox(height: 6),
                    _buildActionBar(context),
                  ],
                ),
              ),
            ],
          ),

          // Replies
          if (hasReplies)
            ...repliesToShow.map((reply) => CommentNodeWidget(
                  comment: reply,
                  config: config,
                  theme: theme,
                  currentUserId: currentUserId,
                  level: level + 1,
                  isExpanded: expandedReplies[reply.id] ?? false,
                  onToggleExpanded: () {},
                  expandedReplies: expandedReplies,
                )),

          // "View more replies" button
          if (hasReplies && !showAllReplies && replyCount > 1)
            Padding(
              padding: EdgeInsets.only(left: config.levelSpacing + 52),
              child: GestureDetector(
                onTap: onToggleExpanded,
                child: Text(
                  '${config.viewMoreRepliesText} (${replyCount - 1})',
                  style: theme.readMoreTextStyle ??
                      TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: theme.readMoreColor,
                      ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    if (config.avatarBuilder != null) {
      return config.avatarBuilder!(comment.userImage, comment.userName);
    }

    return CircleAvatar(
      radius: config.avatarSize / 2,
      backgroundColor: theme.userNameColor.withOpacity(0.1),
      backgroundImage:
          comment.userImage != null ? NetworkImage(comment.userImage!) : null,
      child: comment.userImage == null
          ? Text(
              comment.userName.isNotEmpty
                  ? comment.userName[0].toUpperCase()
                  : '?',
              style: TextStyle(
                color: theme.userNameColor,
                fontWeight: FontWeight.bold,
              ),
            )
          : null,
    );
  }

  Widget _buildCommentBubble(BuildContext context) {
    return Container(
      padding: config.commentPadding,
      decoration: BoxDecoration(
        color: theme.commentBackgroundColor,
        borderRadius: BorderRadius.circular(config.commentBorderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: username and time
          Row(
            children: [
              Expanded(
                child: Text(
                  comment.isAnonymous
                      ? config.anonymousUserText
                      : comment.userName,
                  style: theme.userNameTextStyle ??
                      TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: theme.userNameColor,
                      ),
                ),
              ),
              Text(
                config.timeFormatter?.call(comment.time) ?? comment.time,
                style: theme.timeTextStyle ??
                    TextStyle(fontSize: 11, color: theme.timeColor),
              ),
            ],
          ),

          // Reply-to indicator
          if (comment.replyTo != null && comment.replyTo!.isNotEmpty) ...[
            const SizedBox(height: 4),
            RichText(
              text: TextSpan(
                style: theme.commentTextStyle ??
                    TextStyle(fontSize: 12, color: theme.commentTextColor),
                children: [
                  TextSpan(
                    text: '${config.replyToText}: ',
                    style: TextStyle(color: theme.timeColor),
                  ),
                  TextSpan(
                    text: '@${comment.replyTo}',
                    style: TextStyle(
                      color: theme.userNameColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],

          // Comment text
          if (comment.content.isNotEmpty) ...[
            const SizedBox(height: 4),
            ExpandableTextWidget(
              text: comment.content,
              maxLines: config.maxLinesBeforeExpand,
              readMoreText: config.readMoreText,
              readLessText: config.readLessText,
              textStyle: theme.commentTextStyle ??
                  TextStyle(
                    fontSize: 13,
                    color: theme.commentTextColor,
                    height: 1.4,
                  ),
              linkColor: theme.readMoreColor,
            ),
          ],

          // Media attachments
          if (config.showMedia &&
              comment.mediaItems != null &&
              comment.mediaItems!.isNotEmpty) ...[
            const SizedBox(height: 8),
            MediaPreviewWidget(
              mediaItems: comment.mediaItems!,
              theme: theme,
              customBuilder: config.mediaPreviewBuilder,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12),
      child: Row(
        children: [
          // Upvote
          if (config.showReactions) ...[
            GestureDetector(
              onTap: () => config.onUpvote?.call(comment.id),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.arrow_upward,
                      size: 16, color: theme.reactionColor),
                  const SizedBox(width: 4),
                  Text(
                    '${comment.likes}',
                    style: theme.reactionTextStyle ??
                        TextStyle(fontSize: 12, color: theme.reactionColor),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),

            // Downvote
            GestureDetector(
              onTap: () => config.onDownvote?.call(comment.id),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.arrow_downward,
                      size: 16, color: theme.reactionColor),
                  const SizedBox(width: 4),
                  Text(
                    '${comment.dislikes}',
                    style: theme.reactionTextStyle ??
                        TextStyle(fontSize: 12, color: theme.reactionColor),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
          ],

          // Reply button
          if (config.showReplyButton)
            GestureDetector(
              onTap: () => config.onReply?.call(comment.id, comment.userName),
              child: Text(
                config.replyButtonText,
                style: TextStyle(
                  fontSize: 12,
                  color: theme.replyButtonColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

          // Edit/Delete menu for own comments
          if (config.showEditDeleteOptions && _isOwnComment) ...[
            const SizedBox(width: 4),
            PopupMenuButton<String>(
              icon: Icon(Icons.more_horiz,
                  size: 20, color: theme.reactionColor),
              onSelected: (value) {
                if (value == 'edit') {
                  config.onEdit?.call(
                      comment.id, comment.content, comment.mediaItems);
                } else if (value == 'delete') {
                  config.onDelete?.call(comment.id);
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'edit',
                  child: Text(config.editText),
                ),
                PopupMenuItem(
                  value: 'delete',
                  child: Text(config.deleteText),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildLoadMoreButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (comment.parentIdForLoadMore != null) {
          config.onLoadMoreReplies?.call(comment.parentIdForLoadMore!);
        }
      },
      child: Padding(
        padding: EdgeInsets.only(left: config.levelSpacing + 4),
        child: Text(
          comment.remainingReplies == 1
              ? config.load1MoreReplyText
              : config.loadMoreRepliesText.replaceAll('{0}', '${comment.remainingReplies}'),
          style: theme.readMoreTextStyle ??
              TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: theme.readMoreColor,
              ),
        ),
      ),
    );
  }
}
