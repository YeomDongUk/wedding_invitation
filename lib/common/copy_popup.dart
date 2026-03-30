import 'dart:async';
import 'package:flutter/material.dart';

class CopyPopup {
  static OverlayEntry? _entry;
  static Timer? _timer;

  static void show(BuildContext context, {required String imagePath}) {
    _dismiss();

    final overlay = Overlay.of(context);
    _entry = OverlayEntry(
      builder: (_) => _CopyPopupWidget(imagePath: imagePath),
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
  const _CopyPopupWidget({required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      child: Center(
        child: Container(
          width: 300,
          child: Image.asset(imagePath),
        ),
      ),
    );
  }
}
