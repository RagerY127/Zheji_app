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
    _dayAssignments = List.filled(_attractions.length, 0);
    for (int i = 0; i < _totalDays; i++) {
      _expandedDays[i] = true;
    }
    _tabController = TabController(length: _totalDays + 1, vsync: this);
    _loadRouteData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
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
      if (result['segments'] != null) {
        final segments = (result['segments'] as List)
            .map((s) => Map<String, dynamic>.from(s as Map))
            .toList();
        debugPrint('Route: ${segments.length} segments');
        if (mounted) {
          setState(() {
            _routeSegments = segments;
            _isLoadingRoute = false;
          });
        }
      } else {
        debugPrint('Route: no segments in response');
        if (mounted) setState(() => _isLoadingRoute = false);
      }
    } catch (e) {
      debugPrint('Route error: $e');
      if (mounted) {
        setState(() => _isLoadingRoute = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('路线规划失败: $e'),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  void _reorderAttraction(int draggedGlobalIdx, int targetGlobalIdx) {
    if (draggedGlobalIdx == targetGlobalIdx) return;
    setState(() {
      final item = _attractions.removeAt(draggedGlobalIdx);
      final day = _dayAssignments.removeAt(draggedGlobalIdx);
      _attractions.insert(targetGlobalIdx, item);
      _dayAssignments.insert(targetGlobalIdx, day);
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
    return GestureDetector(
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
            Container(
              margin: const EdgeInsets.only(top: 8),
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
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
            // Day-level drop zone for cross-day drag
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
                if (candidateData.isEmpty) return const SizedBox.shrink();
                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: dayColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: dayColor.withValues(alpha: 0.5),
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      '释放以添加到${_formatDate(date)}',
                      style: TextStyle(
                        fontSize: 13,
                        color: dayColor,
                        fontFamily: 'SimHei',
                      ),
                    ),
                  ),
                );
              },
            ),
            // Attraction cards
            for (
              int localIdx = 0;
              localIdx < dayAttractions.length;
              localIdx++
            ) ...[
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
    return LongPressDraggable<int>(
      data: globalIndex,
      feedback: Material(
        elevation: 8,
        child: Container(
          width: 300,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 8,
                offset: const Offset(0, 4),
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
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: _buildAttractionCard(
          attraction: attraction,
          globalIndex: globalIndex,
          localNumber: localNumber,
          dayColor: dayColor,
        ),
      ),
      child: DragTarget<int>(
        onWillAcceptWithDetails: (details) => details.data != globalIndex,
        onAcceptWithDetails: (details) {
          _reorderAttraction(details.data, globalIndex);
        },
        builder: (context, candidateData, rejectedData) {
          final isTargeted = candidateData.isNotEmpty;
          return Container(
            decoration: BoxDecoration(
              border: isTargeted
                  ? Border(top: BorderSide(color: dayColor, width: 3))
                  : null,
            ),
            child: _buildAttractionCard(
              attraction: attraction,
              globalIndex: globalIndex,
              localNumber: localNumber,
              dayColor: dayColor,
            ),
          );
        },
      ),
    );
  }

  Widget _buildAttractionCard({
    required Attraction attraction,
    required int globalIndex,
    required int localNumber,
    required Color dayColor,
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
          Icon(Icons.drag_handle, color: Colors.grey.shade400, size: 20),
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
    final distanceKm = (segment['distance'] as num).toDouble() / 1000;
    final durationSec = (segment['duration'] as num).toInt();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      child: Row(
        children: [
          Icon(Icons.directions_car, size: 16, color: dayColor),
          const SizedBox(width: 6),
          Text(
            '${distanceKm.toStringAsFixed(1)}km · ${_formatDuration(durationSec)}',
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
    final result = await Navigator.push<List<Attraction>>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            CityPickerPage(onAttractionsSelected: (city, attractions) {}),
      ),
    );
    if (result != null && result.isNotEmpty && mounted) {
      setState(() {
        for (final a in result) {
          _attractions.add(a);
          _dayAssignments.add(dayIndex);
        }
      });
      _loadRouteData();
    }
  }
}
