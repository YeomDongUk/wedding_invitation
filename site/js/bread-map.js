(function () {
  'use strict';

  var places = [
    { id: 'sungsim_lotte', name: '성심당 롯데백화점', lat: 36.340241, lng: 127.3899924, type: 'sungsim', url: 'https://map.naver.com/p/entry/place/1170663310' },
    { id: 'sungsim_dcc', name: '성심당 DCC점', lat: 36.3752845, lng: 127.3922447, type: 'sungsim', url: 'https://map.naver.com/p/entry/place/1977855888' },
    { id: 'sungsim_cake', name: '성심당 케익부띠끄', lat: 36.3275242, lng: 127.4267835, type: 'sungsim', url: 'https://map.naver.com/p/entry/place/35644550' },
    { id: 'sungsim_main', name: '성심당 본점', lat: 36.3276671, lng: 127.4273419, type: 'sungsim', url: 'https://map.naver.com/p/entry/place/11871325' },
    { id: 'colmar_bread', name: '콜마르브레드 본점', lat: 36.3694262, lng: 127.3379328, type: 'colmar', url: 'https://map.naver.com/p/entry/place/38712103' },
    { id: 'mongsim_doan', name: '몽심 도안점', lat: 36.3260296, lng: 127.3451265, type: 'mongsim', url: 'https://map.naver.com/p/entry/place/1367748256' },
    { id: 'mongsim_daehung', name: '몽심 대흥점', lat: 36.3251371, lng: 127.4235616, type: 'mongsim', url: 'https://map.naver.com/p/entry/place/1007780014' },
    { id: 'coldbutter_city', name: '콜드버터베이크샵 시청점', lat: 36.3526067, lng: 127.3886515, type: 'coldButter', url: 'https://map.naver.com/p/entry/place/2012963313' },
    { id: 'coldbutter_tan', name: '콜드버터베이크샵 탄방점', lat: 36.3443092, lng: 127.3996184, type: 'coldButter', url: 'https://map.naver.com/p/entry/place/1393597135' },
    { id: 'coldbutter_main', name: '콜드버터베이크샵 본점', lat: 36.3257763, lng: 127.4234064, type: 'coldButter', url: 'https://map.naver.com/p/entry/place/1839529474' },
    { id: 'harehare_doan', name: '하레하레 도안점', lat: 36.3068493, lng: 127.3490991, type: 'harehare', url: 'https://map.naver.com/p/entry/place/815356617' },
    { id: 'harehare_dunsan', name: '하레하레 둔산점', lat: 36.351457, lng: 127.3949666, type: 'harehare', url: 'https://map.naver.com/p/entry/place/37883270' },
    { id: 'quedepain_dunsan', name: '꾸드뱅베이커스하우스', lat: 36.3507369, lng: 127.3798163, type: 'quedepain', url: 'https://map.naver.com/p/entry/place/1280150589' },
    { id: 'quedepain_jijok', name: '꾸드뱅베이커리', lat: 36.3867622, lng: 127.3087484, type: 'quedepain', url: 'https://map.naver.com/p/entry/place/37865853' }
  ];

  var map;
  var markers = [];

  function markerIcon(label) {
    return {
      content: '<div style="text-align:center"><img src="assets/image/main/place_marker.png" width="30" height="35"><div style="font-size:12px;margin-top:4px">' + label + '</div></div>',
      size: new naver.maps.Size(70, 60),
      anchor: new naver.maps.Point(35, 35)
    };
  }

  function clearMarkers() {
    markers.forEach(function (m) { m.setMap(null); });
    markers = [];
  }

  function showMarkers(type) {
    clearMarkers();
    var filtered = places.filter(function (p) { return p.type === type; });
    filtered.forEach(function (p) {
      var marker = new naver.maps.Marker({
        position: new naver.maps.LatLng(p.lat, p.lng),
        map: map,
        icon: markerIcon(p.name)
      });
      naver.maps.Event.addListener(marker, 'click', function () {
        window.open(p.url, '_blank');
      });
      markers.push(marker);
    });

    if (filtered.length > 0) {
      var bounds = new naver.maps.LatLngBounds();
      filtered.forEach(function (p) { bounds.extend(new naver.maps.LatLng(p.lat, p.lng)); });
      map.fitBounds(bounds, { top: 60, right: 60, bottom: 60, left: 60 });
    }
  }

  window.addEventListener('load', function () {
    map = new naver.maps.Map('bread-map', {
      center: new naver.maps.LatLng(36.346404, 127.3840937),
      zoom: 13,
      zoomControl: false
    });

    document.querySelectorAll('.bread-btn').forEach(function (btn) {
      btn.addEventListener('click', function () {
        showMarkers(btn.dataset.type);
      });
    });
  });

  window.addEventListener('resize', function () {
    document.documentElement.style.setProperty('--s', Math.min(1, innerWidth / 1125));
  });
})();
