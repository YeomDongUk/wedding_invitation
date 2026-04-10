import 'dart:async';
import 'package:flutter/material.dart';
import 'package:wedding_invitation/common/app_colors.dart';
import 'package:wedding_invitation/common/app_fonts.dart';
import 'package:wedding_invitation/common/app_scale.dart';

class CopyPopup {
  static OverlayEntry? _entry;
  static Timer? _timer;

  static void show(
    BuildContext context, {
    required String name,
  }) {
    _dismiss();

    final overlay = Overlay.of(context);
    _entry = OverlayEntry(
      builder: (_) => _CopyPopupWidget(name: name),
    );
    overlay.insert(_entry!);

    _timer = Timer(const Duration(seconds: 2), _dismiss);
  }

  static void _dismiss() {
    _timer?.cancel();
    _entry?.remove();
    _entry = null;
  }
}

class _CopyPopupWidget extends StatelessWidget {
  const _CopyPopupWidget({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          color: const Color(0xf2ebe5d6),
          padding: EdgeInsets.symmetric(
            horizontal: 58 * context.scale,
            vertical: 45 * context.scale,
          ),
          child: Text(
            '${name}님 계좌번호가 복사되었습니다',
            style: AppFonts.zen.regular(
              fontSize: 44.8 * context.scale,
              color: const Color(0xFF464646),
            ),
          ),
        ),
      ],
    );
  }
}
