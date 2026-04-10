import 'package:flutter_naver_map_web/flutter_naver_map_web.dart';

enum BreadMarketType { sungsim, colmar, mongsim, coldButter, harehare, quedepain }

class BreadMarket {
  final String id;
  final String name;
  final double lat;
  final double lng;
  final BreadMarketType market;
  final String url;

  const BreadMarket({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    required this.market,
    required this.url,
  });

  static NaverMarkerIcon _icon(String label) => NaverMarkerIcon.fromHtml(
    content:
        '''
        <div style="text-align:center;">
          <img src="assets/image/main/place_marker.png" width="30" height="35"/>
          <div style="font-size:12px; margin-top:4px;">$label</div>
        </div>''',
    width: 40,
    height: 40,
  );

  static Place _place(BreadMarket m) => Place(
    id: m.id,
    latitude: m.lat,
    longitude: m.lng,
    name: m.name,
    description: m.url,
    markerIcon: _icon(m.name),
  );

  static String _naverUrl(String sid) => 'https://map.naver.com/p/entry/place/$sid';

  static final List<BreadMarket> places = [
    BreadMarket(
      id: 'sungsim_lotte',
      name: '성심당 롯데백화점',
      lat: 36.340241,
      lng: 127.3899924,
      market: BreadMarketType.sungsim,
      url: _naverUrl('1170663310'),
    ),
    BreadMarket(
      id: 'sungsim_dcc',
      name: '성심당 DCC점',
      lat: 36.3752845,
      lng: 127.3922447,
      market: BreadMarketType.sungsim,
      url: _naverUrl('1977855888'),
    ),
    BreadMarket(
      id: 'sungsim_cake',
      name: '성심당 케익부띠끄',
      lat: 36.3275242,
      lng: 127.4267835,
      market: BreadMarketType.sungsim,
      url: _naverUrl('35644550'),
    ),
    BreadMarket(
      id: 'sungsim_main',
      name: '성심당 본점',
      lat: 36.3276671,
      lng: 127.4273419,
      market: BreadMarketType.sungsim,
      url: _naverUrl('11871325'),
    ),
    BreadMarket(
      id: 'colmar_bread',
      name: '콜마르브레드 본점',
      lat: 36.3694262,
      lng: 127.3379328,
      market: BreadMarketType.colmar,
      url: _naverUrl('38712103'),
    ),
    BreadMarket(
      id: 'mongsim_doan',
      name: '몽심 도안점',
      lat: 36.3260296,
      lng: 127.3451265,
      market: BreadMarketType.mongsim,
      url: _naverUrl('1367748256'),
    ),
    BreadMarket(
      id: 'mongsim_daehung',
      name: '몽심 대흥점',
      lat: 36.3251371,
      lng: 127.4235616,
      market: BreadMarketType.mongsim,
      url: _naverUrl('1007780014'),
    ),
    BreadMarket(
      id: 'coldbutter_city',
      name: '콜드버터베이크샵 시청점',
      lat: 36.3526067,
      lng: 127.3886515,
      market: BreadMarketType.coldButter,
      url: _naverUrl('2012963313'),
    ),
    BreadMarket(
      id: 'coldbutter_tan',
      name: '콜드버터베이크샵 탄방점',
      lat: 36.3443092,
      lng: 127.3996184,
      market: BreadMarketType.coldButter,
      url: _naverUrl('1393597135'),
    ),
    BreadMarket(
      id: 'coldbutter_main',
      name: '콜드버터베이크샵 본점',
      lat: 36.3257763,
      lng: 127.4234064,
      market: BreadMarketType.coldButter,
      url: _naverUrl('1839529474'),
    ),
    BreadMarket(
      id: 'harehare_doan',
      name: '하레하레 도안점',
      lat: 36.3068493,
      lng: 127.3490991,
      market: BreadMarketType.harehare,
      url: _naverUrl('815356617'),
    ),
    BreadMarket(
      id: 'harehare_dunsan',
      name: '하레하레 둔산점',
      lat: 36.351457,
      lng: 127.3949666,
      market: BreadMarketType.harehare,
      url: _naverUrl('37883270'),
    ),
    BreadMarket(
      id: 'quedepain_dunsan',
      name: '꾸드뱅베이커스하우스',
      lat: 36.3507369,
      lng: 127.3798163,
      market: BreadMarketType.quedepain,
      url: _naverUrl('1280150589'),
    ),
    BreadMarket(
      id: 'quedepain_jijok',
      name: '꾸드뱅베이커리',
      lat: 36.3867622,
      lng: 127.3087484,
      market: BreadMarketType.quedepain,
      url: _naverUrl('37865853'),
    ),
  ];

  static List<Place> get naverPlaces => places.map(_place).toList();

  static List<Place> byType(BreadMarketType type) => places.where((e) => e.market == type).map(_place).toList();
}
