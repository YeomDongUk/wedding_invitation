import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:web/web.dart' as web;
import 'package:wedding_invitation/assets/assets.gen.dart';
import 'package:wedding_invitation/common/app_colors.dart';
import 'package:wedding_invitation/common/app_fonts.dart';
import 'package:wedding_invitation/common/app_scale.dart';
import 'package:wedding_invitation/common/app_scroll_view.dart';
import 'package:wedding_invitation/common/copy_popup.dart';
import 'package:wedding_invitation/common/naver_map_widget.dart';
import 'package:wedding_invitation/common/stroke_text.dart';
import 'package:wedding_invitation/feature/wedding_info/model/account_model.dart';
import 'package:wedding_invitation/feature/wedding_info/widget/wedding_expansion_tile.dart';
import 'package:wedding_invitation/router/router.dart';

class WeddingInfoView extends StatelessWidget {
  const WeddingInfoView({super.key});

  Future<void> copyAccount(
    BuildContext context, {
    required AccountModel account,
  }) async {
    web.window.navigator.clipboard.writeText(account.accountNumber);
    CopyPopup.show(context, name: account.accountHolder);
  }

  @override
  Widget build(BuildContext context) {
    return AppScrollView(
      child: DecoratedBox(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: Assets.image.main.background.provider(),
            fit: BoxFit.fitWidth,
          ),
        ),
        child: Column(
          children: [
            Assets.image.main.content0.image(fit: BoxFit.fitWidth),
            Assets.image.main.calendar.image(fit: BoxFit.fitWidth),
            const AspectRatio(aspectRatio: 1125 / 255),
            StrokeText(
              '·',
              style: AppFonts.zen.regular(
                fontSize: 63.5 * context.scale,
                color: AppColors.primary,
              ),
              textAlign: TextAlign.center,
              strokeColor: AppColors.primary,
            ),
            StrokeText(
              '내가 좋아하는 사람이\n나를 좋아해 주는 건 기적이란다.',
              style: AppFonts.zen.regular(
                fontSize: 41.6 * context.scale,
                color: AppColors.primary,
                letterSpacing: 1.66 * context.scale,
              ),
              textAlign: TextAlign.center,
              strokeColor: AppColors.primary,
            ),
            const AspectRatio(aspectRatio: 1125 / 35),
            Text(
              '- 어린왕자 中 -',
              style: AppFonts.zen.regular(
                fontSize: 31.2 * context.scale,
                color: AppColors.primary,
                letterSpacing: 1.25 * context.scale,
              ),
              textAlign: TextAlign.center,
            ),
            const AspectRatio(aspectRatio: 1125 / 48.3),
            Text(
              '우리의 기적이 서로의 일상이 되는 날, 소중한 발걸음으로 축복해 주세요.',
              style: AppFonts.nanum.regular(
                fontSize: 29.7 * context.scale,
                color: const Color.fromRGBO(54, 54, 54, 1),
                letterSpacing: -0.59 * context.scale,
              ),
              textAlign: TextAlign.center,
            ),
            const AspectRatio(aspectRatio: 1125 / 292.4),
            Assets.image.main.weddingDate.image(fit: BoxFit.fitWidth),
            const AspectRatio(aspectRatio: 1125 / 35),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '대전 라포르테 웨딩홀 5층 |',
                    style: TextStyle(
                      letterSpacing: 7.92 * context.scale,
                    ),
                  ),
                  TextSpan(
                    text: '  12시 10분',
                    style: TextStyle(
                      letterSpacing: 2.88 * context.scale,
                    ),
                  ),
                ],
                style: AppFonts.nanum.bold(
                  fontSize: 36 * context.scale,
                  color: AppColors.primary,
                ),
              ),
              textAlign: TextAlign.center,
            ),
            const AspectRatio(aspectRatio: 1125 / 308.3),
            StrokeText(
              '· 오시는 길 ·',
              style: AppFonts.zen.regular(
                fontSize: 55 * context.scale,
                color: AppColors.primary,
              ),
              textAlign: TextAlign.center,
              strokeColor: AppColors.primary,
            ),
            const AspectRatio(aspectRatio: 1125 / 45.7),
            const AspectRatio(
              aspectRatio: 1125 / 611,
              child: NaverMapWidget(),
            ),
            const AspectRatio(aspectRatio: 1125 / 33),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.width * 0.06),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => launchUrlString('https://naver.me/5l7kdtR8'),
                      child: Assets.image.main.naverMap.image(),
                    ),
                  ),
                  SizedBox(width: 54 * context.scale),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => launchUrlString('https://tmap.life/6559def2'),
                      child: Assets.image.main.tMap.image(),
                    ),
                  ),
                  SizedBox(width: 54 * context.scale),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => launchUrlString('https://kko.to/RHbwzgTwJc'),
                      child: Assets.image.main.kakaoMap.image(),
                    ),
                  ),
                ],
              ),
            ),
            const AspectRatio(aspectRatio: 1125 / 33),
            const AspectRatio(aspectRatio: 1125 / 123.2),
            WeddingExpansionTile(
              title: '버스',
              content: AspectRatio(
                aspectRatio: 1125 / 191.8,
                child: Text(
                  '탄방동 1번 출구, 국민연금 대전지사 (녹원아파트)에서 하차\n간선버스    104 · 105 · 706\n지선버스    618',
                  style: AppFonts.nanum.regular(
                    fontSize: 35 * context.scale,
                    color: AppColors.blueBlack,
                  ),
                ),
              ),
            ),
            const AspectRatio(aspectRatio: 1125 / 28.4),
            WeddingExpansionTile(
              title: '지하철',
              content: AspectRatio(
                aspectRatio: 1125 / 115.5,
                child: Text(
                  '대전 지하철 1호선 탄방역 2번 출구 전방 50m 좌측에 위치',
                  style: AppFonts.nanum.regular(
                    fontSize: 35 * context.scale,
                    color: AppColors.blueBlack,
                  ),
                ),
              ),
            ),
            const AspectRatio(aspectRatio: 1125 / 28.4),
            WeddingExpansionTile(
              title: '주차장 안내',
              content: AspectRatio(
                aspectRatio: 1125 / 115.5,
                child: Text(
                  '본관 지하 1 · 2층 및 지상 1층 주차장 이용',
                  style: AppFonts.nanum.regular(
                    fontSize: 35 * context.scale,
                    color: AppColors.blueBlack,
                  ),
                ),
              ),
            ),
            const AspectRatio(aspectRatio: 1125 / 187.5),
            StrokeText(
              '· 마음 전하실 곳 ·',
              style: AppFonts.zen.regular(
                fontSize: 55 * context.scale,
                color: AppColors.white,
              ),
              strokeColor: AppColors.white,
            ),
            const AspectRatio(aspectRatio: 1125 / 35),
            Text(
              '참석이 어려우신 분들을 위해 계좌번호를 안내해 드립니다.\n너그러운 마음으로 양해 부탁드립니다.',
              style: AppFonts.zen.regular(
                fontSize: 35 * context.scale,
                color: AppColors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const AspectRatio(aspectRatio: 1125 / 117.4),
            WeddingExpansionTile(
              title: '신랑측 계좌번호',
              titleColor: AppColors.white,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GestureDetector(
                    onTap: () => copyAccount(context, account: AccountModel.mother),
                    child: AccountModel.mother.image.image(fit: BoxFit.fitWidth),
                  ),
                  const AspectRatio(aspectRatio: 1125 / 2),
                  GestureDetector(
                    onTap: () => copyAccount(context, account: AccountModel.me),
                    child: AccountModel.me.image.image(fit: BoxFit.fitWidth),
                  ),
                ],
              ),
            ),
            const AspectRatio(aspectRatio: 1125 / 82.5),
            WeddingExpansionTile(
              title: '신부측 계좌번호',
              titleColor: AppColors.white,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GestureDetector(
                    onTap: () => copyAccount(context, account: AccountModel.wifeFather),
                    child: AccountModel.wifeFather.image.image(fit: BoxFit.fitWidth),
                  ),
                  const AspectRatio(aspectRatio: 1125 / 2),
                  GestureDetector(
                    onTap: () => copyAccount(context, account: AccountModel.wifeMother),
                    child: AccountModel.wifeMother.image.image(fit: BoxFit.fitWidth),
                  ),
                  const AspectRatio(aspectRatio: 1125 / 2),
                  GestureDetector(
                    onTap: () => copyAccount(context, account: AccountModel.wife),
                    child: AccountModel.wife.image.image(fit: BoxFit.fitWidth),
                  ),
                ],
              ),
            ),
            const AspectRatio(aspectRatio: 1125 / 234),
            GestureDetector(
              onTap: () => const BusInfoRoute().go(context),
              child: Assets.image.main.busInfo.image(fit: BoxFit.fitWidth),
            ),
            GestureDetector(
              onTap: () => const GuestBookRoute().go(context),
              child: Assets.image.main.guestBook.image(fit: BoxFit.fitWidth),
            ),
            const AspectRatio(aspectRatio: 1125 / 141),
            GestureDetector(
              onTap: () => const BreadMapRoute().go(context),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 64 * context.scale),
                child: Assets.image.main.breadMap.image(fit: BoxFit.fitWidth),
              ),
            ),
            const AspectRatio(aspectRatio: 1125 / 105),
          ],
        ),
      ),
    );
  }
}
