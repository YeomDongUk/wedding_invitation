import 'dart:ui_web' as ui_web;

import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;

/// Flutter Web에서 HTML <img> 요소로 이미지를 렌더링.
/// 이미지 로드 후 naturalWidth/naturalHeight로 비율을 동적으로 계산.
class WebImage extends StatefulWidget {
  const WebImage(
    this.url, {
    super.key,
    this.fit = BoxFit.cover,
    this.width,
  });

  final String url;
  final BoxFit fit;
  final double? width;

  @override
  State<WebImage> createState() => _WebImageState();
}

class _WebImageState extends State<WebImage> {
  late final String _viewId;
  double? _aspectRatio;

  @override
  void initState() {
    super.initState();
    _viewId = 'web-image-$hashCode';

    // 실제 이미지 크기를 probe로 미리 읽기
    final probe = web.document.createElement('img') as web.HTMLImageElement;
    probe.src = widget.url;
    probe.onLoad.listen((_) {
      if (mounted && probe.naturalWidth > 0) {
        setState(() {
          _aspectRatio = probe.naturalWidth / probe.naturalHeight;
        });
      }
    });

    ui_web.platformViewRegistry.registerViewFactory(_viewId, (_) {
      final img = web.document.createElement('img') as web.HTMLImageElement;
      img.src = widget.url;
      img.style
        ..width = '100%'
        ..height = '100%'
        ..objectFit = _cssObjectFit(widget.fit)
        ..display = 'block';
      return img;
    });
  }

  String _cssObjectFit(BoxFit fit) => switch (fit) {
        BoxFit.cover => 'cover',
        BoxFit.contain => 'contain',
        BoxFit.fill => 'fill',
        BoxFit.none => 'none',
        _ => 'scale-down',
      };

  @override
  Widget build(BuildContext context) {
    if (_aspectRatio == null) return const SizedBox.shrink();

    return AspectRatio(
      aspectRatio: _aspectRatio!,
      child: SizedBox(
        width: widget.width,
        child: HtmlElementView(viewType: _viewId),
      ),
    );
  }
}
