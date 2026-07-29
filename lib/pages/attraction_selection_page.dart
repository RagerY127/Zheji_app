import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/attraction.dart';
import '../services/api_service.dart';
import '../i18n/translations.dart';
import '../providers/language_manager.dart';
import '../data/city_data.dart';
import '../widgets/amap_widget.dart';

class AttractionSelectionPage extends StatefulWidget {
  final String city;
  final String? country;
  final List<Attraction> existingAttractions;
  final Function(List<Attraction>) onAttractionsConfirmed;

  const AttractionSelectionPage({
    super.key,
    required this.city,
    this.country,
    this.existingAttractions = const [],
    required this.onAttractionsConfirmed,
  });

  @override
  State<AttractionSelectionPage> createState() =>
      _AttractionSelectionPageState();
}

class _AttractionSelectionPageState extends State<AttractionSelectionPage> {
  final ApiService _apiService = ApiService();
  List<Attraction> _attractions = [];
  List<Attraction> _filteredAttractions = [];
  bool _isLoading = true;
  String? _errorMessage;
  List<Attraction> _selectedAttractions = [];
  final TextEditingController _searchController = TextEditingController();
  String _pinImageBase64 = '';

  String get _lang => LanguageManager.instance.lang;
  String t(String key) => AppTranslations.get(key, _lang);

  @override
  void initState() {
    super.initState();
    _selectedAttractions = List.from(widget.existingAttractions);
    _loadPinImage();
    _loadAttractions();
  }

  String get _displayCityName {
    if (_lang == 'cn') {
      return CityData.internationalCityChineseNames[widget.city] ?? widget.city;
    } else {
      return CityData.domesticCityForeignNames[widget.city]?[_lang] ??
          widget.city;
    }
  }

  String get _country {
    if (widget.country != null) return widget.country!;
    final isDomestic = !CityData.internationalCities.values.any(
      (cities) => cities.contains(widget.city),
    );
    return isDomestic ? '中国' : '国外';
  }

  String get _searchCity {
    String city = widget.city;
    if (city.endsWith('市') && city.length > 1) {
      city = city.substring(0, city.length - 1);
    }
    return city;
  }

  double get _initialLatitude {
    if (_attractions.isNotEmpty) return _attractions.first.latitude;
    return 39.9042;
  }

  double get _initialLongitude {
    if (_attractions.isNotEmpty) return _attractions.first.longitude;
    return 116.4074;
  }

  Future<void> _loadPinImage() async {
    try {
      final byteData = await rootBundle.load('images/icon/pin_point.png');
      final bytes = byteData.buffer.asUint8List();
      if (mounted) {
        setState(() {
          _pinImageBase64 = base64Encode(bytes);
        });
      }
    } catch (e) {
      debugPrint('加载Pin图片失败: $e');
    }
  }

