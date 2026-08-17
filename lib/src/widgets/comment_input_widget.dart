import 'package:flutter/material.dart';
import '../models/comment_data.dart';
import '../models/comment_tree_config.dart';
import '../utils/comment_tree_theme.dart';

/// A customizable comment input widget with media attachment support
class CommentInputWidget extends StatefulWidget {
  /// Configuration for the comment tree
  final CommentTreeConfig config;

  /// Theme configuration
  final CommentTreeTheme? theme;

  /// ID of the comment being replied to (if any)
  final String? replyToId;

  /// Name of the user being replied to (if any)
  final String? replyToName;

  /// Callback when reply is cancelled
  final VoidCallback? onCancelReply;

  /// Whether to autofocus the input field
  final bool autofocus;

  /// Custom media picker callback (returns list of media items)
  final Future<List<CommentMediaItem>?> Function()? onPickMedia;

  /// Custom audio recorder callback (returns audio file path)
  final Future<String?> Function()? onRecordAudio;

  /// Custom video recorder callback (returns video file path)
  final Future<String?> Function()? onRecordVideo;

  const CommentInputWidget({
    super.key,
    required this.config,
    this.theme,
    this.replyToId,
    this.replyToName,
    this.onCancelReply,
    this.autofocus = false,
    this.onPickMedia,
    this.onRecordAudio,
    this.onRecordVideo,
  });

  @override
  State<CommentInputWidget> createState() => _CommentInputWidgetState();
}

class _CommentInputWidgetState extends State<CommentInputWidget> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final List<CommentMediaItem> _selectedMedia = [];
  bool _isSending = false;

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _handlePickMedia() async {
    if (widget.onPickMedia != null) {
      final media = await widget.onPickMedia!();
      if (media != null && media.isNotEmpty) {
        setState(() {
          _selectedMedia.addAll(media);
        });
      }
    }
  }

  Future<void> _handleRecordAudio() async {
    if (widget.onRecordAudio != null) {
      final audioPath = await widget.onRecordAudio!();
      if (audioPath != null) {
        setState(() {
          _selectedMedia.add(CommentMediaItem(
            type: 'audio',
            url: audioPath,
          ));
        });
      }
    }
  }

  Future<void> _handleRecordVideo() async {
    if (widget.onRecordVideo != null) {
      final videoPath = await widget.onRecordVideo!();
      if (videoPath != null) {
        setState(() {
          _selectedMedia.add(CommentMediaItem(
            type: 'video',
            url: videoPath,
          ));
        });
      }
    }
  }

  void _removeMedia(int index) {
    setState(() {
      _selectedMedia.removeAt(index);
    });
  }

  Future<void> _handleSubmit() async {
    final content = _controller.text.trim();
    
    if (content.isEmpty && _selectedMedia.isEmpty) {
      return;
    }

    setState(() {
      _isSending = true;
    });

    try {
      await widget.config.onSubmitComment?.call(
        content,
        _selectedMedia.isNotEmpty ? _selectedMedia : null,
        widget.replyToId,
      );

      _controller.clear();
      setState(() {
        _selectedMedia.clear();
        _isSending = false;
      });

      if (widget.replyToId != null) {
        widget.onCancelReply?.call();
      }
    } catch (e) {
      setState(() {
        _isSending = false;
      });
      // Error handling can be customized via config
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme ??
        CommentTreeTheme.fromBrightness(Theme.of(context).brightness);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Reply indicator
            if (widget.replyToName != null) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: theme.commentBackgroundColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${widget.config.replyingToText} ${widget.replyToName}',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.userNameColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: widget.onCancelReply,
                      child: Icon(
                        Icons.close,
                        size: 18,
                        color: theme.reactionColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],

            // Media preview
            if (_selectedMedia.isNotEmpty) ...[
              SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _selectedMedia.length,
                  itemBuilder: (context, index) {
                    return _buildMediaThumbnail(_selectedMedia[index], index);
                  },
                ),
              ),
              const SizedBox(height: 12),
            ],

            // Input field and actions
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Media buttons
                if (widget.config.enableImagePicker && widget.onPickMedia != null)
                  IconButton(
                    icon: Icon(Icons.image, color: theme.userNameColor),
                    onPressed: _isSending ? null : _handlePickMedia,
                  ),
                if (widget.config.enableAudioRecording && widget.onRecordAudio != null)
                  IconButton(
                    icon: Icon(Icons.mic, color: theme.userNameColor),
                    onPressed: _isSending ? null : _handleRecordAudio,
                  ),
                if (widget.config.enableVideoRecording && widget.onRecordVideo != null)
                  IconButton(
                    icon: Icon(Icons.videocam, color: theme.userNameColor),
                    onPressed: _isSending ? null : _handleRecordVideo,
                  ),

                // Text input
                Expanded(
                  child: TextField(
                    controller: _controller,
                    focusNode: _focusNode,
                    autofocus: widget.autofocus,
                    maxLines: null,
                    keyboardType: TextInputType.multiline,
                    decoration: InputDecoration(
                      hintText: widget.config.commentInputPlaceholder,
                      hintStyle: TextStyle(color: theme.timeColor),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide(color: theme.treeLineColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide(color: theme.treeLineColor),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide(color: theme.userNameColor),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),

                const SizedBox(width: 8),

                // Send button
                GestureDetector(
                  onTap: (_controller.text.trim().isEmpty && _selectedMedia.isEmpty) || _isSending
                      ? null
                      : _handleSubmit,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: (_controller.text.trim().isEmpty && _selectedMedia.isEmpty) || _isSending
                          ? theme.treeLineColor
                          : theme.userNameColor,
                      shape: BoxShape.circle,
                    ),
                    child: _isSending
                        ? const Padding(
                            padding: EdgeInsets.all(12),
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : const Icon(
                            Icons.send,
                            color: Colors.white,
                            size: 20,
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMediaThumbnail(CommentMediaItem media, int index) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 80,
              height: 80,
              color: Colors.grey[300],
              child: _buildMediaIcon(media),
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: GestureDetector(
              onTap: () => _removeMedia(index),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close,
                  size: 14,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMediaIcon(CommentMediaItem media) {
    switch (media.type.toLowerCase()) {
      case 'image':
        return media.isLocalPath
            ? Image.network(media.resolvedPath, fit: BoxFit.cover)
            : Image.network(media.url, fit: BoxFit.cover);
      case 'video':
        return const Icon(Icons.videocam, size: 32, color: Colors.grey);
      case 'audio':
        return const Icon(Icons.audiotrack, size: 32, color: Colors.grey);
      default:
        return const Icon(Icons.attachment, size: 32, color: Colors.grey);
    }
  }
}
