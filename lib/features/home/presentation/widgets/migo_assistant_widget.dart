// lib/features/home/presentation/widgets/migo_assistant_widget.dart

import 'package:flutter/material.dart';

class MigoAssistantWidget extends StatelessWidget {
  const MigoAssistantWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          // Row with text (left) and character (right)
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Text section
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'I\'m Migo',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Ask me anything!',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // Migo character
              _MigoCharacter(),
            ],
          ),
          const SizedBox(height: 12),

          // White card with description and input
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                // Description text
                const Text(
                  'Migo is your virtual assistant. Ask him anything about the patient\'s day!',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF6B7280),
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),

                // Text field for questions
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F7FA),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Ask your questions ....',
                      hintStyle: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 13,
                      ),
                      prefixIcon: const SizedBox(width: 16),
                      suffixIcon: Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Icon(
                          Icons.mic_none,
                          color: Colors.grey[600],
                          size: 22,
                        ),
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                    ),
                    onSubmitted: (value) {
                      // TODO: Implement Migo AI integration
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Migo AI - Coming soon!'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom painted Migo character
class _MigoCharacter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 100,
      child: CustomPaint(
        painter: _MigoPainter(),
      ),
    );
  }
}

class _MigoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFF5BA3E8);

    // Body (rounded rectangle)
    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.15,
        size.height * 0.25,
        size.width * 0.7,
        size.height * 0.55,
      ),
      const Radius.circular(40),
    );
    canvas.drawRRect(bodyRect, paint);

    // Left arm
    final leftArmPath = Path()
      ..moveTo(size.width * 0.15, size.height * 0.4)
      ..quadraticBezierTo(
        size.width * 0.05,
        size.height * 0.3,
        size.width * 0.02,
        size.height * 0.25,
      )
      ..quadraticBezierTo(
        size.width * 0.0,
        size.height * 0.2,
        size.width * 0.05,
        size.height * 0.15,
      )
      ..quadraticBezierTo(
        size.width * 0.08,
        size.height * 0.22,
        size.width * 0.15,
        size.height * 0.35,
      );
    canvas.drawPath(leftArmPath, paint);

    // Right arm
    final rightArmPath = Path()
      ..moveTo(size.width * 0.85, size.height * 0.4)
      ..quadraticBezierTo(
        size.width * 0.95,
        size.height * 0.3,
        size.width * 0.98,
        size.height * 0.25,
      )
      ..quadraticBezierTo(
        size.width * 1.0,
        size.height * 0.2,
        size.width * 0.95,
        size.height * 0.15,
      )
      ..quadraticBezierTo(
        size.width * 0.92,
        size.height * 0.22,
        size.width * 0.85,
        size.height * 0.35,
      );
    canvas.drawPath(rightArmPath, paint);

    // Eyes background (white)
    final eyesPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.white;

    // Left eye background
    final leftEyeRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.3,
        size.height * 0.35,
        size.width * 0.15,
        size.height * 0.22,
      ),
      const Radius.circular(8),
    );
    canvas.drawRRect(leftEyeRect, eyesPaint);

    // Right eye background
    final rightEyeRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.55,
        size.height * 0.35,
        size.width * 0.15,
        size.height * 0.22,
      ),
      const Radius.circular(8),
    );
    canvas.drawRRect(rightEyeRect, eyesPaint);

    // Glasses frame
    final glassesPaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0xFF2563EB)
      ..strokeWidth = 3.0;

    canvas.drawRRect(leftEyeRect, glassesPaint);
    canvas.drawRRect(rightEyeRect, glassesPaint);

    // Bridge between glasses
    canvas.drawLine(
      Offset(size.width * 0.45, size.height * 0.46),
      Offset(size.width * 0.55, size.height * 0.46),
      glassesPaint,
    );

    // Pupils
    final pupilPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFF1F2937);

    canvas.drawCircle(
      Offset(size.width * 0.375, size.height * 0.46),
      size.width * 0.03,
      pupilPaint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.625, size.height * 0.46),
      size.width * 0.03,
      pupilPaint,
    );

    // Smile
    final smilePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0xFF1F2937)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final smilePath = Path()
      ..moveTo(size.width * 0.38, size.height * 0.62)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.68,
        size.width * 0.62,
        size.height * 0.62,
      );
    canvas.drawPath(smilePath, smilePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
