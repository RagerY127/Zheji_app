import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_windows/webview_windows.dart';
import '../models/attraction.dart';

/// 非 Web 平台地图组件（Android/iOS/Windows）
class AMapPlatformWidget extends StatefulWidget {
  final List<Attraction> attractions;
  final Attraction? selectedAttraction;
  final Function(Attraction)? onAttractionSelected;
  final double initialLatitude;
  final double initialLongitude;
  final String pinImageBase64;
  final bool isTripMode;
  final List<Map<String, dynamic>>? routeSegments;

  const AMapPlatformWidget({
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
  State<AMapPlatformWidget> createState() => _AMapPlatformWidgetState();
}

class _AMapPlatformWidgetState extends State<AMapPlatformWidget> {
  WebViewController? _mobileController;
  WebviewController? _windowsController;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    if (defaultTargetPlatform == TargetPlatform.windows) {
      _initWindowsWebView();
    } else {
      _initMobileWebView();
    }
  }

  Future<void> _initMobileWebView() async {
    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..addJavaScriptChannel(
        'onMarkerClick',
        onMessageReceived: (JavaScriptMessage message) {
          _handleMarkerClick(message.message);
        },
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (String url) {
            _onPageFinished();
          },
          onWebResourceError: (WebResourceError error) {
            setState(() {
              _isLoading = false;
              _errorMessage = '地图加载失败: ${error.description}';
            });
          },
        ),
      );

    // 构建地图 HTML
    final htmlContent = _buildMapHtml();
    await controller.loadHtmlString(htmlContent);

    setState(() {
      _mobileController = controller;
      _isLoading = false;
    });
  }

  Future<void> _initWindowsWebView() async {
    final controller = WebviewController();
    await controller.initialize();

    controller.webMessage.listen((event) {
      if (event is String) {
        try {
          final data = jsonDecode(event) as Map<String, dynamic>;
          if (data['type'] == 'marker_click') {
            _handleMarkerClick(data['id'].toString());
          }
        } catch (e) {
          // ignore
        }
      }
    });

    final htmlContent = _buildMapHtml();
    await controller.loadStringContent(htmlContent);

    setState(() {
      _windowsController = controller;
      _isLoading = false;
    });
  }

