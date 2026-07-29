import 'dart:convert';
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';
import '../models/attraction.dart';

/// Web 平台地图组件（使用 iframe 嵌入高德地图）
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
  final bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _registerViewFactory();
  }

  void _registerViewFactory() {
    final viewType = 'amap-view-${widget.hashCode}';
    ui_web.platformViewRegistry.registerViewFactory(viewType, (int viewId) {
      final iframe = html.IFrameElement()
        ..style.border = 'none'
        ..style.width = '100%'
        ..style.height = '100%';

      // 构建地图 HTML 内容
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

      final htmlContent =
          '''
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
      parent.postMessage({type:'amap_ready'}, '*');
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
          parent.postMessage({type:'marker_click',id:a.id},'*');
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
          parent.postMessage({type:'marker_click',id:a.id},'*');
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
      markers.forEach(function(m) {
        var a = attractions.find(function(x){return x.id===selectedId;});
        // simplified
      });
    }

    function selectMarker(id) {
      selectedId = id;
      var a = attractions.find(function(x){return x.id===id;});
      if (a) map.setZoomAndCenter(15, [a.longitude, a.latitude]);
    }

    window.addEventListener('message', function(e) {
      if (e.data.type === 'update_segments') {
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

      iframe.srcdoc = htmlContent;
      return iframe;
    });
  }

  @override
  void didUpdateWidget(covariant AMapPlatformWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isTripMode && widget.routeSegments != null) {
      // 通过 postMessage 发送路线数据
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade200,
      child: Stack(
        fit: StackFit.expand,
        children: [
          HtmlElementView(viewType: 'amap-view-${widget.hashCode}'),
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
        ],
      ),
    );
  }
}
