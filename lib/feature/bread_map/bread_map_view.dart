import 'package:flutter/material.dart';
import 'package:wedding_invitation/assets/assets.gen.dart';
import 'package:wedding_invitation/common/naver_map_widget.dart';

class BreadMapView extends StatelessWidget {
  const BreadMapView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEBE5D6),
      body: SafeArea(
        child: ListView(
          physics: ClampingScrollPhysics(),
          padding: EdgeInsets.zero,
          children: [
            Assets.image.breadMap.content1.image(fit: BoxFit.fitWidth),
            const SizedBox(height: 70 * (950 / 1125)),
            FractionallySizedBox(
              widthFactor: 950 / 1125,
              child: AspectRatio(
                aspectRatio: 950 / 688,
                child: NaverMapWidget(),
              ),
            ),
            const SizedBox(height: 70 * (950 / 1125)),
            Assets.image.breadMap.content3.image(fit: BoxFit.fitWidth),
            Assets.image.breadMap.content4.image(fit: BoxFit.fitWidth),
            Assets.image.breadMap.content5.image(fit: BoxFit.fitWidth),
            Assets.image.breadMap.content6.image(fit: BoxFit.fitWidth),
            Assets.image.breadMap.content7.image(fit: BoxFit.fitWidth),
            Assets.image.breadMap.content8.image(fit: BoxFit.fitWidth),
            Assets.image.breadMap.content9.image(fit: BoxFit.fitWidth),
          ],
        ),
      ),
    );
  }
}
