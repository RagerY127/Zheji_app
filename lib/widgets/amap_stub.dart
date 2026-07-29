import 'package:flutter/material.dart';
import '../models/attraction.dart';

/// Web 平台地图占位组件
class AMapPlatform extends StatelessWidget {
  final List<Attraction> attractions;
  final Attraction? selectedAttraction;
  final Function(Attraction)? onAttractionSelected;
  final double initialLatitude;
  final double initialLongitude;
  final String pinImageBase64;
  final bool isTripMode;
  final List<Map<String, dynamic>>? routeSegments;

  const AMapPlatform({
    super.key,
    required this.attractions,
    this.selectedAttraction,
    this.onAttractionSelected,
    this.initialLatitude = 39.9042,
    this.initialLongitude = 116.4074,
    this.pinImageBase64 = '',
    this.isTripMode = false,
    this.routeSegments,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade200,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.map, size: 48, color: Colors.grey),
            const SizedBox(height: 12),
            Text(
              '地图功能暂不支持 Web 平台',
              style: TextStyle(
                fontSize: 14,
                fontFamily: 'SimHei',
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '请使用 Android/iOS 设备查看',
              style: TextStyle(
                fontSize: 12,
                fontFamily: 'SimHei',
                color: Colors.grey.shade400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
