# Comment Tree Full

A highly customizable Flutter package for displaying nested comment trees with support for media attachments, reactions, replies, and real-time updates.

[![pub package](https://img.shields.io/pub/v/comment_tree_full.svg)](https://pub.dev/packages/comment_tree_full)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## Features

✨ **Nested Comment Trees** - Display unlimited levels of nested replies with beautiful tree lines  
📸 **Media Support** - Attach images, videos, and audio to comments  
👍 **Reactions** - Built-in upvote/downvote functionality  
✏️ **Edit & Delete** - Allow users to edit and delete their own comments  
🎨 **Fully Customizable** - Customize colors, styles, and behaviors  
📱 **Responsive** - Works seamlessly on all screen sizes  
🌙 **Dark Mode** - Built-in dark theme support  
⚡ **Performance** - Optimized for large comment trees  
🔄 **Load More** - Pagination support for loading more replies  
🎯 **Type Safe** - Written in pure Dart with strong typing  

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  comment_tree_full: ^0.1.0
```

Then run:

```bash
flutter pub get
```

## Quick Start

### Basic Usage

```dart
import 'package:comment_tree_full/comment_tree_full.dart';

// Create your comments
final comments = [
  CommentData(
    id: '1',
    userName: 'John Doe',
    userImage: 'https://example.com/avatar.jpg',
    time: '2 hours ago',
    content: 'This is a great post!',
    likes: 10,
    dislikes: 2,
    replies: [
      CommentData(
        id: '2',
        userName: 'Jane Smith',
        time: '1 hour ago',
        content: 'I agree!',
        likes: 5,
        dislikes: 0,
      ),
    ],
  ),
];

// Display the comment tree
CommentTreeWidget(
  comments: comments,
  config: CommentTreeConfig(
    onUpvote: (commentId) async {
      // Handle upvote
    },
    onDownvote: (commentId) async {
      // Handle downvote
    },
    onReply: (commentId, userName) {
      // Handle reply
    },
  ),
)
```

### With Comment Input

```dart
Column(
  children: [
    Expanded(
      child: CommentTreeWidget(
        comments: comments,
        config: config,
        currentUserId: 'user123',
      ),
    ),
    CommentInputWidget(
      config: config,
      onPickMedia: () async {
        // Return list of media items
        return [];
      },
      onRecordAudio: () async {
        // Return audio file path
        return null;
      },
    ),
  ],
)
```

## Advanced Usage

### Custom Theme

```dart
CommentTreeWidget(
  comments: comments,
  config: config,
  theme: CommentTreeTheme(
    commentBackgroundColor: Colors.blue[50]!,
    userNameColor: Colors.blue,
    treeLineColor: Colors.blue[200]!,
    commentTextStyle: TextStyle(fontSize: 14),
  ),
)
```

### Dark Mode

```dart
CommentTreeWidget(
  comments: comments,
  config: config,
  theme: CommentTreeTheme.dark(),
)
```

### Media Attachments

```dart
CommentData(
  id: '1',
  userName: 'John Doe',
  time: '2 hours ago',
  content: 'Check out this image!',
  mediaItems: [
    CommentMediaItem(
      type: 'image',
      url: 'https://example.com/image.jpg',
    ),
    CommentMediaItem(
      type: 'video',
      url: 'https://example.com/video.mp4',
      thumbnailUrl: 'https://example.com/thumb.jpg',
      video720pUrl: 'https://example.com/video_720p.mp4',
    ),
    CommentMediaItem(
      type: 'audio',
      url: 'https://example.com/audio.mp3',
      durationSeconds: 120,
    ),
  ],
)
```

### Load More Replies

```dart
CommentTreeConfig(
  onLoadMoreReplies: (parentId) async {
    // Load more replies for the parent comment
    final moreReplies = await fetchMoreReplies(parentId);
    // Update your state
  },
)
```

### Custom Avatar Builder

```dart
CommentTreeConfig(
  avatarBuilder: (imageUrl, userName) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [Colors.blue, Colors.purple],
        ),
      ),
      child: Center(
        child: Text(
          userName[0].toUpperCase(),
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  },
)
```

### Pagination

```dart
CommentTreeWidget(
  comments: comments,
  config: config,
  onScrollToBottom: () {
    // Load more comments
    loadMoreComments();
  },
)
```

## Configuration Options

### CommentTreeConfig

| Property | Type | Default | Description |
|----------|------|---------|-------------|
| `maxLinesBeforeExpand` | `int` | `3` | Maximum lines before showing "Read more" |
| `readMoreText` | `String` | `'Read more'` | Text for expand link |
| `readLessText` | `String` | `'Read less'` | Text for collapse link |
| `viewMoreRepliesText` | `String` | `'View more replies'` | Text for view more button |
| `replyButtonText` | `String` | `'Reply'` | Text for reply button |
| `showReactions` | `bool` | `true` | Show like/dislike buttons |
| `showMedia` | `bool` | `true` | Show media attachments |
| `showReplyButton` | `bool` | `true` | Show reply button |
| `showEditDeleteOptions` | `bool` | `true` | Show edit/delete for own comments |
| `enableAudioRecording` | `bool` | `true` | Enable audio recording |
| `enableVideoRecording` | `bool` | `true` | Enable video recording |
| `enableImagePicker` | `bool` | `true` | Enable image picker |
| `maxMediaItems` | `int` | `10` | Maximum media items per comment |
| `avatarSize` | `double` | `36.0` | Size of user avatars |
| `levelSpacing` | `double` | `40.0` | Indentation for nested replies |
| `commentBorderRadius` | `double` | `14.0` | Border radius for comment bubbles |

### Callbacks

| Callback | Parameters | Description |
|----------|-----------|-------------|
| `onUpvote` | `String commentId` | Called when upvote is tapped |
| `onDownvote` | `String commentId` | Called when downvote is tapped |
| `onReply` | `String commentId, String userName` | Called when reply is tapped |
| `onEdit` | `String commentId, String content, List<CommentMediaItem>? media` | Called when edit is tapped |
| `onDelete` | `String commentId` | Called when delete is tapped |
| `onLoadMoreReplies` | `String parentId` | Called when "load more" is tapped |
| `onSubmitComment` | `String content, List<CommentMediaItem>? media, String? replyToId` | Called when comment is submitted |

## Models

### CommentData

```dart
CommentData(
  id: 'unique_id',              // Required: Unique identifier
  userName: 'John Doe',          // Required: Author name
  userImage: 'url_or_path',      // Optional: Avatar URL
  time: '2 hours ago',           // Required: Timestamp
  content: 'Comment text',       // Required: Comment content
  likes: 10,                     // Optional: Like count
  dislikes: 2,                   // Optional: Dislike count
  authorUserId: 'user123',       // Optional: For permission checks
  replyTo: 'Jane',               // Optional: Reply target name
  mediaItems: [],                // Optional: Media attachments
  replies: [],                   // Optional: Nested replies
  isAnonymous: false,            // Optional: Anonymous flag
  customData: {},                // Optional: Custom data
)
```

### CommentMediaItem

```dart
CommentMediaItem(
  type: 'image',                 // Required: 'image', 'video', or 'audio'
  url: 'https://...',            // Required: Media URL or file path
  thumbnailUrl: 'https://...',   // Optional: Video thumbnail
  video480pUrl: 'https://...',   // Optional: 480p quality
  video720pUrl: 'https://...',   // Optional: 720p quality
  durationSeconds: 120,          // Optional: Audio/video duration
)
```

## Examples

Check out the [example](example/) directory for a complete working example.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

If you find this package helpful, please give it a ⭐ on [GitHub](https://github.com/seymur-qasimov26/comment_tree_full)!

For issues and feature requests, please file them on the [issue tracker](https://github.com/seymur-qasimov26/comment_tree_full/issues).

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for a list of changes.

## Author

Created with ❤️ by [Seymur Qasimov](https://github.com/seymur-qasimov26)
