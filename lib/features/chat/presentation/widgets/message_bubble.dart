// lib/features/chat/presentation/widgets/message_bubble.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:app/core/theme/app_theme.dart';
import 'package:app/features/chat/domain/models/chat_message.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;
  final bool isMe;

  const MessageBubble({
    super.key,
    required this.message,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    final alignment = isMe ? Alignment.centerRight : Alignment.centerLeft;
    final bubbleColor = isMe ? AppTheme.primaryGreen : AppTheme.white;
    final textColor = isMe ? AppTheme.white : AppTheme.textDark;

    return Align(
      alignment: alignment,
      child: Container(
        margin: EdgeInsets.only(
          left: isMe ? 60 : 16,
          right: isMe ? 16 : 60,
          top: 4,
          bottom: 4,
        ),
        child: Column(
          crossAxisAlignment:
              isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            // Message bubble
            Container(
              decoration: BoxDecoration(
                color: bubbleColor,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(isMe ? 20 : 4),
                  bottomRight: Radius.circular(isMe ? 4 : 20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 3,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(isMe ? 20 : 4),
                  bottomRight: Radius.circular(isMe ? 4 : 20),
                ),
                child: _buildMessageContent(textColor),
              ),
            ),

            // Timestamp
            Padding(
              padding: const EdgeInsets.only(top: 4, left: 4, right: 4),
              child: Text(
                _formatTimestamp(message.timestamp),
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: AppTheme.textGrey.withValues(alpha: 0.7),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageContent(Color textColor) {
    if (message.type == 'image' && message.imageUrl != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          GestureDetector(
            onTap: () {
              // TODO: Open full screen image view
            },
            child: CachedNetworkImage(
              imageUrl: message.imageUrl!,
              width: 250,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                width: 250,
                height: 200,
                color: AppTheme.backgroundGrey,
                child: const Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                width: 250,
                height: 200,
                color: AppTheme.backgroundGrey,
                child: const Icon(
                  Icons.broken_image_outlined,
                  size: 48,
                  color: AppTheme.textGrey,
                ),
              ),
            ),
          ),
          // Optional caption
          if (message.content != null && message.content!.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                message.content!,
                style: GoogleFonts.poppins(
                  color: textColor,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ],
      );
    }

    // Text message
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Text(
        message.content ?? '',
        style: GoogleFonts.poppins(
          color: textColor,
          fontSize: 15,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  String _formatTimestamp(dynamic timestamp) {
    if (timestamp == null) return '';

    try {
      final dateTime = timestamp.toDate();
      return DateFormat.jm().format(dateTime);
    } catch (e) {
      return '';
    }
  }
}
