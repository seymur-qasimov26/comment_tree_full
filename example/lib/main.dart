import 'package:flutter/material.dart';
import 'package:comment_tree_full/comment_tree_full.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Comment Tree Full Example',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark(useMaterial3: true),
      home: const CommentTreeExample(),
    );
  }
}

class CommentTreeExample extends StatefulWidget {
  const CommentTreeExample({Key? key}) : super(key: key);

  @override
  State<CommentTreeExample> createState() => _CommentTreeExampleState();
}

class _CommentTreeExampleState extends State<CommentTreeExample> {
  List<CommentData> _comments = [];
  String? _replyToId;
  String? _replyToName;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadInitialComments();
  }

  void _loadInitialComments() {
    setState(() {
      _comments = [
        CommentData(
          id: '1',
          userName: 'John Doe',
          userImage: 'https://i.pravatar.cc/150?img=1',
          time: '2 hours ago',
          content: 'This is an amazing package! I love how customizable it is.',
          likes: 15,
          dislikes: 2,
          authorUserId: 'user1',
          replies: [
            CommentData(
              id: '2',
              userName: 'Jane Smith',
              userImage: 'https://i.pravatar.cc/150?img=2',
              time: '1 hour ago',
              content: 'I agree! The nested replies work perfectly.',
              likes: 8,
              dislikes: 0,
              authorUserId: 'user2',
              replyTo: 'John Doe',
            ),
            CommentData(
              id: '3',
              userName: 'Bob Johnson',
              userImage: 'https://i.pravatar.cc/150?img=3',
              time: '45 minutes ago',
              content: 'The media support is great too!',
              likes: 5,
              dislikes: 1,
              authorUserId: 'user3',
              replyTo: 'John Doe',
              mediaItems: [
                CommentMediaItem(
                  type: 'image',
                  url: 'https://picsum.photos/400/300',
                ),
              ],
            ),
          ],
        ),
        CommentData(
          id: '4',
          userName: 'Alice Williams',
          userImage: 'https://i.pravatar.cc/150?img=4',
          time: '3 hours ago',
          content:
              'This is a longer comment to demonstrate the "Read more" functionality. '
              'When a comment exceeds the maximum number of lines, it will be truncated '
              'and a "Read more" link will appear. Users can click it to expand the full text. '
              'This makes the UI cleaner and more organized, especially when dealing with '
              'very long comments or discussions.',
          likes: 20,
          dislikes: 3,
          authorUserId: 'user4',
          replies: [
            CommentData(
              id: '5',
              userName: 'Charlie Brown',
              userImage: 'https://i.pravatar.cc/150?img=5',
              time: '2 hours ago',
              content: 'Great point about the expandable text!',
              likes: 3,
              dislikes: 0,
              authorUserId: 'user5',
              replyTo: 'Alice Williams',
            ),
          ],
        ),
        CommentData(
          id: '6',
          userName: 'David Lee',
          userImage: 'https://i.pravatar.cc/150?img=6',
          time: '4 hours ago',
          content: 'Check out this video!',
          likes: 12,
          dislikes: 1,
          authorUserId: 'user6',
          mediaItems: [
            CommentMediaItem(
              type: 'video',
              url: 'https://sample-videos.com/video123/mp4/720/big_buck_bunny_720p_1mb.mp4',
              thumbnailUrl: 'https://picsum.photos/400/300?random=1',
              video720pUrl: 'https://sample-videos.com/video123/mp4/720/big_buck_bunny_720p_1mb.mp4',
            ),
          ],
        ),
        CommentData(
          id: '7',
          userName: 'Anonymous User',
          time: '5 hours ago',
          content: 'This is an anonymous comment.',
          likes: 7,
          dislikes: 2,
          authorUserId: 'user7',
          isAnonymous: true,
        ),
        CommentData(
          id: '8',
          userName: 'Emma Davis',
          userImage: 'https://i.pravatar.cc/150?img=8',
          time: '6 hours ago',
          content: 'Multiple media items example:',
          likes: 18,
          dislikes: 1,
          authorUserId: 'user8',
          mediaItems: [
            CommentMediaItem(
              type: 'image',
              url: 'https://picsum.photos/400/300?random=2',
            ),
            CommentMediaItem(
              type: 'image',
              url: 'https://picsum.photos/400/300?random=3',
            ),
            CommentMediaItem(
              type: 'audio',
              url: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
              durationSeconds: 180,
            ),
          ],
        ),
      ];
    });
  }

  Future<void> _handleUpvote(String commentId) async {
    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 300));
    
    setState(() {
      _updateCommentReaction(commentId, isUpvote: true);
    });
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Upvoted!')),
      );
    }
  }

  Future<void> _handleDownvote(String commentId) async {
    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 300));
    
    setState(() {
      _updateCommentReaction(commentId, isUpvote: false);
    });
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Downvoted!')),
      );
    }
  }

  void _updateCommentReaction(String commentId, {required bool isUpvote}) {
    for (var i = 0; i < _comments.length; i++) {
      if (_comments[i].id == commentId) {
        _comments[i] = _comments[i].copyWith(
          likes: isUpvote ? _comments[i].likes + 1 : _comments[i].likes,
          dislikes: !isUpvote ? _comments[i].dislikes + 1 : _comments[i].dislikes,
        );
        return;
      }
      
      // Check replies
      if (_comments[i].replies != null) {
        final updatedReplies = _updateReplyReaction(
          _comments[i].replies!,
          commentId,
          isUpvote: isUpvote,
        );
        if (updatedReplies != null) {
          _comments[i] = _comments[i].copyWith(replies: updatedReplies);
          return;
        }
      }
    }
  }

  List<CommentData>? _updateReplyReaction(
    List<CommentData> replies,
    String commentId, {
    required bool isUpvote,
  }) {
    for (var i = 0; i < replies.length; i++) {
      if (replies[i].id == commentId) {
        final updated = List<CommentData>.from(replies);
        updated[i] = updated[i].copyWith(
          likes: isUpvote ? updated[i].likes + 1 : updated[i].likes,
          dislikes: !isUpvote ? updated[i].dislikes + 1 : updated[i].dislikes,
        );
        return updated;
      }
      
      if (replies[i].replies != null) {
        final updatedNested = _updateReplyReaction(
          replies[i].replies!,
          commentId,
          isUpvote: isUpvote,
        );
        if (updatedNested != null) {
          final updated = List<CommentData>.from(replies);
          updated[i] = updated[i].copyWith(replies: updatedNested);
          return updated;
        }
      }
    }
    return null;
  }

  void _handleReply(String commentId, String userName) {
    setState(() {
      _replyToId = commentId;
      _replyToName = userName;
    });
  }

  void _handleEdit(String commentId, String content, List<CommentMediaItem>? media) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Comment'),
        content: const Text('Edit functionality would be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _handleDelete(String commentId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Comment'),
        content: const Text('Are you sure you want to delete this comment?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() {
        _comments.removeWhere((c) => c.id == commentId);
      });
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Comment deleted')),
        );
      }
    }
  }

  Future<void> _handleSubmitComment(
    String content,
    List<CommentMediaItem>? media,
    String? replyToId,
  ) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    final newComment = CommentData(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userName: 'Current User',
      userImage: 'https://i.pravatar.cc/150?img=99',
      time: 'Just now',
      content: content,
      likes: 0,
      dislikes: 0,
      authorUserId: 'current_user',
      mediaItems: media,
    );

    setState(() {
      if (replyToId == null) {
        _comments.insert(0, newComment);
      } else {
        _addReplyToComment(replyToId, newComment);
      }
      _replyToId = null;
      _replyToName = null;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Comment posted!')),
      );
    }
  }

  void _addReplyToComment(String parentId, CommentData reply) {
    for (var i = 0; i < _comments.length; i++) {
      if (_comments[i].id == parentId) {
        final replies = List<CommentData>.from(_comments[i].replies ?? []);
        replies.add(reply);
        _comments[i] = _comments[i].copyWith(replies: replies);
        return;
      }
      
      if (_comments[i].replies != null) {
        final updated = _addReplyToList(_comments[i].replies!, parentId, reply);
        if (updated != null) {
          _comments[i] = _comments[i].copyWith(replies: updated);
          return;
        }
      }
    }
  }

  List<CommentData>? _addReplyToList(
    List<CommentData> replies,
    String parentId,
    CommentData reply,
  ) {
    for (var i = 0; i < replies.length; i++) {
      if (replies[i].id == parentId) {
        final updated = List<CommentData>.from(replies);
        final nestedReplies = List<CommentData>.from(updated[i].replies ?? []);
        nestedReplies.add(reply);
        updated[i] = updated[i].copyWith(replies: nestedReplies);
        return updated;
      }
      
      if (replies[i].replies != null) {
        final updatedNested = _addReplyToList(replies[i].replies!, parentId, reply);
        if (updatedNested != null) {
          final updated = List<CommentData>.from(replies);
          updated[i] = updated[i].copyWith(replies: updatedNested);
          return updated;
        }
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final config = CommentTreeConfig(
      onUpvote: _handleUpvote,
      onDownvote: _handleDownvote,
      onReply: _handleReply,
      onEdit: _handleEdit,
      onDelete: _handleDelete,
      onSubmitComment: _handleSubmitComment,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Comment Tree Full Example'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadInitialComments,
            tooltip: 'Reload comments',
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: CommentTreeWidget(
              comments: _comments,
              config: config,
              currentUserId: 'current_user',
              isLoading: _isLoading,
            ),
          ),
          CommentInputWidget(
            config: config,
            replyToId: _replyToId,
            replyToName: _replyToName,
            onCancelReply: () {
              setState(() {
                _replyToId = null;
                _replyToName = null;
              });
            },
            onPickMedia: () async {
              // In a real app, you would use image_picker here
              return [
                CommentMediaItem(
                  type: 'image',
                  url: 'https://picsum.photos/400/300?random=${DateTime.now().millisecondsSinceEpoch}',
                ),
              ];
            },
            onRecordAudio: () async {
              // In a real app, you would use audio recording here
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Audio recording not implemented in example')),
              );
              return null;
            },
          ),
        ],
      ),
    );
  }
}
