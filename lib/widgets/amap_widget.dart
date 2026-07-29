import 'package:flutter/material.dart';
import '../models/attraction.dart';
import 'amap_platform.dart' if (dart.library.html) 'amap_web.dart';

/// 根据平台返回对应的地图组件
Widget createAMapWidget({
  Key? key,
  required List<Attraction> attractions,
  Attraction? selectedAttraction,
  Function(Attraction)? onAttractionSelected,
  double initialLatitude = 39.9042,
  double initialLongitude = 116.4074,
  String pinImageBase64 = '',
  bool isTripMode = false,
  List<Map<String, dynamic>>? routeSegments,
  List<int>? dayAssignments,
  int? selectedDay,
}) {
  return AMapPlatformWidget(
    key: key,
    attractions: attractions,
    selectedAttraction: selectedAttraction,
    onAttractionSelected: onAttractionSelected,
    initialLatitude: initialLatitude,
    initialLongitude: initialLongitude,
    pinImageBase64: pinImageBase64,
    isTripMode: isTripMode,
    routeSegments: routeSegments,
    dayAssignments: dayAssignments,
    selectedDay: selectedDay,
  );
}
