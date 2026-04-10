import 'dart:async';

import 'package:flutter/material.dart';
import 'package:wedding_invitation/common/app_colors.dart';
import 'package:wedding_invitation/common/app_colors.dart';
import 'package:wedding_invitation/common/app_fonts.dart';
import 'package:wedding_invitation/common/app_scale.dart';

class WeddingExpansionTile extends StatefulWidget {
  const WeddingExpansionTile({
    super.key,
    required this.title,
    required this.content,
    this.titleColor = AppColors.blueBlack,
    this.initiallyExpanded = false,
  });

  final String title;
  final Color titleColor;
  final Widget content;
  final bool initiallyExpanded;

  @override
  State<WeddingExpansionTile> createState() => _WeddingExpansionTileState();
}

class _WeddingExpansionTileState extends State<WeddingExpansionTile> with SingleTickerProviderStateMixin {
  late bool _isExpanded;
  late AnimationController _controller;
  late Animation<double> _iconTurn;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
      value: _isExpanded ? 1.0 : 0.0,
    );
    _iconTurn = Tween<double>(begin: 0, end: 0.5).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isExpanded = !_isExpanded;
      unawaited(_isExpanded ? _controller.forward() : _controller.reverse());
    });
  }

  @override
  Widget build(BuildContext context) {
    final scale = context.scale;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.width * 0.06),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // 헤더
          GestureDetector(
            onTap: _toggle,
            behavior: HitTestBehavior.translucent,
            child: Row(
              children: [
                Text(
                  widget.title,
                  style: AppFonts.nanum.bold(
                    fontSize: 45 * scale,
                    color: widget.titleColor,
                  ),
                ),
                const Spacer(),
                RotationTransition(
                  turns: _iconTurn,
                  child: Icon(
                    Icons.arrow_drop_down,
                    size: 52 * scale,
                    color: widget.titleColor,
                  ),
                ),
              ],
            ),
          ),
          Divider(color: widget.titleColor),
          // 컨텐츠
          SizeTransition(
            sizeFactor: CurvedAnimation(
              parent: _controller,
              curve: Curves.easeInOut,
            ),
            axisAlignment: -1,
            child: widget.content,
          ),
        ],
      ),
    );
  }
}
