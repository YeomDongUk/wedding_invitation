// dart format width=160

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsImageGen {
  const $AssetsImageGen();

  /// Directory path: assets/image/bread_map
  $AssetsImageBreadMapGen get breadMap => const $AssetsImageBreadMapGen();

  /// Directory path: assets/image/bus_info
  $AssetsImageBusInfoGen get busInfo => const $AssetsImageBusInfoGen();

  /// Directory path: assets/image/main
  $AssetsImageMainGen get main => const $AssetsImageMainGen();
}

class $AssetsImageBreadMapGen {
  const $AssetsImageBreadMapGen();

  /// File path: assets/image/bread_map/content_1.png
  AssetGenImage get content1 => const AssetGenImage('assets/image/bread_map/content_1.png');

  /// File path: assets/image/bread_map/content_2.png
  AssetGenImage get content2 => const AssetGenImage('assets/image/bread_map/content_2.png');

  /// File path: assets/image/bread_map/content_3.png
  AssetGenImage get content3 => const AssetGenImage('assets/image/bread_map/content_3.png');

  /// File path: assets/image/bread_map/content_4.png
  AssetGenImage get content4 => const AssetGenImage('assets/image/bread_map/content_4.png');

  /// File path: assets/image/bread_map/content_5.png
  AssetGenImage get content5 => const AssetGenImage('assets/image/bread_map/content_5.png');

  /// File path: assets/image/bread_map/content_6.png
  AssetGenImage get content6 => const AssetGenImage('assets/image/bread_map/content_6.png');

  /// File path: assets/image/bread_map/content_7.png
  AssetGenImage get content7 => const AssetGenImage('assets/image/bread_map/content_7.png');

  /// File path: assets/image/bread_map/content_8.png
  AssetGenImage get content8 => const AssetGenImage('assets/image/bread_map/content_8.png');

  /// File path: assets/image/bread_map/content_9.png
  AssetGenImage get content9 => const AssetGenImage('assets/image/bread_map/content_9.png');

  /// List of all assets
  List<AssetGenImage> get values => [content1, content2, content3, content4, content5, content6, content7, content8, content9];
}

class $AssetsImageBusInfoGen {
  const $AssetsImageBusInfoGen();

  /// File path: assets/image/bus_info/bus_info.png
  AssetGenImage get busInfo => const AssetGenImage('assets/image/bus_info/bus_info.png');

  /// List of all assets
  List<AssetGenImage> get values => [busInfo];
}

class $AssetsImageMainGen {
  const $AssetsImageMainGen();

  /// File path: assets/image/main/background.png
  AssetGenImage get background => const AssetGenImage('assets/image/main/background.png');

  /// File path: assets/image/main/bread_map.png
  AssetGenImage get breadMap => const AssetGenImage('assets/image/main/bread_map.png');

  /// File path: assets/image/main/bus_info.png
  AssetGenImage get busInfo => const AssetGenImage('assets/image/main/bus_info.png');

  /// File path: assets/image/main/calendar.png
  AssetGenImage get calendar => const AssetGenImage('assets/image/main/calendar.png');

  /// File path: assets/image/main/content_0.png
  AssetGenImage get content0 => const AssetGenImage('assets/image/main/content_0.png');

  /// File path: assets/image/main/guest_book.png
  AssetGenImage get guestBook => const AssetGenImage('assets/image/main/guest_book.png');

  /// File path: assets/image/main/kakao_map.png
  AssetGenImage get kakaoMap => const AssetGenImage('assets/image/main/kakao_map.png');

  /// File path: assets/image/main/me_account.png
  AssetGenImage get meAccount => const AssetGenImage('assets/image/main/me_account.png');

  /// File path: assets/image/main/mother_accout.png
  AssetGenImage get motherAccout => const AssetGenImage('assets/image/main/mother_accout.png');

  /// File path: assets/image/main/naver_map.png
  AssetGenImage get naverMap => const AssetGenImage('assets/image/main/naver_map.png');

  /// File path: assets/image/main/place_marker.png
  AssetGenImage get placeMarker => const AssetGenImage('assets/image/main/place_marker.png');

  /// File path: assets/image/main/t_map.png
  AssetGenImage get tMap => const AssetGenImage('assets/image/main/t_map.png');

  /// File path: assets/image/main/wedding_date.png
  AssetGenImage get weddingDate => const AssetGenImage('assets/image/main/wedding_date.png');

  /// File path: assets/image/main/wedding_hall_marker.png
  AssetGenImage get weddingHallMarker => const AssetGenImage('assets/image/main/wedding_hall_marker.png');

  /// File path: assets/image/main/wife_account.png
  AssetGenImage get wifeAccount => const AssetGenImage('assets/image/main/wife_account.png');

  /// File path: assets/image/main/wife_father_account.png
  AssetGenImage get wifeFatherAccount => const AssetGenImage('assets/image/main/wife_father_account.png');

  /// File path: assets/image/main/wife_mother_account.png
  AssetGenImage get wifeMotherAccount => const AssetGenImage('assets/image/main/wife_mother_account.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    background,
    breadMap,
    busInfo,
    calendar,
    content0,
    guestBook,
    kakaoMap,
    meAccount,
    motherAccout,
    naverMap,
    placeMarker,
    tMap,
    weddingDate,
    weddingHallMarker,
    wifeAccount,
    wifeFatherAccount,
    wifeMotherAccount,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsImageGen image = $AssetsImageGen();
}

class AssetGenImage {
  const AssetGenImage(this._assetName, {this.size, this.flavors = const {}, this.animation});

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({required this.isAnimation, required this.duration, required this.frames});

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
