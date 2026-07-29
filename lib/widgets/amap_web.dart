import 'dart:async';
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
  final List<int>? dayAssignments;
  final int? selectedDay;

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
  static const String _viewType = 'amap-web-view';
  static bool _registered = false;
  Timer? _reloadTimer;

  @override
  void initState() {
    super.initState();
    _registerViewFactory();
  }

  void _registerViewFactory() {
    if (_registered) return;
    _registered = true;
    ui_web.platformViewRegistry.registerViewFactory(_viewType, (int viewId) {
      final iframe = html.IFrameElement()
        ..style.border = 'none'
        ..style.width = '100%'
        ..style.height = '100%'
        ..srcdoc = _buildMapHtml();
      return iframe;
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
    var selectedDay = $selectedDayJson;
    var dayColors = ['#4A90E2','#E24A4A','#4AE24A','#E2A04A','#A04AE2','#4AE2E2'];

    function isVisible(day) {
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
          parent.postMessage({type:'marker_click',id:a.id},'*');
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
        if (!isVisible(day)) return;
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
          parent.postMessage({type:'marker_click',id:a.id},'*');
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

      var pairs = [];
      for (var i = 0; i < attractions.length - 1; i++) {
        var fromDay = dayAssignments ? dayAssignments[i] : 0;
        var toDay = dayAssignments ? dayAssignments[i+1] : 0;
        if (fromDay !== toDay) continue;
        if (!isVisible(fromDay)) continue;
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

  void _updateIframeContent() {
    final iframes = html.document.querySelectorAll('iframe');
    for (final element in iframes) {
      final iframe = element as html.IFrameElement;
      if (iframe.srcdoc != null && iframe.srcdoc!.contains('amap.com')) {
        iframe.srcdoc = _buildMapHtml();
        return;
      }
    }
  }

  @override
  void didUpdateWidget(covariant AMapPlatformWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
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
    final routeChanged = oldWidget.routeSegments != widget.routeSegments;
    final dayChanged = oldWidget.selectedDay != widget.selectedDay;

    if (attractionsChanged || routeChanged || dayChanged) {
      debugPrint(
        'WebMap: data changed, scheduling iframe update (dayChanged=$dayChanged)',
      );
      _scheduleReload();
    }
  }

  void _scheduleReload() {
    _reloadTimer?.cancel();
    _reloadTimer = Timer(const Duration(milliseconds: 300), () {
      if (mounted) _updateIframeContent();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade200,
      child: HtmlElementView(viewType: _viewType),
    );
  }
}
