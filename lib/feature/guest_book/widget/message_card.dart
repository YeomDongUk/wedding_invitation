import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:wedding_invitation/common/app_colors.dart';
import 'package:wedding_invitation/common/app_fonts.dart';
import 'package:wedding_invitation/common/app_scale.dart';
import 'package:wedding_invitation/common/web_image.dart';
import 'package:wedding_invitation/feature/guest_book/model/message_model.dart';

class MessageCardWidget extends StatelessWidget {
  const MessageCardWidget({
    super.key,
    required this.message,
    required this.isMine,
  });

  final MessageModel message;
  final bool isMine;

  static const _othersColor = Color(0xFFA4B0BC);
  static const _maxWidth = 750.0;

  @override
  Widget build(BuildContext context) {
    final color = isMine ? AppColors.primary : _othersColor;
    final tailW = 29 * context.scale;
    final tailH = 12 * context.scale;

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: 708 * context.scale),
      child: Column(
        children: [
          if (message.hasContent)
            // 실제 메시지 박스
            Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 38 * context.scale),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20 * context.scale),
                    color: color,
                  ),
                  child: Column(
                    children: [
                      const AspectRatio(aspectRatio: 1125 / 22),
                      Text(
                        message.content,
                        style: TextStyle(
                          fontSize: 32.0 * context.scale,
                          color: isMine ? Colors.white : const Color(0xFF404040),
                        ),
                      ),
                      const AspectRatio(aspectRatio: 1125 / 22),
                    ],
                  ),
                ),
                // 꼬리 (내 메시지일 때는 오른쪽, 남의 메시지일 때는 왼쪽)
              ],
            ),

          if (message.hasImage) ...[
            const AspectRatio(aspectRatio: 1125 / 30),
            ClipRRect(
              borderRadius: BorderRadius.circular(20 * context.scale),
              child: WebImage(message.imageUrl!),
            ),
          ],
        ],
      ),
    );
  }
}

class _BubbleTailPainter extends CustomPainter {
  const _BubbleTailPainter({required this.color, required this.isMine});

  final Color color;
  final bool isMine;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final sw = size.width / 29;
    final sh = size.height / 12;

    if (!isMine) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }

    final path = Path()
      ..moveTo(0.130 * sw, 4.809 * sh)
      ..cubicTo(
        3.911 * sw,
        9.202 * sh,
        12.228 * sw,
        11.989 * sh,
        18.450 * sw,
        11.989 * sh,
      )
      ..cubicTo(
        22.181 * sw,
        11.989 * sh,
        25.687 * sw,
        11.824 * sh,
        28.713 * sw,
        10.274 * sh,
      )
      ..cubicTo(
        29.135 * sw,
        10.058 * sh,
        29.056 * sw,
        9.382 * sh,
        28.585 * sw,
        9.327 * sh,
      )
      ..cubicTo(
        20.524 * sw,
        8.374 * sh,
        16.040 * sw,
        6.320 * sh,
        15.098 * sw,
        2.812 * sh,
      )
      ..cubicTo(
        13.434 * sw,
        -3.381 * sh,
        -1.332 * sw,
        4.114 * sh,
        0.130 * sw,
        4.809 * sh,
      )
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_BubbleTailPainter old) => old.color != color || old.isMine != isMine;
}
