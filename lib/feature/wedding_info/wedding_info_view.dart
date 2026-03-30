import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wedding_invitation/assets/assets.gen.dart';
import 'package:wedding_invitation/common/copy_popup.dart';
import 'package:wedding_invitation/common/naver_map_widget.dart';
import 'package:wedding_invitation/router/router.dart';

class WeddingInfoView extends StatelessWidget {
  const WeddingInfoView({super.key});

  Future<void> copyAccount(BuildContext context, String account, AssetGenImage image) async {
    Clipboard.setData(ClipboardData(text: account));
    CopyPopup.show(context, imagePath: image.path);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          physics: ClampingScrollPhysics(),
          children: [
            Assets.image.main.content0.image(fit: BoxFit.fitWidth),
            Assets.image.main.content1.image(fit: BoxFit.fitWidth),
            GestureDetector(
                onTap: () => launchUrl(Uri.parse('https://naver.me/5l7kdtR8')),
                child: Assets.image.main.content2Map.image(fit: BoxFit.fitWidth)),
            Assets.image.main.content3.image(fit: BoxFit.fitWidth),
            Assets.image.main.content4.image(fit: BoxFit.fitWidth),
            GestureDetector(
              onTap: () => copyAccount(context, '110473553421', Assets.image.main.copiedMother),
              child: Assets.image.main.content5Mother.image(fit: BoxFit.fitWidth),
            ),
            GestureDetector(
              onTap: () => copyAccount(context, '3333023376300', Assets.image.main.copiedMe),
              child: Assets.image.main.content6Me.image(fit: BoxFit.fitWidth),
            ),
            Assets.image.main.content7.image(fit: BoxFit.fitWidth),
            GestureDetector(
              onTap: () => copyAccount(context, '3028910518291', Assets.image.main.copiedFatherInRaw),
              child: Assets.image.main.content8FatherInRaw.image(fit: BoxFit.fitWidth),
            ),
            GestureDetector(
              onTap: () => copyAccount(context, '70990120174307', Assets.image.main.copiedMotherInRaw),
              child: Assets.image.main.content9MotherInRaw.image(fit: BoxFit.fitWidth),
            ),
            GestureDetector(
              onTap: () => copyAccount(context, '41291080909007', Assets.image.main.copiedWife),
              child: Assets.image.main.content10Wife.image(fit: BoxFit.fitWidth),
            ),
            Assets.image.main.content11.image(fit: BoxFit.fitWidth),
            Assets.image.main.content13BusInfo.image(fit: BoxFit.fitWidth),
            Assets.image.main.content12Guestbook.image(fit: BoxFit.fitWidth),
            GestureDetector(
              onTap: () => const BreadMapRoute().go(context),
              child: Assets.image.main.content14BreadMap.image(fit: BoxFit.fitWidth),
            ),
          ],
        ),
      ),
    );
  }
}
