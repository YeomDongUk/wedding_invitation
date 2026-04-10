import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_naver_map_web/flutter_naver_map_web.dart';
import 'package:url_launcher/url_launcher.dart';

class NaverMapWidget extends StatelessWidget {
  const NaverMapWidget({
    super.key,
    this.lat = 36.346404,
    this.lng = 127.3840937,
    this.zoom = 14,
    this.places = const [],
    this.zoomControl = false,
  });

  final double lat;
  final double lng;
  final int zoom;
  final List<Place> places;
  final bool zoomControl;

  @override
  Widget build(BuildContext context) {
    return NaverMapWeb(
      clientId: 'fpjp3svq7b',
      initialLatitude: lat,
      initialLongitude: lng,
      initialZoom: zoom,
      zoomControl: zoomControl,
      onMarkerClick: (place) {
        final url = place.description;
        if (url != null) unawaited(launchUrl(Uri.parse(url)));
      },
      places: [
        const Place(
          id: 'wedding_hall',
          latitude: 36.346404,
          longitude: 127.3840937,
          name: '라포르테 웨딩홀',
          markerIcon: NaverMarkerIcon.fromHtml(
            content: '''
                <div style="text-align:center;">
                  <img src="assets/image/main/wedding_hall_marker.png" width="30" height="35"/>
                  <div style="font-size:12px; margin-top:4px;">라포르테<br/>웨딩홀</div>
                </div>''',
            width: 70,
            height: 40,
          ),
        ),
        ...places,
      ],
    );
  }
}
