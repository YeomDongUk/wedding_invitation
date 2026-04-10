import 'package:flutter/material.dart';
import 'package:flutter_naver_map_web/flutter_naver_map_web.dart';
import 'package:wedding_invitation/assets/assets.gen.dart';
import 'package:wedding_invitation/common/app_colors.dart';
import 'package:wedding_invitation/common/app_scroll_view.dart';
import 'package:wedding_invitation/common/bread_market.dart';
import 'package:wedding_invitation/common/naver_map_widget.dart';

class BreadMapView extends StatefulWidget {
  const BreadMapView({super.key});

  @override
  State<BreadMapView> createState() => _BreadMapViewState();
}

class _BreadMapViewState extends State<BreadMapView> {
  List<Place> marketPlaces = [];

  @override
  Widget build(BuildContext context) {
    return AppScrollView(
      child: ColoredBox(
        color: AppColors.boxWhite,
        child: Column(
          children: [
            Assets.image.breadMap.content1.image(fit: BoxFit.fitWidth),
            const AspectRatio(aspectRatio: 1125 / 60),
            AspectRatio(
              aspectRatio: 950 / 688,
              child: NaverMapWidget(
                zoom: 13,
                places: marketPlaces,
              ),
            ),
            const AspectRatio(aspectRatio: 1125 / 60),
            GestureDetector(
              onTap: () => setState(() => marketPlaces = BreadMarket.byType(BreadMarketType.quedepain)),
              child: Assets.image.breadMap.content3.image(fit: BoxFit.fitWidth),
            ),
            GestureDetector(
              onTap: () => setState(() => marketPlaces = BreadMarket.byType(BreadMarketType.harehare)),
              child: Assets.image.breadMap.content4.image(fit: BoxFit.fitWidth),
            ),
            GestureDetector(
              onTap: () => setState(() => marketPlaces = BreadMarket.byType(BreadMarketType.coldButter)),
              child: Assets.image.breadMap.content5.image(fit: BoxFit.fitWidth),
            ),
            GestureDetector(
              onTap: () => setState(() => marketPlaces = BreadMarket.byType(BreadMarketType.mongsim)),
              child: Assets.image.breadMap.content6.image(fit: BoxFit.fitWidth),
            ),
            GestureDetector(
              onTap: () => setState(() => marketPlaces = BreadMarket.byType(BreadMarketType.colmar)),
              child: Assets.image.breadMap.content7.image(fit: BoxFit.fitWidth),
            ),
            GestureDetector(
              onTap: () => setState(() => marketPlaces = BreadMarket.byType(BreadMarketType.sungsim)),
              child: Assets.image.breadMap.content8.image(fit: BoxFit.fitWidth),
            ),
            const AspectRatio(aspectRatio: 1125 / 120),
          ],
        ),
      ),
    );
  }
}
