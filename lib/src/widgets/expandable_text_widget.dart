import 'package:flutter/material.dart';

/// A widget that displays text with "Read more" / "Read less" functionality
class ExpandableTextWidget extends StatefulWidget {
  final String text;
  final int maxLines;
  final String readMoreText;
  final String readLessText;
  final TextStyle textStyle;
  final Color linkColor;

  const ExpandableTextWidget({
    super.key,
    required this.text,
    this.maxLines = 3,
    this.readMoreText = 'Read more',
    this.readLessText = 'Read less',
    required this.textStyle,
    required this.linkColor,
  });

  @override
  State<ExpandableTextWidget> createState() => _ExpandableTextWidgetState();
}

class _ExpandableTextWidgetState extends State<ExpandableTextWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textSpan = TextSpan(
          text: widget.text,
          style: widget.textStyle,
        );

        final textPainter = TextPainter(
          text: textSpan,
          maxLines: widget.maxLines,
          textDirection: TextDirection.ltr,
        );

        textPainter.layout(maxWidth: constraints.maxWidth);

        final isTextOverflowing = textPainter.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.text,
              style: widget.textStyle,
              maxLines: _isExpanded ? null : widget.maxLines,
              overflow: _isExpanded ? null : TextOverflow.ellipsis,
            ),
            if (isTextOverflowing)
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    _isExpanded ? widget.readLessText : widget.readMoreText,
                    style: widget.textStyle.copyWith(
                      color: widget.linkColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
