import 'dart:async';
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
  final List<int>? dayAssignments;
  final int? selectedDay; // null = 总览显示全部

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
    this.dayAssignments,
    this.selectedDay,
  });

  @override
  State<AMapPlatformWidget> createState() => _AMapPlatformWidgetState();
}

class _AMapPlatformWidgetState extends State<AMapPlatformWidget> {
  WebViewController? _mobileController;
  WebviewController? _windowsController;
  bool _isLoading = true;
  String? _errorMessage;
  bool _reloadScheduled = false;
  Timer? _reloadTimer;

  @override
  void initState() {
    super.initState();
    if (defaultTargetPlatform == TargetPlatform.windows) {
      _initWindowsWebView();
    } else {
      _initMobileWebView();
    }
  }

  @override
  void didUpdateWidget(covariant AMapPlatformWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Check if attractions or routeSegments changed
    final attractionsChanged =
        oldWidget.attractions.length != widget.attractions.length ||
        !List.generate(
          oldWidget.attractions.length,
          (i) =>
              oldWidget.attractions[i].id == widget.attractions[i].id &&
              oldWidget.attractions[i].latitude ==
                  widget.attractions[i].latitude &&
              oldWidget.attractions[i].longitude ==
                  widget.attractions[i].longitude,
        ).every((e) => e);
    final routeChanged = !_mapsEqual(
      oldWidget.routeSegments,
      widget.routeSegments,
    );
    final dayChanged = oldWidget.selectedDay != widget.selectedDay;

    if (attractionsChanged || routeChanged || dayChanged) {
      debugPrint(
        'Map: data changed, scheduling reload (attractions=${widget.attractions.length}, routeChanged=$routeChanged, dayChanged=$dayChanged)',
      );
      _scheduleReload();
    }
  }

  void _scheduleReload() {
    // 取消之前的定时器，实现防抖
    _reloadTimer?.cancel();
    _reloadTimer = Timer(const Duration(milliseconds: 300), () {
      if (mounted) {
        _reloadMap();
      }
    });
  }

