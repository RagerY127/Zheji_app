import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../data/city_data.dart';
import '../i18n/translations.dart';
import '../providers/language_manager.dart';
import '../models/attraction.dart';
import '../services/api_service.dart';
import 'attraction_selection_page.dart';

class CityPickerPage extends StatefulWidget {
  final List<Attraction> existingAttractions;
  final Function(String city, List<Attraction> attractions)
  onAttractionsSelected;

  const CityPickerPage({
    super.key,
    this.existingAttractions = const [],
    required this.onAttractionsSelected,
  });

  @override
  State<CityPickerPage> createState() => _CityPickerPageState();
}

class _CityPickerPageState extends State<CityPickerPage> {
  String get _lang => LanguageManager.instance.lang;
  bool _isDomestic = true;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  final ScrollController _scrollController = ScrollController();
  final ImagePicker _imagePicker = ImagePicker();
  final ApiService _apiService = ApiService();
  bool _isRecognizing = false;

  static const double _itemHeight = 48.0;
  static const double _headerHeight = 44.0;
  double _hotCitiesHeight = 0;

  final GlobalKey _hotCitiesKey = GlobalKey();

  final List<String> _letters = [
    'A',
    'B',
    'C',
    'D',
    'E',
    'F',
    'G',
    'H',
    'I',
    'J',
    'K',
    'L',
    'M',
    'N',
    'O',
    'P',
    'Q',
    'R',
    'S',
    'T',
    'U',
    'V',
    'W',
    'X',
    'Y',
    'Z',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measureHotCitiesHeight();
    });
  }

  void _measureHotCitiesHeight() {
    if (!mounted) return;
    final ctx = _hotCitiesKey.currentContext;
    if (ctx != null) {
      final box = ctx.findRenderObject() as RenderBox?;
      if (box != null && _hotCitiesHeight == 0) {
        setState(() {
          _hotCitiesHeight = box.size.height;
        });
      }
    }
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted && _hotCitiesHeight == 0) {
        _measureHotCitiesHeight();
      }
    });
  }

  String t(String key) => AppTranslations.get(key, _lang);

  /// 获取当前显示的城市数据
  Map<String, List<String>> get _currentCities =>
      _isDomestic ? CityData.domesticCities : CityData.internationalCities;

  /// 获取热门城市
  List<String> get _hotCities =>
      _isDomestic ? CityData.hotDomestic : CityData.hotInternational;

  /// 获取城市显示名称（中文模式下显示中文名，外文模式下显示外文名）
  String _getCityDisplayName(String city) {
    if (_lang == 'cn') {
      // 中文模式：外国城市显示中文名
      if (!_isDomestic) {
        return CityData.internationalCityChineseNames[city] ?? city;
      }
      return city;
    } else {
      // 外文模式：国内城市显示外文名
      if (_isDomestic) {
        return CityData.domesticCityForeignNames[city]?[_lang] ?? city;
      }
      return city;
    }
  }

  /// 搜索过滤
  List<MapEntry<String, List<String>>> get _filteredCities {
    if (_searchQuery.isEmpty) {
      return _currentCities.entries.toList();
    }
    final query = _searchQuery.toLowerCase();
    final result = <MapEntry<String, List<String>>>[];

    for (final entry in _currentCities.entries) {
      final filtered = entry.value.where((city) {
        final displayName = _getCityDisplayName(city);
        return city.toLowerCase().contains(query) ||
            displayName.toLowerCase().contains(query);
      }).toList();
      if (filtered.isNotEmpty) {
        result.add(MapEntry(entry.key, filtered));
      }
    }
    return result;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // 顶部标题栏
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 40),
                  Text(
                    t('city_picker_title'),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'SimHei',
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Image.asset(
                      'images/icon/return.png',
                      width: 32,
                      height: 32,
                    ),
                  ),
                ],
              ),
            ),
            // 搜索框
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 16),
                    Icon(Icons.search, color: Colors.grey.shade500, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: t('city_search_hint'),
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                        ),
                        style: const TextStyle(
                          fontSize: 14,
                          fontFamily: 'SimHei',
                        ),
                        onChanged: (value) {
                          setState(() {
                            _searchQuery = value;
                          });
                        },
                      ),
                    ),
                    if (_searchQuery.isNotEmpty)
                      GestureDetector(
                        onTap: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Icon(
                            Icons.close,
                            color: Colors.grey.shade500,
                            size: 18,
                          ),
                        ),
                      ),
                    GestureDetector(
                      onTap: _isRecognizing ? null : _showImageSourceDialog,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: _isRecognizing
                            ? SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.grey.shade500,
                                ),
                              )
                            : Image.asset(
                                'images/icon/相机.png',
                                width: 22,
                                height: 22,
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // 国内/国外切换
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isDomestic = true;
                      _searchQuery = '';
                      _searchController.clear();
                      _hotCitiesHeight = 0;
                    });
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      _measureHotCitiesHeight();
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: _isDomestic ? Colors.blue : Colors.transparent,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Text(
                      t('domestic'),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: _isDomestic
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: _isDomestic ? Colors.black : Colors.grey,
                        fontFamily: 'SimHei',
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 32),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isDomestic = false;
                      _searchQuery = '';
                      _searchController.clear();
                      _hotCitiesHeight = 0;
                    });
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      _measureHotCitiesHeight();
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: !_isDomestic
                              ? Colors.blue
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Text(
                      t('international'),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: !_isDomestic
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: !_isDomestic ? Colors.black : Colors.grey,
                        fontFamily: 'SimHei',
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // 城市列表
            Expanded(
              child: _searchQuery.isEmpty
                  ? _buildCityList()
                  : _buildSearchResults(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCityList() {
    final items = <Widget>[];
    items.add(_buildHotCitiesSection());

    for (final letter in _letters) {
      final cities = _currentCities[letter];
      if (cities == null || cities.isEmpty) continue;

      items.add(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: _headerHeight,
              child: Padding(
                padding: const EdgeInsets.only(top: 12, left: 4),
                child: Text(
                  letter,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'SimHei',
                  ),
                ),
              ),
            ),
            ...cities.map((city) => _buildCityItem(city)),
          ],
        ),
      );
    }

    return Stack(
      children: [
        ListView(
          controller: _scrollController,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: items,
        ),
        Positioned(
          right: 4,
          top: 0,
          bottom: 0,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: _letters.map((letter) {
              final hasCities =
                  _currentCities.containsKey(letter) &&
                  _currentCities[letter]!.isNotEmpty;
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: hasCities ? () => _scrollToLetter(letter) : null,
                child: Container(
                  width: 24,
                  height: 18,
                  alignment: Alignment.center,
                  child: Text(
                    letter,
                    style: TextStyle(
                      fontSize: 11,
                      color: hasCities
                          ? Colors.blue.shade400
                          : Colors.grey.shade300,
                      fontFamily: 'SimHei',
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  void _scrollToLetter(String letter) {
    double offset = _hotCitiesHeight;
    if (offset == 0) offset = 120.0;

    for (final l in _letters) {
      if (l == letter) break;
      final cities = _currentCities[l];
      if (cities != null && cities.isNotEmpty) {
        offset += _headerHeight + cities.length * _itemHeight;
      }
    }

    double maxExtent = _scrollController.position.maxScrollExtent;
    if (maxExtent <= 0) maxExtent = 100000.0;

    offset = offset.clamp(0.0, maxExtent);

    debugPrint('Scrolling to $letter, offset=$offset, maxExtent=$maxExtent');

    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Widget _buildHotCitiesSection() {
    return Container(
      key: _hotCitiesKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                const Icon(
                  Icons.local_fire_department,
                  color: Colors.red,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  t('hot_cities'),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'SimHei',
                  ),
                ),
                const Spacer(),
                Text(
                  t('hot'),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.blue.shade400,
                    fontFamily: 'SimHei',
                  ),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _hotCities.map((city) {
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _selectCity(city),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _getCityDisplayName(city),
                    style: const TextStyle(fontSize: 14, fontFamily: 'SimHei'),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildCityItem(String city) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _selectCity(city),
      child: Container(
        height: _itemHeight,
        alignment: Alignment.centerLeft,
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Color(0xFFEEEEEE), width: 1),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            _getCityDisplayName(city),
            style: const TextStyle(fontSize: 15, fontFamily: 'SimHei'),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResults() {
    final filteredCities = _filteredCities;

    if (filteredCities.isEmpty) {
      return Center(
        child: Text(
          t('no_results'),
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade500,
            fontFamily: 'SimHei',
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: filteredCities.length,
      itemBuilder: (context, index) {
        final entry = filteredCities[index];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 16, bottom: 8),
              child: Text(
                entry.key,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'SimHei',
                ),
              ),
            ),
            ...entry.value.map((city) => _buildCityItem(city)),
          ],
        );
      },
    );
  }

  void _selectCity(String city) {
    final country = _isDomestic ? '中国' : '国外';
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (ctx) => AttractionSelectionPage(
          city: city,
          country: country,
          existingAttractions: widget.existingAttractions,
          onAttractionsConfirmed: (attractions) {
            // Callback is called but we handle the pop in .then()
            debugPrint('CityPicker: onAttractionsConfirmed called with ${attractions.length} attractions');
          },
        ),
      ),
    ).then((result) {
      debugPrint('CityPicker: AttractionSelectionPage returned: $result');
      if (result != null && result is List<Attraction> && result.isNotEmpty) {
        widget.onAttractionsSelected(city, result);
        Navigator.pop(context, result);
      }
    });
  }

  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: Text(
                t('take_photo'),
                style: const TextStyle(fontFamily: 'SimHei'),
              ),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(
                t('choose_from_gallery'),
                style: const TextStyle(fontFamily: 'SimHei'),
              ),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (image == null) return;

      if (!mounted) return;
      setState(() {
        _isRecognizing = true;
      });

      final List<int> imageBytes = await image.readAsBytes();
      final String base64Image = base64Encode(imageBytes);

      final attractions = await _apiService.recognizeAttractionsFromImage(
        base64Image,
      );

      if (!mounted) return;

      if (attractions.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              t('recognition_failed'),
              style: const TextStyle(fontFamily: 'SimHei'),
            ),
            backgroundColor: Colors.orange,
          ),
        );
      } else {
        // 合并已有景点和新识别的景点
        final allAttractions = List<Attraction>.from(
          widget.existingAttractions,
        );
        for (final attraction in attractions) {
          if (!allAttractions.any((a) => a.name == attraction.name)) {
            allAttractions.add(attraction);
          }
        }

        // 使用第一个识别到的景点的城市
        final city = attractions.first.city.isNotEmpty
            ? attractions.first.city
            : '未知';
        widget.onAttractionsSelected(city, allAttractions);
        Navigator.pop(context);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${t('recognition_failed')}: $e',
            style: const TextStyle(fontFamily: 'SimHei'),
          ),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isRecognizing = false;
        });
      }
    }
  }
}
