import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../models/attraction.dart';

/// Mobile 平台地图组件（使用 webview_flutter）
class AMapPlatform extends StatefulWidget {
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
  State<AMapPlatform> createState() => _AMapPlatformState();
}

class _AMapPlatformState extends State<AMapPlatform> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _isInitialized = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.transparent)
      ..addJavaScriptChannel(
        'onMarkerClick',
        onMessageReceived: (message) {
          _handleMarkerClick(message.message);
        },
      )
      ..addJavaScriptChannel(
        'onMapReady',
        onMessageReceived: (message) {
          _onMapReady();
        },
      )
      ..addJavaScriptChannel(
        'onMapError',
        onMessageReceived: (message) {
          _onMapError(message.message);
        },
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (String url) {
            _onPageFinished();
          },
        ),
      )
      ..loadFlutterAsset('assets/amap.html');
  }

  void _onPageFinished() {
    if (!mounted) return;
    Future.delayed(const Duration(milliseconds: 300), () {
      _initMap();
    });
  }

  void _onMapReady() {
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _isInitialized = true;
      _errorMessage = null;
    });
  }

  void _onMapError(String message) {
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _errorMessage = message;
    });
  }

  void _handleMarkerClick(String message) {
    final id = int.tryParse(message);
    if (id != null) {
      final attraction = widget.attractions.firstWhere(
        (a) => a.id == id,
        orElse: () => widget.attractions.first,
      );
      widget.onAttractionSelected?.call(attraction);
    }
  }

  @override
  void didUpdateWidget(covariant AMapPlatform oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_isInitialized) {
      if (oldWidget.attractions.length != widget.attractions.length ||
          oldWidget.pinImageBase64 != widget.pinImageBase64) {
        _initMap();
      }
      if (oldWidget.selectedAttraction?.id != widget.selectedAttraction?.id) {
        _updateSelectedMarker();
      }
      if (widget.isTripMode && widget.routeSegments != null) {
        _updateRouteSegments();
      }
    }
  }

  void _updateSelectedMarker() {
    if (widget.selectedAttraction != null) {
      _controller.runJavaScript('''
        if (window.updateSelectedMarker) {
          window.updateSelectedMarker(${widget.selectedAttraction!.id});
        }
      ''');
    }
  }

  void _updateRouteSegments() {
    if (widget.routeSegments != null) {
      final segmentsJson = jsonEncode(widget.routeSegments);
      _controller.runJavaScript('''
        if (window.updateRouteSegments) {
          window.updateRouteSegments($segmentsJson);
        }
      ''');
    }
  }

  void _initMap() {
    if (!mounted) return;

    final markersJson = widget.attractions
        .map(
          (a) => {
            'id': a.id,
            'name': a.name,
            'latitude': a.latitude,
            'longitude': a.longitude,
            'address': a.address,
          },
        )
        .toList();

    final selectedId = widget.selectedAttraction?.id;
    final markersStr = jsonEncode(markersJson);
    final selectedIdStr = selectedId?.toString() ?? 'null';
    final pinImageStr = widget.pinImageBase64.isNotEmpty
        ? '"data:image/png;base64,${widget.pinImageBase64}"'
        : 'null';

    _controller.runJavaScript('''
      if (window.initMap) {
        window.initMap(
          ${widget.initialLongitude},
          ${widget.initialLatitude},
          $markersStr,
          $selectedIdStr,
          $pinImageStr,
          ${widget.isTripMode}
        );
      } else {
        console.error('initMap function not found');
      }
    ''');

    if (widget.isTripMode && widget.routeSegments != null) {
      final segmentsJson = jsonEncode(widget.routeSegments);
      _controller.runJavaScript('''
        setTimeout(function() {
          if (window.updateRouteSegments) {
            window.updateRouteSegments($segmentsJson);
          }
        }, 500);
      ''');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade200,
      child: Stack(
        fit: StackFit.expand,
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            Container(
              color: Colors.white.withValues(alpha: 0.8),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 12),
                    Text(
                      '加载地图中...',
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: 'SimHei',
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (_errorMessage != null)
            Container(
              color: Colors.white.withValues(alpha: 0.9),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 48, color: Colors.red),
                    const SizedBox(height: 12),
                    const Text(
                      '地图加载失败',
                      style: TextStyle(fontSize: 16, fontFamily: 'SimHei', color: Colors.red),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _errorMessage!,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
