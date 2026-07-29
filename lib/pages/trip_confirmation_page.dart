import 'dart:math';
import 'package:flutter/material.dart';
import '../i18n/translations.dart';
import '../providers/language_manager.dart';
import '../models/attraction.dart';
import '../services/api_service.dart';
import '../widgets/amap_widget.dart';
import 'city_picker_page.dart';

class TripConfirmationPage extends StatefulWidget {
  final String tripName;
  final DateTime startDate;
  final DateTime endDate;
  final List<Attraction> attractions;

  const TripConfirmationPage({
    super.key,
    required this.tripName,
    required this.startDate,
    required this.endDate,
    required this.attractions,
  });

  @override
  State<TripConfirmationPage> createState() => _TripConfirmationPageState();
}

class _TripConfirmationPageState extends State<TripConfirmationPage>
    with SingleTickerProviderStateMixin {
  late List<Attraction> _attractions;
  late List<int> _dayAssignments;
  final ApiService _apiService = ApiService();
  late TabController _tabController;
  final Map<int, bool> _expandedDays = {};
  List<Map<String, dynamic>>? _routeSegments;
  bool _isLoadingRoute = false;
  bool _useLocalDistance = false;
  int? _selectedDay; // null = 总览，0..N = 第N天

  double _sheetHeight = 0.55;
  double _dragStartY = 0;
  double _sheetStartFraction = 0;

  String get _lang => LanguageManager.instance.lang;
  String t(String key) => AppTranslations.get(key, _lang);

  int get _totalDays => widget.endDate.difference(widget.startDate).inDays + 1;

  @override
  void initState() {
    super.initState();
    _attractions = List.from(widget.attractions);
    _dayAssignments = List<int>.from(List.filled(_attractions.length, 0));
    for (int i = 0; i < _totalDays; i++) {
      _expandedDays[i] = true;
    }
    _tabController = TabController(length: _totalDays + 1, vsync: this);
    _tabController.addListener(_onTabChanged);
    _selectedDay = null; // 初始为总览
    _loadRouteData();
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    setState(() {
      // tab 0 = 总览，tab 1..N = 第0天..第N-1天
      _selectedDay = _tabController.index == 0
          ? null
          : _tabController.index - 1;
    });
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  // Haversine distance in meters
  double _haversineDistance(Attraction a, Attraction b) {
    const r = 6371000.0;
    final dLat = _toRad(b.latitude - a.latitude);
    final dLon = _toRad(b.longitude - a.longitude);
    final lat1 = _toRad(a.latitude);
    final lat2 = _toRad(b.latitude);
    final h =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1) * cos(lat2) * sin(dLon / 2) * sin(dLon / 2);
    final c = 2 * atan2(sqrt(h), sqrt(1 - h));
    return r * c;
  }

  double _toRad(double deg) => deg * pi / 180;

  // Estimate driving duration from straight-line distance (assume ~30km/h avg)
  int _estimateDurationSec(double distanceMeters) {
    return (distanceMeters / 30000 * 3600).round();
  }

  Future<void> _loadRouteData() async {
    if (_attractions.length < 2) {
      setState(() {
        _routeSegments = [];
        _isLoadingRoute = false;
      });
      return;
    }
    setState(() => _isLoadingRoute = true);
    try {
      final coordinates = _attractions
          .map((a) => {'latitude': a.latitude, 'longitude': a.longitude})
          .toList();
      debugPrint('Route: sending ${coordinates.length} coords');
      final result = await _apiService.planRoute(coordinates);
      debugPrint('Route: response=$result');
      if (result['segments'] != null &&
          (result['segments'] as List).isNotEmpty) {
        final segments = (result['segments'] as List)
            .map((s) => Map<String, dynamic>.from(s as Map))
            .toList();
        debugPrint('Route: ${segments.length} segments from API');
        if (mounted) {
          setState(() {
            _routeSegments = segments;
            _isLoadingRoute = false;
            _useLocalDistance = false;
          });
        }
      } else {
        debugPrint('Route: API returned no segments, using local calculation');
        if (mounted) {
          setState(() {
            _routeSegments = _buildLocalSegments();
            _isLoadingRoute = false;
            _useLocalDistance = true;
          });
        }
      }
    } catch (e) {
      debugPrint('Route error: $e, using local calculation');
      if (mounted) {
        setState(() {
          _routeSegments = _buildLocalSegments();
          _isLoadingRoute = false;
          _useLocalDistance = true;
        });
      }
    }
  }

  List<Map<String, dynamic>> _buildLocalSegments() {
    final segments = <Map<String, dynamic>>[];
    for (int i = 0; i < _attractions.length - 1; i++) {
      final dist = _haversineDistance(_attractions[i], _attractions[i + 1]);
      // Multiply by 1.3 to approximate road distance vs straight line
      final roadDist = dist * 1.3;
      segments.add({
        'distance': roadDist.round(),
        'duration': _estimateDurationSec(roadDist),
      });
    }
    return segments;
  }

  void _reorderAttraction(
    int draggedGlobalIdx,
    int targetGlobalIdx, {
    int? forceDay,
  }) {
    if (draggedGlobalIdx == targetGlobalIdx && forceDay == null) return;
    setState(() {
      final item = _attractions.removeAt(draggedGlobalIdx);
      final day = _dayAssignments.removeAt(draggedGlobalIdx);
      final actualIdx = targetGlobalIdx.clamp(0, _attractions.length);
      _attractions.insert(actualIdx, item);
      _dayAssignments.insert(actualIdx, forceDay ?? day);
    });
    _loadRouteData();
  }

  List<Attraction> _getDayAttractions(int dayIndex) {
    return [
      for (int i = 0; i < _attractions.length; i++)
        if (_dayAssignments[i] == dayIndex) _attractions[i],
    ];
  }

  List<int> _getDayGlobalIndices(int dayIndex) {
    return [
      for (int i = 0; i < _attractions.length; i++)
        if (_dayAssignments[i] == dayIndex) i,
    ];
  }

  Color _getDayColor(int day) {
    final colors = [
      const Color(0xFF4A90E2),
      const Color(0xFFE24A4A),
      const Color(0xFF4AE24A),
      const Color(0xFFE2A04A),
      const Color(0xFFA04AE2),
      const Color(0xFF4AE2E2),
      const Color(0xFFE24AE2),
      const Color(0xFF4AE2A0),
    ];
    return colors[day % colors.length];
  }

  String _formatDate(DateTime date) {
    return '${date.month.toString().padLeft(2, '0')}.${date.day.toString().padLeft(2, '0')}';
  }

  String _getWeekday(DateTime date) {
    final keys = [
      'weekday_mon',
      'weekday_tue',
      'weekday_wed',
      'weekday_thu',
      'weekday_fri',
      'weekday_sat',
      'weekday_sun',
    ];
    return t(keys[date.weekday - 1]);
  }

  String _formatDuration(int seconds) {
    if (seconds < 60) return '${seconds}s';
    final minutes = seconds ~/ 60;
    if (minutes < 60) return '${minutes}min';
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    return '${hours}h${mins > 0 ? '$mins min' : ''}';
  }

  Map<String, dynamic>? _getSegmentBetween(int a, int b) {
    if (_routeSegments == null) return null;
    final minIdx = a < b ? a : b;
    final maxIdx = a < b ? b : a;
    if (minIdx >= 0 &&
        minIdx < _routeSegments!.length &&
        maxIdx == minIdx + 1) {
      return _routeSegments![minIdx];
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: createAMapWidget(
              attractions: _attractions,
              isTripMode: true,
              routeSegments: _routeSegments,
              dayAssignments: _dayAssignments,
              selectedDay: _selectedDay,
              onAttractionSelected: (_) {},
            ),
          ),
          Positioned(top: 0, left: 0, right: 0, child: _buildHeaderOverlay()),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: screenHeight * _sheetHeight,
            child: _buildDraggableSheet(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderOverlay() {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        left: 16,
        right: 16,
        bottom: 8,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0.95),
            Colors.white.withValues(alpha: 0.0),
          ],
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.arrow_back,
                  size: 24,
                  color: Color(0xFF333333),
                ),
              ),
              const Spacer(),
              Text(
                widget.tripName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'SimHei',
                  color: Color(0xFF333333),
                ),
              ),
              const Spacer(),
              const SizedBox(width: 24),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${_formatDate(widget.startDate)}至${_formatDate(widget.endDate)} ${_totalDays}${t('days_unit')}${_totalDays - 1}${t('nights_unit')}',
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF666666),
                  fontFamily: 'SimHei',
                ),
              ),
              const Icon(
                Icons.chevron_right,
                size: 14,
                color: Color(0xFF999999),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDraggableSheet() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Column(
        children: [
          // Sheet resize handle - only this area triggers resize
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onVerticalDragStart: (details) {
              _dragStartY = details.globalPosition.dy;
              _sheetStartFraction = _sheetHeight;
            },
            onVerticalDragUpdate: (details) {
              final h = MediaQuery.of(context).size.height;
              setState(
                () => _sheetHeight =
                    (_sheetStartFraction +
                            (_dragStartY - details.globalPosition.dy) / h)
                        .clamp(0.3, 0.85),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildOverviewTab(),
                ...List.generate(_totalDays, (i) => _buildDayTab(i)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        labelColor: const Color(0xFF333333),
        unselectedLabelColor: const Color(0xFF999999),
        indicatorColor: const Color(0xFF4A90E2),
        indicatorWeight: 3,
        labelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          fontFamily: 'SimHei',
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 14,
          fontFamily: 'SimHei',
        ),
        tabs: [
          Tab(text: t('overview')),
          ...List.generate(_totalDays, (i) {
            final date = widget.startDate.add(Duration(days: i));
            return Tab(text: '${_formatDate(date)} ${_getWeekday(date)}');
          }),
        ],
      ),
    );
  }

  Widget _buildOverviewTab() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      itemCount: _totalDays,
      itemBuilder: (context, index) => _buildDaySection(index),
    );
  }

  Widget _buildDayTab(int dayIndex) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      children: [_buildDaySection(dayIndex)],
    );
  }

  Widget _buildDaySection(int dayIndex) {
    final date = widget.startDate.add(Duration(days: dayIndex));
    final dayAttractions = _getDayAttractions(dayIndex);
    final dayGlobalIndices = _getDayGlobalIndices(dayIndex);
    final isExpanded = _expandedDays[dayIndex] ?? true;
    final dayColor = _getDayColor(dayIndex);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: dayColor.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: dayColor.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => setState(() => _expandedDays[dayIndex] = !isExpanded),
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Text(
                    '${_formatDate(date)} ',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'SimHei',
                      color: dayColor,
                    ),
                  ),
                  Text(
                    _getWeekday(date),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'SimHei',
                      color: dayColor.withValues(alpha: 0.6),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    t('add_note'),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFFCCCCCC),
                      fontFamily: 'SimHei',
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: const Color(0xFF999999),
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded) ...[
            const Divider(height: 1, color: Color(0xFFF0F0F0)),
            // Cross-day drop zone - always visible minimum height to receive drops
            DragTarget<int>(
              onWillAcceptWithDetails: (details) =>
                  _dayAssignments[details.data] != dayIndex,
              onAcceptWithDetails: (details) {
                setState(() {
                  _dayAssignments[details.data] = dayIndex;
                });
                _loadRouteData();
              },
              builder: (context, candidateData, rejectedData) {
                final isTargeted = candidateData.isNotEmpty;
                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  // Always has minimum height so drops can land here
                  height: isTargeted ? null : 20,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isTargeted
                        ? dayColor.withValues(alpha: 0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: isTargeted
                        ? Border.all(
                            color: dayColor.withValues(alpha: 0.5),
                            width: 2,
                          )
                        : null,
                  ),
                  child: isTargeted
                      ? Center(
                          child: Text(
                            '释放以添加到${_formatDate(date)}',
                            style: TextStyle(
                              fontSize: 13,
                              color: dayColor,
                              fontFamily: 'SimHei',
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                );
              },
            ),
            // Attraction cards with drag support
            for (
              int localIdx = 0;
              localIdx < dayAttractions.length;
              localIdx++
            ) ...[
              // Insert zone before this card (for same-day reorder insertion)
              _buildInsertZone(
                dayIndex: dayIndex,
                beforeGlobalIndex: dayGlobalIndices[localIdx],
                dayColor: dayColor,
              ),
              if (localIdx > 0)
                _buildDistanceSegment(
                  dayGlobalIndices[localIdx - 1],
                  dayGlobalIndices[localIdx],
                  dayColor,
                ),
              _buildDraggableAttractionCard(
                attraction: dayAttractions[localIdx],
                globalIndex: dayGlobalIndices[localIdx],
                localNumber: localIdx + 1,
                dayColor: dayColor,
              ),
            ],
            // Insert zone at the end (for same-day reorder insertion at end)
            if (dayAttractions.isNotEmpty)
              _buildInsertZone(
                dayIndex: dayIndex,
                beforeGlobalIndex: null,
                dayColor: dayColor,
              ),
            GestureDetector(
              onTap: () => _onAddMore(dayIndex),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_circle_outline,
                      size: 20,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      t('add'),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade400,
                        fontFamily: 'SimHei',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDraggableAttractionCard({
    required Attraction attraction,
    required int globalIndex,
    required int localNumber,
    required Color dayColor,
  }) {
    return _buildAttractionCard(
      attraction: attraction,
      globalIndex: globalIndex,
      localNumber: localNumber,
      dayColor: dayColor,
      draggableGlobalIndex: globalIndex,
    );
  }

  /// 插入区域：放在卡片之前/之后，用于接收拖放（同天排序+跨天移动）
  Widget _buildInsertZone({
    required int dayIndex,
    required int? beforeGlobalIndex,
    required Color dayColor,
  }) {
    return DragTarget<int>(
      onWillAcceptWithDetails: (details) {
        final draggedIdx = details.data;
        // 不允许放在自己的位置
        if (draggedIdx == beforeGlobalIndex) return false;
        return true;
      },
      onAcceptWithDetails: (details) {
        final draggedGlobalIdx = details.data;
        final sameDay = _dayAssignments[draggedGlobalIdx] == dayIndex;

        // 计算目标全局索引（在remove之前的原始索引）
        int rawTargetIdx;
        if (beforeGlobalIndex == null) {
          // 放在该天末尾
          final dayIndices = _getDayGlobalIndices(dayIndex);
          if (dayIndices.isEmpty) {
            // 该天没有景点，直接改日期
            setState(() {
              _dayAssignments[draggedGlobalIdx] = dayIndex;
            });
            _loadRouteData();
            return;
          }
          rawTargetIdx = dayIndices.last + 1;
        } else {
          rawTargetIdx = beforeGlobalIndex;
        }

        // 根据 draggedIdx 与 rawTargetIdx 的相对位置，算出传给 _reorderAttraction 的 target
        // 因为 remove(dragged) 会改变后续索引
        int effectiveTarget;
        if (draggedGlobalIdx < rawTargetIdx) {
          effectiveTarget = rawTargetIdx - 1;
        } else {
          effectiveTarget = rawTargetIdx;
        }

        if (sameDay && draggedGlobalIdx == effectiveTarget) return;

        if (sameDay) {
          // 同天排序：只需要 reorder
          _reorderAttraction(draggedGlobalIdx, effectiveTarget);
        } else {
          // 跨天：先 reorder，再把新位置的 day 设置成目标 day
          _reorderAttraction(
            draggedGlobalIdx,
            effectiveTarget,
            forceDay: dayIndex,
          );
        }
      },
      builder: (context, candidateData, rejectedData) {
        final isTargeted = candidateData.isNotEmpty;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          margin: const EdgeInsets.symmetric(horizontal: 12),
          height: isTargeted ? 36 : 6,
          decoration: BoxDecoration(
            color: isTargeted
                ? dayColor.withValues(alpha: 0.15)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: isTargeted
                ? Border.all(color: dayColor.withValues(alpha: 0.6), width: 2)
                : null,
          ),
          child: isTargeted
              ? Center(
                  child: Icon(
                    Icons.add_location_alt,
                    color: dayColor,
                    size: 18,
                  ),
                )
              : null,
        );
      },
    );
  }

  Widget _buildAttractionCard({
    required Attraction attraction,
    required int globalIndex,
    required int localNumber,
    required Color dayColor,
    int? draggableGlobalIndex,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Only the drag handle icon is draggable - avoids ListView scroll conflict
          if (draggableGlobalIndex != null)
            LongPressDraggable<int>(
              data: draggableGlobalIndex,
              axis: Axis.vertical,
              feedback: Material(
                elevation: 8,
                color: Colors.transparent,
                child: Container(
                  width: 320,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.drag_handle, color: dayColor, size: 24),
                      const SizedBox(width: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: attraction.imageUrl.isNotEmpty
                            ? Image.network(
                                attraction.imageUrl,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => _placeholderImg(),
                              )
                            : _placeholderImg(),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          '$localNumber.${attraction.name}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              childWhenDragging: const SizedBox(width: 20, height: 20),
              child: const Icon(
                Icons.drag_handle,
                color: Color(0xFF999999),
                size: 20,
              ),
            )
          else
            const Icon(Icons.drag_handle, color: Color(0xFF999999), size: 20),
          const SizedBox(width: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: attraction.imageUrl.isNotEmpty
                ? Image.network(
                    attraction.imageUrl,
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _placeholderImg(),
                  )
                : _placeholderImg(),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$localNumber.${attraction.name}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'SimHei',
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 4),
                GestureDetector(
                  onTap: () => _editNote(attraction),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            attraction.description.isNotEmpty
                                ? attraction.description
                                : t('add_note'),
                            style: TextStyle(
                              fontSize: 12,
                              color: attraction.description.isNotEmpty
                                  ? const Color(0xFF666666)
                                  : const Color(0xFFCCCCCC),
                              fontFamily: 'SimHei',
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Icon(
                          Icons.edit,
                          size: 13,
                          color: Color(0xFFCCCCCC),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 3,
            height: 36,
            margin: const EdgeInsets.only(top: 10),
            decoration: BoxDecoration(
              color: dayColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDistanceSegment(int globalA, int globalB, Color dayColor) {
    final segment = _getSegmentBetween(globalA, globalB);
    if (segment == null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
        child: Row(
          children: [
            Icon(Icons.directions_car, size: 16, color: Colors.grey.shade400),
            const SizedBox(width: 6),
            Text(
              _isLoadingRoute ? '计算中...' : '-',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade400,
                fontFamily: 'SimHei',
              ),
            ),
          ],
        ),
      );
    }
    final distanceM = (segment['distance'] as num).toDouble();
    final distanceKm = distanceM / 1000;
    final durationSec = (segment['duration'] as num).toInt();
    final suffix = _useLocalDistance ? ' (直线估算)' : '';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      child: Row(
        children: [
          Icon(Icons.directions_car, size: 16, color: dayColor),
          const SizedBox(width: 6),
          Text(
            '${distanceKm.toStringAsFixed(1)}km · ${_formatDuration(durationSec)}$suffix',
            style: TextStyle(
              fontSize: 12,
              color: dayColor,
              fontFamily: 'SimHei',
            ),
          ),
        ],
      ),
    );
  }

  Widget _placeholderImg() {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(Icons.image, color: Colors.grey.shade400, size: 22),
    );
  }

  void _editNote(Attraction attraction) {
    final controller = TextEditingController(text: attraction.description);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          attraction.name,
          style: const TextStyle(fontFamily: 'SimHei'),
        ),
        content: TextField(
          controller: controller,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: t('add_note'),
            border: const OutlineInputBorder(),
          ),
          style: const TextStyle(fontFamily: 'SimHei'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              t('clear'),
              style: const TextStyle(fontFamily: 'SimHei'),
            ),
          ),
          TextButton(
            onPressed: () {
              final idx = _attractions.indexOf(attraction);
              if (idx >= 0) {
                setState(() {
                  _attractions[idx] = Attraction(
                    id: attraction.id,
                    name: attraction.name,
                    country: attraction.country,
                    province: attraction.province,
                    city: attraction.city,
                    district: attraction.district,
                    address: attraction.address,
                    latitude: attraction.latitude,
                    longitude: attraction.longitude,
                    imageUrl: attraction.imageUrl,
                    description: controller.text,
                    ticketPrice: attraction.ticketPrice,
                    ticketNote: attraction.ticketNote,
                    category: attraction.category,
                    rating: attraction.rating,
                    visitCount: attraction.visitCount,
                    isPopular: attraction.isPopular,
                  );
                });
              }
              Navigator.pop(ctx);
            },
            child: Text(
              'OK',
              style: TextStyle(
                color: Colors.blue.shade400,
                fontFamily: 'SimHei',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _onAddMore(int dayIndex) async {
    debugPrint('AddMore: pushing CityPickerPage, dayIndex=$dayIndex');
    final result = await Navigator.push<List<Attraction>>(
      context,
      MaterialPageRoute(
        builder: (_) => CityPickerPage(
          existingAttractions: _attractions,
          onAttractionsSelected: (city, attractions) {},
        ),
      ),
    );
    debugPrint('AddMore: Navigator.push returned: $result');
    if (result != null && result.isNotEmpty) {
      debugPrint('AddMore: got ${result.length} attractions from navigator');
      final existingIds = _attractions.map((a) => a.id).toSet();
      debugPrint('AddMore: existing IDs: $existingIds');
      final newAttractions = result
          .where((a) => !existingIds.contains(a.id))
          .toList();
      debugPrint(
        'AddMore: new attractions after filter: ${newAttractions.length}',
      );

      if (newAttractions.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '这些景点已经添加过了 (${result.length}个)',
                style: const TextStyle(fontFamily: 'SimHei'),
              ),
              duration: const Duration(seconds: 2),
            ),
          );
        }
        return;
      }

      if (mounted) {
        setState(() {
          for (final a in newAttractions) {
            _attractions.add(a);
            _dayAssignments.add(dayIndex);
          }
          debugPrint('AddMore: total attractions now: ${_attractions.length}');
        });
        _loadRouteData();
      }
    } else {
      debugPrint('AddMore: result is null or empty');
    }
  }
}
