import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import '../widgets/explore_card.dart';
import '../i18n/translations.dart';
import '../models/post.dart';
import '../providers/language_manager.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  String get _lang => LanguageManager.instance.lang;
  String _location = '定位中...';
  final TextEditingController _searchController = TextEditingController();
  List<Post> _searchResults = [];
  bool _isSearching = false;

  // 帖子数据 - 6张不同的卡片
  List<Post> get _posts => [
    Post(
      id: '1',
      title: AppTranslations.get('post1_title', _lang),
      location: AppTranslations.get('post1_location', _lang),
      description: AppTranslations.get('post1_desc', _lang),
      content: AppTranslations.get('post1_content', _lang),
      subtitle: AppTranslations.get('post1_subtitle', _lang),
      likes: AppTranslations.get('post1_likes', _lang),
    ),
    Post(
      id: '2',
      title: AppTranslations.get('post2_title', _lang),
      location: AppTranslations.get('post2_location', _lang),
      description: AppTranslations.get('post2_desc', _lang),
      content: AppTranslations.get('post2_content', _lang),
      subtitle: AppTranslations.get('post2_subtitle', _lang),
      likes: AppTranslations.get('post2_likes', _lang),
    ),
    Post(
      id: '3',
      title: AppTranslations.get('post3_title', _lang),
      location: AppTranslations.get('post3_location', _lang),
      description: AppTranslations.get('post3_desc', _lang),
      content: AppTranslations.get('post3_content', _lang),
      subtitle: AppTranslations.get('post3_subtitle', _lang),
      likes: AppTranslations.get('post3_likes', _lang),
    ),
    Post(
      id: '4',
      title: AppTranslations.get('post4_title', _lang),
      location: AppTranslations.get('post4_location', _lang),
      description: AppTranslations.get('post4_desc', _lang),
      content: AppTranslations.get('post4_content', _lang),
      subtitle: AppTranslations.get('post4_subtitle', _lang),
      likes: AppTranslations.get('post4_likes', _lang),
    ),
    Post(
      id: '5',
      title: AppTranslations.get('post5_title', _lang),
      location: AppTranslations.get('post5_location', _lang),
      description: AppTranslations.get('post5_desc', _lang),
      content: AppTranslations.get('post5_content', _lang),
      subtitle: AppTranslations.get('post5_subtitle', _lang),
      likes: AppTranslations.get('post5_likes', _lang),
    ),
    Post(
      id: '6',
      title: AppTranslations.get('post6_title', _lang),
      location: AppTranslations.get('post6_location', _lang),
      description: AppTranslations.get('post6_desc', _lang),
      content: AppTranslations.get('post6_content', _lang),
      subtitle: AppTranslations.get('post6_subtitle', _lang),
      likes: AppTranslations.get('post6_likes', _lang),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String t(String key) => AppTranslations.get(key, _lang);

  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() {
          _location = t('location');
        });
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() {
            _location = t('location');
          });
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() {
          _location = t('location');
        });
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        String cityName =
            place.locality ??
            place.subLocality ??
            place.administrativeArea ??
            '';
        setState(() {
          _location = cityName.isNotEmpty ? cityName : t('location');
        });
      } else {
        setState(() {
          _location = t('location');
        });
      }
    } catch (e) {
      setState(() {
        _location = t('location');
      });
    }
  }

  void _doSearch(String query) {
    if (query.trim().isEmpty) {
      setState(() {
        _isSearching = false;
        _searchResults = [];
      });
      return;
    }

    final keyword = query.trim().toLowerCase();

    // 按优先级匹配：标题 > 地点 > 描述 > 内容
    final titleMatches = <Post>[];
    final locationMatches = <Post>[];
    final descMatches = <Post>[];
    final contentMatches = <Post>[];

    for (final post in _posts) {
      final titleLower = post.title.toLowerCase();
      final locationLower = post.location.toLowerCase();
      final descLower = post.description.toLowerCase();
      final contentLower = post.content.toLowerCase();

      if (titleLower.contains(keyword)) {
        titleMatches.add(post);
      } else if (locationLower.contains(keyword)) {
        locationMatches.add(post);
      } else if (descLower.contains(keyword)) {
        descMatches.add(post);
      } else if (contentLower.contains(keyword)) {
        contentMatches.add(post);
      }
    }

    setState(() {
      _isSearching = true;
      _searchResults = [
        ...titleMatches,
        ...locationMatches,
        ...descMatches,
        ...contentMatches,
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 顶部栏
            _buildTopBar(),
            // 可滚动内容区
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 搜索栏
                    _buildSearchBar(),
                    const SizedBox(height: 12),
                    // 搜索结果或正常内容
                    if (_isSearching)
                      _buildSearchResults()
                    else ...[
                      // 位置
                      _buildLocation(),
                      const SizedBox(height: 16),
                      // 附近的导览
                      _buildSectionTitle(t('nearby_tours')),
                      const SizedBox(height: 12),
                      _buildNearbyTours(),
                      const SizedBox(height: 24),
                      // 你可能感兴趣的旅程
                      _buildSectionTitle(t('interested_trips')),
                      const SizedBox(height: 12),
                      _buildInterestedTrips(),
                      const SizedBox(height: 24),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const Image(
            image: AssetImage('images/icon/earth.png'),
            width: 20,
            height: 20,
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: () => _showLanguagePicker(context),
            child: Text(
              _lang.toUpperCase(),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
          ),
          const Spacer(),
          const Text(
            '辙旅行迹',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
              fontFamily: 'Microsoft YaHei',
            ),
          ),
          const Spacer(),
          const SizedBox(width: 26),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFF7EC8E3),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 14),
              child: Image(
                image: AssetImage('images/icon/放大镜.png'),
                width: 28,
                height: 28,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _searchController,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.white,
                  fontFamily: 'Microsoft YaHei',
                ),
                decoration: InputDecoration(
                  hintText: t('search_hint'),
                  hintStyle: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontFamily: 'Microsoft YaHei',
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.only(right: 8),
                ),
                onSubmitted: _doSearch,
              ),
            ),
            // 搜索按钮
            GestureDetector(
              onTap: () => _doSearch(_searchController.text),
              child: Container(
                margin: const EdgeInsets.only(right: 6),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  AppTranslations.get('search', _lang),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: 'Microsoft YaHei',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResults() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '${AppTranslations.get('search_results', _lang)} (${_searchResults.length})',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                  fontFamily: 'Microsoft YaHei',
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  _searchController.clear();
                  setState(() {
                    _isSearching = false;
                    _searchResults = [];
                  });
                },
                child: Text(
                  AppTranslations.get('clear', _lang),
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF7EC8E3),
                    fontFamily: 'Microsoft YaHei',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_searchResults.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Center(
                child: Text(
                  AppTranslations.get('no_related_content', _lang),
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF999999),
                    fontFamily: 'Microsoft YaHei',
                  ),
                ),
              ),
            )
          else
            LayoutBuilder(
              builder: (context, constraints) {
                final cardWidth = (constraints.maxWidth - 12) / 2;
                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: _searchResults
                      .map(
                        (post) => _buildTripCard(
                          title: post.title,
                          description: post.description,
                          subtitle: post.subtitle,
                          width: cardWidth,
                          height: 220,
                        ),
                      )
                      .toList(),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildLocation() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          const Image(
            image: AssetImage('images/icon/pin_point.png'),
            width: 18,
            height: 18,
          ),
          const SizedBox(width: 4),
          Text(
            _location,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF333333),
              fontFamily: 'Microsoft YaHei',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFF333333),
          fontFamily: 'Microsoft YaHei',
        ),
      ),
    );
  }

  Widget _buildNearbyTours() {
    return SizedBox(
      height: 220,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _buildNearbyCard(
            _posts[0].title,
            _posts[0].description,
            _posts[0].subtitle,
            280,
            likes: _posts[0].likes,
          ),
          const SizedBox(width: 12),
          _buildNearbyCard(
            _posts[1].title,
            _posts[1].description,
            _posts[1].subtitle,
            280,
            likes: _posts[1].likes,
          ),
          const SizedBox(width: 12),
          _buildNearbyCard(
            _posts[2].title,
            _posts[2].description,
            _posts[2].subtitle,
            280,
            likes: _posts[2].likes,
          ),
          const SizedBox(width: 12),
          _buildNearbyCard(
            _posts[3].title,
            _posts[3].description,
            _posts[3].subtitle,
            280,
            likes: _posts[3].likes,
          ),
          const SizedBox(width: 12),
          _buildNearbyCard(
            _posts[4].title,
            _posts[4].description,
            _posts[4].subtitle,
            280,
            likes: _posts[4].likes,
          ),
          const SizedBox(width: 12),
          _buildNearbyCard(
            _posts[5].title,
            _posts[5].description,
            _posts[5].subtitle,
            280,
            likes: _posts[5].likes,
          ),
        ],
      ),
    );
  }

  Widget _buildNearbyCard(
    String title,
    String desc,
    String subtitle,
    double width, {
    String likes = '',
  }) {
    return SizedBox(
      width: width,
      child: ExploreCard(
        title: title,
        description: desc,
        subtitle: subtitle,
        officialLabel: t('official_desc'),
        likes: likes,
        height: 220,
      ),
    );
  }

  Widget _buildInterestedTrips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cardWidth = (constraints.maxWidth - 12) / 2;
          return Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildTripCard(
                title: _posts[0].title,
                description: _posts[0].description,
                subtitle: _posts[0].subtitle,
                width: cardWidth,
                height: 220,
                likes: _posts[0].likes,
              ),
              _buildTripCard(
                title: _posts[1].title,
                description: _posts[1].description,
                subtitle: _posts[1].subtitle,
                width: cardWidth,
                height: 220,
                likes: _posts[1].likes,
              ),
              _buildTripCard(
                title: _posts[2].title,
                description: _posts[2].description,
                subtitle: _posts[2].subtitle,
                width: cardWidth,
                height: 220,
                likes: _posts[2].likes,
              ),
              _buildTripCard(
                title: _posts[3].title,
                description: _posts[3].description,
                subtitle: _posts[3].subtitle,
                width: cardWidth,
                height: 220,
                likes: _posts[3].likes,
              ),
              _buildTripCard(
                title: _posts[4].title,
                description: _posts[4].description,
                subtitle: _posts[4].subtitle,
                width: cardWidth,
                height: 220,
                likes: _posts[4].likes,
              ),
              _buildTripCard(
                title: _posts[5].title,
                description: _posts[5].description,
                subtitle: _posts[5].subtitle,
                width: cardWidth,
                height: 220,
                likes: _posts[5].likes,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTripCard({
    required String title,
    required String description,
    required String subtitle,
    required double width,
    required double height,
    String likes = '',
  }) {
    return GestureDetector(
      onTap: () {},
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            image: const DecorationImage(
              image: AssetImage('images/icon/默认填充风景.jpg'),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: _buildCardOverlay(
            title: title,
            description: description,
            subtitle: subtitle,
            officialLabel: t('official_desc'),
            likes: likes,
          ),
        ),
      ),
    );
  }

  Widget _buildCardOverlay({
    required String title,
    required String description,
    required String subtitle,
    required String officialLabel,
    required String likes,
  }) {
    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.3),
                  Colors.transparent,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: 'Microsoft YaHei',
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.white.withValues(alpha: 0.85),
                    fontFamily: 'Microsoft YaHei',
                    height: 1.3,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.5),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        officialLabel,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withValues(alpha: 0.7),
                          fontFamily: 'Microsoft YaHei',
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontFamily: 'Microsoft YaHei',
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.favorite_border,
                      color: Colors.white,
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      likes,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: 'Microsoft YaHei',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showLanguagePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        final languages = [
          {'code': 'cn', 'label': '中文'},
          {'code': 'en', 'label': 'English'},
          {'code': 'fr', 'label': 'Français'},
        ];
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 16),
              const Text(
                '选择语言 / Language',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
              const SizedBox(height: 12),
              ...languages.map(
                (lang) => ListTile(
                  leading: _lang == lang['code']
                      ? const Icon(Icons.check_circle, color: Color(0xFF4CAF50))
                      : const Icon(Icons.circle_outlined),
                  title: Text(
                    lang['label']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontFamily: 'Microsoft YaHei',
                    ),
                  ),
                  onTap: () {
                    LanguageManager.instance.setLang(lang['code']!);
                    setState(() {
                      // 语言切换时重新搜索
                      if (_isSearching) {
                        _doSearch(_searchController.text);
                      }
                    });
                    Navigator.pop(ctx);
                  },
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}