  void _filterAttractions(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredAttractions = _attractions;
      } else {
        _filteredAttractions = _attractions
            .where(
              (a) =>
                  a.name.toLowerCase().contains(query.toLowerCase()) ||
                  a.category.toLowerCase().contains(query.toLowerCase()) ||
                  a.address.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();
      }
    });
  }

  Future<void> _loadAttractions() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      debugPrint('请求景点: city=${_searchCity}, country=${_country}');
      final attractions = await _apiService.getAttractionsByCity(
        _searchCity,
        country: _country,
      );
      setState(() {
        _attractions = attractions;
        _filteredAttractions = attractions;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('加载景点失败: $e');
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  void _selectAttraction(Attraction attraction) {
    setState(() {
      final index = _selectedAttractions.indexWhere(
        (a) => a.id == attraction.id,
      );
      if (index >= 0) {
        _selectedAttractions.removeAt(index);
      } else {
        _selectedAttractions.add(attraction);
      }
    });
  }

  void _confirmSelection() {
    if (_selectedAttractions.isNotEmpty) {
      // Only return newly selected attractions (exclude existing ones)
      final existingIds = widget.existingAttractions.map((a) => a.id).toSet();
      final newAttractions = _selectedAttractions
          .where((a) => !existingIds.contains(a.id))
          .toList();
      debugPrint(
        'AttractionSelection: confirming ${newAttractions.length} new attractions',
      );
      if (newAttractions.isNotEmpty) {
        widget.onAttractionsConfirmed(newAttractions);
        Navigator.pop(context, newAttractions);
      }
    }
  }

  void _changeCity() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildSearchBar(),
            Expanded(child: _buildContent()),
            if (_selectedAttractions.isNotEmpty) _buildConfirmBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          Text(
            _displayCityName,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              fontFamily: 'SimHei',
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: _changeCity,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(
                Icons.location_on,
                size: 18,
                color: Colors.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: TextField(
          controller: _searchController,
          onChanged: _filterAttractions,
          decoration: InputDecoration(
            hintText: t('search_attraction_hint'),
            hintStyle: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 13,
              fontFamily: 'SimHei',
            ),
            prefixIcon: const Icon(Icons.search, size: 18, color: Colors.grey),
            suffixIcon: _searchController.text.isNotEmpty
                ? GestureDetector(
                    onTap: () {
                      _searchController.clear();
                      _filterAttractions('');
                    },
                    child: const Icon(
                      Icons.clear,
                      size: 18,
                      color: Colors.grey,
                    ),
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 10),
          ),
          style: const TextStyle(fontSize: 13, fontFamily: 'SimHei'),
        ),
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            t('load_error'),
            style: const TextStyle(fontSize: 16, fontFamily: 'SimHei'),
          ),
          const SizedBox(height: 8),
          Text(
            _errorMessage ?? '',
            style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
          ),
          const SizedBox(height: 24),
          ElevatedButton(onPressed: _loadAttractions, child: Text(t('retry'))),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        Expanded(
          flex: 3,
          child: createAMapWidget(
            attractions: _filteredAttractions,
            selectedAttraction: _selectedAttractions.isNotEmpty
                ? _selectedAttractions.last
                : null,
            onAttractionSelected: _selectAttraction,
            initialLatitude: _initialLatitude,
            initialLongitude: _initialLongitude,
            pinImageBase64: _pinImageBase64,
          ),
        ),
        Expanded(flex: 4, child: _buildAttractionList()),
      ],
    );
  }

  Widget _buildAttractionList() {
    if (_isLoading) {
      return Container(
        color: Colors.white,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_errorMessage != null) {
      return _buildErrorWidget();
    }

    if (_filteredAttractions.isEmpty) {
      return Container(
        color: Colors.white,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.place_outlined, size: 48, color: Colors.grey.shade300),
              const SizedBox(height: 12),
              Text(
                _searchController.text.isNotEmpty
                    ? t('no_results')
                    : t('no_attractions'),
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey.shade500,
                  fontFamily: 'SimHei',
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                const Icon(Icons.list, size: 20, color: Colors.blue),
                const SizedBox(width: 8),
                Text(
                  '${t('attractions_in_city')} (${_filteredAttractions.length})',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'SimHei',
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filteredAttractions.length,
              itemBuilder: (context, index) {
                return _buildAttractionCard(_filteredAttractions[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttractionCard(Attraction attraction) {
    final isSelected = _selectedAttractions.any((a) => a.id == attraction.id);

    return GestureDetector(
      onTap: () => _selectAttraction(attraction),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue.shade50 : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: attraction.imageUrl.isNotEmpty
                  ? Image.network(
                      attraction.imageUrl,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _buildPlaceholderImage(),
                    )
                  : _buildPlaceholderImage(),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          attraction.name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'SimHei',
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (attraction.isPopular)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange.shade100,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            '🔥',
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    attraction.category,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                      fontFamily: 'SimHei',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.star, size: 14, color: Colors.orange.shade400),
                      const SizedBox(width: 2),
                      Text(
                        attraction.rating.toStringAsFixed(1),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.orange.shade600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${attraction.visitCount} ${t('visits')}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    attraction.address,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade400,
                      fontFamily: 'SimHei',
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholderImage() {
    return Container(
      width: 80,
      height: 80,
      color: Colors.grey.shade300,
      child: const Icon(Icons.place, size: 32, color: Colors.white),
    );
  }

  Widget _buildConfirmBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: GestureDetector(
          onTap: _confirmSelection,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFB8E6C8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                '${t('confirm_selection')} (${_selectedAttractions.length})',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'SimHei',
                  color: Color(0xFF333333),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