  bool _mapsEqual(
    List<Map<String, dynamic>>? a,
    List<Map<String, dynamic>>? b,
  ) {
    if (a == null && b == null) return true;
    if (a == null || b == null) return false;
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i]['distance'] != b[i]['distance'] ||
          a[i]['duration'] != b[i]['duration'])
        return false;
    }
    return true;
  }

  Future<void> _reloadMap() async {
    final htmlContent = _buildMapHtml();
    if (defaultTargetPlatform == TargetPlatform.windows &&
        _windowsController != null) {
      await _windowsController!.loadStringContent(htmlContent);
    } else if (_mobileController != null) {
      await _mobileController!.loadHtmlString(htmlContent);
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

    // Pass day assignments to JS
    final dayAssignmentsJson = widget.dayAssignments != null
        ? jsonEncode(widget.dayAssignments)
        : 'null';
    final selectedDayJson = widget.selectedDay == null
        ? 'null'
        : '${widget.selectedDay}';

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
  <script src="https://webapi.amap.com/maps?v=2.0&key=092e5da1ad49007eb88514da1beb36cc&plugin=AMap.Driving"></script>
</head>
<body>
  <div id="map"></div>
  <script>
    var map, markers=[], drivingRoutes=[], distanceLabels=[];
    var attractions = $markersJson;
    var selectedId = $selectedId;
    var pinImageUrl = $pinImageStr;
    var isTripMode = ${widget.isTripMode};
    var dayAssignments = $dayAssignmentsJson;
    var selectedDay = $selectedDayJson; // null = 全部显示
    var dayColors = ['#4A90E2','#E24A4A','#4AE24A','#E2A04A','#A04AE2','#4AE2E2'];

    function isVisible(day) {
      // selectedDay === null: 总览，显示全部
      // selectedDay !== null: 只显示当天
      return selectedDay === null || day === selectedDay;
    }

    function init() {
      map = new AMap.Map('map', {
        zoom: 11,
        center: [${widget.initialLongitude}, ${widget.initialLatitude}],
        viewMode: '2D'
      });
      if (isTripMode) { addTripMarkers(); drawDrivingRoutes(); }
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
          div.innerHTML = '';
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
      var visibleMarkers = [];
      var dayCounters = {};
      attractions.forEach(function(a, i) {
        var day = dayAssignments ? dayAssignments[i] : 0;
        if (!isVisible(day)) return; // 过滤非选中日期的标记
        if (!dayCounters[day]) dayCounters[day] = 0;
        dayCounters[day]++;
        var color = dayColors[day % dayColors.length];
        var div = document.createElement('div');
        div.className = 'marker-number';
        div.style.backgroundColor = color;
        div.textContent = dayCounters[day];
        var marker = new AMap.Marker({position:[a.longitude,a.latitude],content:div,offset:new AMap.Pixel(-14,-14)});
        marker.setMap(map);
        markers.push(marker);
        visibleMarkers.push(marker);
        marker.on('click', function() {
          if (window.Flutter) {
            window.Flutter.postMessage(JSON.stringify({type:'marker_click',id:a.id}));
          } else if (window.onMarkerClick) {
            window.onMarkerClick.postMessage(a.id.toString());
          }
        });
      });
      if (visibleMarkers.length > 0) map.setFitView(visibleMarkers, false, [60,60,60,60]);
    }

    function drawDrivingRoutes() {
      drivingRoutes.forEach(r => r.setMap(null));
      drivingRoutes = [];
      distanceLabels.forEach(l => l.setMap(null));
      distanceLabels = [];
      if (attractions.length < 2) return;

      // Collect same-day pairs (and filtered by selectedDay)
      var pairs = [];
      for (var i = 0; i < attractions.length - 1; i++) {
        var fromDay = dayAssignments ? dayAssignments[i] : 0;
        var toDay = dayAssignments ? dayAssignments[i+1] : 0;
        if (fromDay !== toDay) continue;
        if (!isVisible(fromDay)) continue; // 过滤非选中日期的路线
        pairs.push({from: attractions[i], to: attractions[i+1], day: fromDay});
      }

      if (pairs.length === 0) return;

      var driving = new AMap.Driving({
        map: map,
        hideMarkers: true,
        autoFitView: false,
        policy: AMap.DrivingPolicy.LEAST_TIME
      });

      var completed = 0;
      pairs.forEach(function(pair, idx) {
        var color = dayColors[pair.day % dayColors.length];
        driving.search(
          new AMap.LngLat(pair.from.longitude, pair.from.latitude),
          new AMap.LngLat(pair.to.longitude, pair.to.latitude),
          function(status, result) {
            if (status === 'complete' && result.routes && result.routes.length > 0) {
              var route = result.routes[0];
              var path = [];
              route.steps.forEach(function(step) {
                step.path.forEach(function(p) { path.push([p.lng, p.lat]); });
              });
              var polyline = new AMap.Polyline({
                path: path,
                strokeColor: color,
                strokeWeight: 5,
                strokeOpacity: 0.8,
                lineJoin: 'round',
                lineCap: 'round'
              });
              polyline.setMap(map);
              drivingRoutes.push(polyline);

              var midLng = (pair.from.longitude+pair.to.longitude)/2;
              var midLat = (pair.from.latitude+pair.to.latitude)/2;
              var km = (route.distance/1000).toFixed(1);
              var min = Math.ceil(route.time/60);
              var div = document.createElement('div');
              div.className = 'distance-label';
              div.textContent = km+'km · '+min+'min';
              var label = new AMap.Marker({position:[midLng,midLat],content:div,offset:new AMap.Pixel(-30,-10),zIndex:100});
              label.setMap(map);
              distanceLabels.push(label);
            }
            completed++;
            if (completed === pairs.length && markers.length > 0) {
              map.setFitView(markers, false, [60,60,60,60]);
            }
          }
        );
      });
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
          var fromDay = dayAssignments ? dayAssignments[i] : 0;
          var toDay = dayAssignments ? dayAssignments[i+1] : 0;
          if (fromDay !== toDay) continue;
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
    _reloadTimer?.cancel();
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