  String _buildMapHtml() {
    final markersJson = jsonEncode(
      widget.attractions
          .map(
            (a) => {
              'id': a.id,
              'name': a.name,
              'latitude': a.latitude,
              'longitude': a.longitude,
              'address': a.address,
            },
          )
          .toList(),
    );

    final selectedId = widget.selectedAttraction?.id.toString() ?? 'null';
    final pinImageStr = widget.pinImageBase64.isNotEmpty
        ? '"data:image/png;base64,${widget.pinImageBase64}"'
        : 'null';

    return '''
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    html, body { width: 100%; height: 100%; overflow: hidden; }
    #map { width: 100%; height: 100%; }
    .marker-pin {
      position: relative;
      width: 30px; height: 42px;
      transform: translate(-50%, -100%);
      cursor: pointer;
    }
    .marker-pin img { width: 100%; height: 100%; object-fit: contain; }
    .marker-pin.selected { filter: drop-shadow(0 0 8px rgba(255,87,34,0.8)); }
    .marker-number {
      width: 28px; height: 28px; border-radius: 50%;
      display: flex; align-items: center; justify-content: center;
      color: white; font-size: 14px; font-weight: bold;
      box-shadow: 0 2px 6px rgba(0,0,0,0.3); cursor: pointer;
    }
    .distance-label {
      background: rgba(255,255,255,0.95); padding: 4px 8px;
      border-radius: 12px; font-size: 11px; color: #333;
      box-shadow: 0 1px 4px rgba(0,0,0,0.2); white-space: nowrap;
    }
  </style>
  <script>
    window._AMapSecurityConfig = { securityJsCode: '9b7b510eb67cc0b8becb99ba3c6bf8e8' };
  </script>
  <script src="https://webapi.amap.com/maps?v=2.0&key=092e5da1ad49007eb88514da1beb36cc"></script>
</head>
<body>
  <div id="map"></div>
  <script>
    var map, markers=[], polylines=[], distanceLabels=[];
    var attractions = $markersJson;
    var selectedId = $selectedId;
    var pinImageUrl = $pinImageStr;
    var isTripMode = ${widget.isTripMode};
    var dayColors = ['#4A90E2','#E24A4A','#4AE24A','#E2A04A','#A04AE2','#4AE2E2'];

    function init() {
      map = new AMap.Map('map', {
        zoom: 11,
        center: [${widget.initialLongitude}, ${widget.initialLatitude}],
        viewMode: '2D'
      });
      if (isTripMode) { addTripMarkers(); drawRouteLines(); }
      else { addMarkers(); }
      if (selectedId !== null) selectMarker(selectedId);
    }

    function addMarkers() {
      markers.forEach(m => m.setMap(null));
      markers = [];
      attractions.forEach(function(a) {
        var div = document.createElement('div');
        if (pinImageUrl) {
          div.className = 'marker-pin' + (a.id === selectedId ? ' selected' : '');
          var img = document.createElement('img');
          img.src = pinImageUrl;
          div.appendChild(img);
        } else {
          div.style.cssText = 'background:'+(a.id===selectedId?'#ff5722':'#4a90e2')+';color:white;padding:4px 8px;border-radius:4px;font-size:12px;box-shadow:0 2px 6px rgba(0,0,0,0.3);';
          div.innerHTML = '📍';
        }
        var marker = new AMap.Marker({position:[a.longitude,a.latitude],content:div,offset:new AMap.Pixel(0,0)});
        marker.setMap(map);
        markers.push(marker);
        marker.on('click', function() {
          selectedId = a.id;
          updateMarkerStyles();
          if (window.Flutter) {
            window.Flutter.postMessage(JSON.stringify({type:'marker_click',id:a.id}));
          } else if (window.onMarkerClick) {
            window.onMarkerClick.postMessage(a.id.toString());
          }
        });
      });
      if (markers.length > 0) map.setFitView(markers, false, [60,60,60,60]);
    }

    function addTripMarkers() {
      markers.forEach(m => m.setMap(null));
      markers = [];
      attractions.forEach(function(a, i) {
        var color = dayColors[Math.floor(i/3) % dayColors.length];
        var div = document.createElement('div');
        div.className = 'marker-number';
        div.style.backgroundColor = color;
        div.textContent = i + 1;
        var marker = new AMap.Marker({position:[a.longitude,a.latitude],content:div,offset:new AMap.Pixel(-14,-14)});
        marker.setMap(map);
        markers.push(marker);
        marker.on('click', function() {
          if (window.Flutter) {
            window.Flutter.postMessage(JSON.stringify({type:'marker_click',id:a.id}));
          } else if (window.onMarkerClick) {
            window.onMarkerClick.postMessage(a.id.toString());
          }
        });
      });
      if (markers.length > 0) map.setFitView(markers, false, [60,60,60,60]);
    }

    function drawRouteLines() {
      polylines.forEach(p => p.setMap(null));
      polylines = [];
      distanceLabels.forEach(l => l.setMap(null));
      distanceLabels = [];
      if (attractions.length < 2) return;
      for (var i = 0; i < attractions.length - 1; i++) {
        var from = attractions[i], to = attractions[i+1];
        var color = dayColors[Math.floor(i/3) % dayColors.length];
        var polyline = new AMap.Polyline({
          path: [[from.longitude,from.latitude],[to.longitude,to.latitude]],
          strokeColor: color, strokeWeight: 3, strokeOpacity: 0.8
        });
        polyline.setMap(map);
        polylines.push(polyline);
        var midLng = (from.longitude+to.longitude)/2, midLat = (from.latitude+to.latitude)/2;
        var labelDiv = document.createElement('div');
        labelDiv.className = 'distance-label';
        labelDiv.textContent = '...';
        var label = new AMap.Marker({position:[midLng,midLat],content:labelDiv,offset:new AMap.Pixel(-20,-10),zIndex:100});
        label.setMap(map);
        distanceLabels.push(label);
      }
    }

    function updateMarkerStyles() {
      // Simplified for now
    }

    function selectMarker(id) {
      selectedId = id;
      var a = attractions.find(function(x){return x.id===id;});
      if (a) map.setZoomAndCenter(15, [a.longitude, a.latitude]);
    }

    window.addEventListener('message', function(e) {
      if (e.data && e.data.type === 'update_segments') {
        var segments = e.data.segments;
        distanceLabels.forEach(l => l.setMap(null));
        distanceLabels = [];
        for (var i = 0; i < segments.length && i < attractions.length - 1; i++) {
          var from = attractions[i], to = attractions[i+1];
          var midLng = (from.longitude+to.longitude)/2, midLat = (from.latitude+to.latitude)/2;
          var km = (segments[i].distance/1000).toFixed(1);
          var min = Math.ceil(segments[i].duration/60);
          var div = document.createElement('div');
          div.className = 'distance-label';
          div.textContent = km+'km · '+min+'min';
          var label = new AMap.Marker({position:[midLng,midLat],content:div,offset:new AMap.Pixel(-30,-10),zIndex:100});
          label.setMap(map);
          distanceLabels.push(label);
        }
      }
    });

    if (window.AMap) { init(); }
    else { window.onLoad = function() { init(); }; }
  </script>
</body>
</html>
''';
  }

  void _handleMarkerClick(String idStr) {
    final id = int.tryParse(idStr);
    if (id != null) {
      final attraction = widget.attractions.firstWhere(
        (a) => a.id == id,
        orElse: () => widget.attractions.first,
      );
      widget.onAttractionSelected?.call(attraction);
    }
  }

  void _onPageFinished() {
    // Mobile webview ready
  }

  @override
  void dispose() {
    _windowsController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade200,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (defaultTargetPlatform == TargetPlatform.windows)
            if (_windowsController != null)
              Webview(_windowsController!)
            else
              const Center(child: CircularProgressIndicator())
          else if (_mobileController != null)
            WebViewWidget(controller: _mobileController!)
          else
            const Center(child: CircularProgressIndicator()),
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
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '地图加载失败',
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'SimHei',
                        color: Colors.red,
                      ),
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
