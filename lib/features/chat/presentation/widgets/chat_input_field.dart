// lib/features/chat/presentation/widgets/chat_input_field.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:app/core/theme/app_theme.dart';

class ChatInputField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSendMessage;
  final VoidCallback onAttachImage;
  final bool isEnabled;

  const ChatInputField({
    super.key,
    required this.controller,
    required this.onSendMessage,
    required this.onAttachImage,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Attach image button
            IconButton(
              onPressed: isEnabled ? onAttachImage : null,
              icon: const Icon(Icons.image_outlined),
              color: AppTheme.primaryGreen,
              iconSize: 26,
              tooltip: 'Attach image',
            ),

            const SizedBox(width: 8),

            // Text input field
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.backgroundGrey,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: TextField(
                  controller: controller,
                  enabled: isEnabled,
                  maxLines: null,
                  textCapitalization: TextCapitalization.sentences,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    color: AppTheme.textDark,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Type a message...',
                    hintStyle: GoogleFonts.poppins(
                      color: AppTheme.textGrey,
                      fontSize: 15,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 8),

            // Send button
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller,
              builder: (context, value, child) {
                final hasText = value.text.trim().isNotEmpty;
                return Container(
                  decoration: BoxDecoration(
                    color: hasText && isEnabled
                        ? AppTheme.primaryGreen
                        : AppTheme.borderGrey,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed:
                        hasText && isEnabled ? onSendMessage : null,
                    icon: const Icon(Icons.send_rounded),
                    color: AppTheme.white,
                    iconSize: 22,
                    tooltip: 'Send',
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
