import 'package:flutter/material.dart';
import '../models/comment_data.dart';
import '../utils/comment_tree_theme.dart';

/// Widget for displaying media attachments in comments
class MediaPreviewWidget extends StatelessWidget {
  final List<CommentMediaItem> mediaItems;
  final CommentTreeTheme theme;
  final Widget Function(CommentMediaItem media)? customBuilder;

  const MediaPreviewWidget({
    super.key,
    required this.mediaItems,
    required this.theme,
    this.customBuilder,
  });

  @override
  Widget build(BuildContext context) {
    if (mediaItems.isEmpty) return const SizedBox.shrink();

    // Single media item - show full width
    if (mediaItems.length == 1) {
      return _buildSingleMedia(mediaItems.first);
    }

    // Multiple media items - show horizontal scrollable list
    return SizedBox(
      height: 170,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: mediaItems.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(right: index < mediaItems.length - 1 ? 8 : 0),
            child: _buildCompactMedia(mediaItems[index]),
          );
        },
      ),
    );
  }

  Widget _buildSingleMedia(CommentMediaItem media) {
    if (customBuilder != null) {
      return customBuilder!(media);
    }

    switch (media.type.toLowerCase()) {
      case 'image':
        return _buildImagePreview(media, fullWidth: true);
      case 'video':
        return _buildVideoPreview(media, fullWidth: true);
      case 'audio':
        return _buildAudioPreview(media);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildCompactMedia(CommentMediaItem media) {
    if (customBuilder != null) {
      return SizedBox(
        width: 150,
        child: customBuilder!(media),
      );
    }

    switch (media.type.toLowerCase()) {
      case 'image':
        return _buildImagePreview(media, fullWidth: false);
      case 'video':
        return _buildVideoPreview(media, fullWidth: false);
      case 'audio':
        return SizedBox(
          width: 150,
          child: _buildAudioPreview(media),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildImagePreview(CommentMediaItem media, {required bool fullWidth}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: media.isLocalPath
          ? Image.network(
              media.resolvedPath,
              width: fullWidth ? double.infinity : 150,
              height: fullWidth ? 200 : 170,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _buildErrorPlaceholder(),
            )
          : Image.network(
              media.url,
              width: fullWidth ? double.infinity : 150,
              height: fullWidth ? 200 : 170,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _buildErrorPlaceholder(),
            ),
    );
  }

  Widget _buildVideoPreview(CommentMediaItem media, {required bool fullWidth}) {
    final thumbnailUrl = media.thumbnailUrl ?? media.url;
    
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          Image.network(
            thumbnailUrl,
            width: fullWidth ? double.infinity : 150,
            height: fullWidth ? 200 : 170,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _buildErrorPlaceholder(),
          ),
          Positioned.fill(
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.mediaOverlayColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: 32,
                ),
              ),
            ),
          ),
          if (media.video720pUrl != null)
            Positioned(
              bottom: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: theme.mediaOverlayColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  '720p',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAudioPreview(CommentMediaItem media) {
    final duration = media.durationSeconds != null
        ? _formatDuration(Duration(seconds: media.durationSeconds!))
        : '0:00';

    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xFF1976D2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFF1976D2),
                border: Border.all(color: Colors.white, width: 1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.play_arrow, color: Colors.white, size: 20),
            ),
          ),
          Expanded(
            child: _buildWaveform(),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Text(
              duration,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWaveform() {
    const heights = [12.0, 20.0, 8.0, 25.0, 15.0, 30.0, 18.0, 22.0, 10.0, 28.0];
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: List.generate(20, (index) {
        final height = heights[index % heights.length];
        return Container(
          width: 2,
          height: height,
          margin: EdgeInsets.only(right: index < 19 ? 2 : 0),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(2),
          ),
        );
      }),
    );
  }

  Widget _buildErrorPlaceholder() {
    return Container(
      width: 150,
      height: 170,
      color: Colors.grey[300],
      child: const Icon(Icons.broken_image, size: 48, color: Colors.grey),
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }
}
