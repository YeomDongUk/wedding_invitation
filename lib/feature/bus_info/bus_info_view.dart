import 'package:flutter/material.dart';
import 'package:wedding_invitation/assets/assets.gen.dart';
import 'package:wedding_invitation/common/app_scroll_view.dart';

class BusInfoView extends StatelessWidget {
  const BusInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScrollView(
      child: Assets.image.busInfo.busInfo.image(),
    );
  }
}
