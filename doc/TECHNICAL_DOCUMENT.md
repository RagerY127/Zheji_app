# 辙旅行迹（Zhe Travel）前端技术文档

---

## 目录

1. [项目概述](#1-项目概述)
2. [技术栈与开发环境](#2-技术栈与开发环境)
3. [项目架构](#3-项目架构)
4. [目录结构](#4-目录结构)
5. [核心模块详解](#5-核心模块详解)
   - 5.1 [应用入口与路由](#51-应用入口与路由)
   - 5.2 [主页面框架（MainShell）](#52-主页面框架mainshell)
   - 5.3 [底部导航栏（BottomNavBar）](#53-底部导航栏bottomnavbar)
   - 5.4 [旅行页面（TravelPage）](#54-旅行页面travelpage)
   - 5.5 [探索页面（ExplorePage）](#55-探索页面explorepage)
   - 5.6 [内容导入页面（ImportPage）](#56-内容导入页面importpage)
   - 5.7 [新建行程页面（CreateTripPage）](#57-新建行程页面createtrippage)
6. [组件详解](#6-组件详解)
   - 6.1 [日期选择器组件（DatePickerSheet）](#61-日期选择器组件datepickersheet)
   - 6.2 [旅行票据组件（TravelTicket）](#62-旅行票据组件travelticket)
   - 6.3 [已完成票据组件（CompletedTicket）](#63-已完成票据组件completedticket)
   - 6.4 [探索卡片组件（ExploreCard）](#64-探索卡片组件explorecard)
7. [数据模型](#7-数据模型)
8. [多语言国际化（i18n）](#8-多语言国际化i18n)
9. [图片资源](#9-图片资源)
10. [依赖管理](#10-依赖管理)
11. [关键技术实现](#11-关键技术实现)
12. [待开发功能](#12-待开发功能)

---

## 1. 项目概述

**辙旅行迹（Zhe Travel）** 是一款旅行记录与探索类移动应用，基于 Flutter 框架开发，支持多平台运行（Android、iOS、Web、Windows、macOS、Linux）。

### 核心功能

- **旅行记录**：以票据/机票的形式记录正在进行的旅行和已完成的旅行
- **探索发现**：浏览附近导览和推荐旅程，支持搜索功能
- **内容导入**：通过游记 UID 或其他平台链接快速创建行程
- **新建行程**：自定义创建旅行计划
- **多语言支持**：支持中文、英文、法文三种语言切换
- **地理位置**：基于 GPS 自动定位并显示当前城市

---

## 2. 技术栈与开发环境

| 项目 | 详情 |
|------|------|
| **框架** | Flutter |
| **语言** | Dart（SDK ^3.11.1） |
| **版本** | 1.0.0+1 |
| **IDE** | Trae IDE / VS Code |
| **运行平台** | Chrome (Web)、Windows (Desktop) |
| **包管理** | pubspec.yaml |

### 开发工具链

- Flutter SDK
- Dart SDK ^3.11.1
- Chrome 浏览器（Web 调试）
- Windows Desktop（桌面端调试）

---

## 3. 项目架构

### 架构模式

采用 **MVVM（Model-View-ViewModel）** 的简化变体，结合 Flutter 的声明式 UI 特性：

```
┌─────────────────────────────────────────────┐
│                  View Layer                  │
│  (Pages + Widgets - UI 展示与交互)            │
├─────────────────────────────────────────────┤
│               Model Layer                    │
│  (Data Models - 数据结构定义)                 │
├─────────────────────────────────────────────┤
│              Service Layer                   │
│  (i18n Translations - 业务逻辑/翻译服务)      │
└─────────────────────────────────────────────┘
```

### 设计特点

1. **组件化设计**：UI 拆分为独立的 Widget 组件，可复用
2. **独立定位系统**：票据组件内所有文字位置基于背景图百分比独立定位
3. **状态管理**：使用 StatefulWidget 管理页面内部状态
4. **路由管理**：集中式路由配置（AppRouter）

---

## 4. 目录结构

```
zheji_app/
├── lib/                          # 核心源代码
│   ├── main.dart                 # 应用入口
│   ├── app.dart                  # MaterialApp 配置
│   ├── i18n/
│   │   └── translations.dart     # 多语言翻译文件
│   ├── models/
│   │   └── post.dart             # 帖子数据模型
│   ├── pages/
│   │   ├── main_shell.dart       # 主页面框架（含底部导航）
│   │   ├── travel_page.dart      # 旅行页面
│   │   ├── explore_page.dart     # 探索页面
│   │   ├── import_page.dart      # 内容导入页面
│   │   └── create_trip_page.dart # 新建行程页面
│   ├── routes/
│   │   ── app_router.dart       # 路由配置
│   └── widgets/
│       ├── bottom_nav_bar.dart   # 底部导航栏组件
│       ├── travel_ticket.dart    # 旅行票据组件（进行中+已完成）
│       ── explore_card.dart     # 探索卡片组件
├── images/
│   ── icon/                     # 图片资源
│       ├── earth.png             # 地球图标（语言切换）
│       ├── pin_point.png         # 定位图标
│       ├── return.png            # 返回图标
│       ├── 放大镜.png             # 搜索放大镜
│       ├── 旅行.png               # 底部导航-旅行
│       ├── 探索.png               # 底部导航-探索
│       ├── 市集.png               # 底部导航-市集
│       ├── 我的.png               # 底部导航-我的
│       ├── 机票样式.png            # 进行中票据背景图
│       ├── 票据.png               # 已完成票据背景图
│       ├── 默认填充风景.jpg         # 卡片默认背景图
│       ├── 探索背景.png            # 探索页背景
│       ├── 头版.jpg               # 头版背景图
│       └── 头像1~6.png            # 用户头像
── backend/                      # Java 后端（独立模块）
├── doc/                          # 文档目录
├── web/                          # Web 平台配置
├── android/                      # Android 平台配置
├── ios/                          # iOS 平台配置
├── windows/                      # Windows 平台配置
├── macos/                        # macOS 平台配置
── linux/                        # Linux 平台配置
── test/                         # 测试文件
── pubspec.yaml                  # 项目配置与依赖
└── analysis_options.yaml         # 代码分析配置
```

---

## 5. 核心模块详解

### 5.1 应用入口与路由

#### 入口文件：`lib/main.dart`

```dart
void main() {
  runApp(const ZhejiApp());
}
```

应用入口极其简洁，仅调用 `runApp()` 启动 `ZhejiApp` Widget。

#### 应用配置：`lib/app.dart`

```dart
class ZhejiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '辙迹',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'NotoSansSC',
      ),
      onGenerateRoute: AppRouter.generateRoute,
      initialRoute: AppRouter.main,
    );
  }
}
```

**关键配置：**
- 隐藏 Debug 模式横幅
- 全局字体设为 `NotoSansSC`
- 使用 `onGenerateRoute` 进行路由管理
- 初始路由为 `/`（MainShell）

#### 路由配置：`lib/routes/app_router.dart`

```dart
class AppRouter {
  static const String main = '/';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case main:
        return MaterialPageRoute(builder: (_) => const MainShell());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
```

当前仅配置了主路由 `/`，后续可通过 `Navigator.push()` 跳转子页面（ImportPage、CreateTripPage）。

---

### 5.2 主页面框架（MainShell）

**文件**：`lib/pages/main_shell.dart`

MainShell 是整个应用的容器页面，负责：
1. 管理底部导航栏的页面切换
2. 提供"导入/创建"弹出菜单
3. 实现页面切换动画

#### 状态管理

```dart
class _MainShellState extends State<MainShell> with TickerProviderStateMixin {
  int _selectedIndex = 0;        // 当前选中的页面索引
  int _prevIndex = 0;            // 上一个页面索引（用于动画方向）
  bool _showActions = false;     // 是否显示导入/创建弹出菜单
  bool _hasSwitched = false;     // 是否已发生过页面切换（首次加载无动画）

  // 弹出菜单动画控制器
  AnimationController? _animController;
  Animation<double>? _scaleAnim;    // 缩放动画（0→1.3→1.0 弹性效果）
  Animation<double>? _fadeAnim;     // 淡入动画

  // 页面切换动画控制器
  AnimationController? _pageController;
  Animation<double>? _pageFade;     // 页面淡入淡出
}
```

#### 页面列表

```dart
final List<Widget> _pages = const [
  TravelPage(),      // 索引 0：旅行页面
  ExplorePage(),     // 索引 1：探索页面
  SizedBox.shrink(), // 索引 2：市集（待开发）
  SizedBox.shrink(), // 索引 3：市集（待开发）
  SizedBox.shrink(), // 索引 4：我的（待开发）
];
```

使用 `IndexedStack` 保持各页面状态，切换时不会重新构建。

#### 弹出菜单动画

```dart
// 缩放动画：从 0 到 1.3 再回弹到 1.0（弹性效果）
_scaleAnim = TweenSequence<double>([
  TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.3), weight: 60),
  TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0), weight: 40),
]).animate(CurvedAnimation(parent: _animController!, curve: Curves.easeOut));
```

点击底部导航栏中间的"+"按钮时，触发弹出菜单，显示"导入"和"创建"两个白色圆角按钮，背景变为半透明黑色遮罩（alpha: 0.4）。

#### 页面切换动画

```dart
// 判断切换方向
final direction = _selectedIndex > _prevIndex ? 1.0 : -1.0;

// 旧页面：向左/右滑出 + 淡出
SlideTransition(
  position: Tween<Offset>(
    begin: Offset.zero,
    end: Offset(-direction * 0.3, 0),
  ).animate(_pageController!),
  child: FadeTransition(
    opacity: Tween<double>(begin: 1.0, end: 0.0).animate(_pageController!),
    child: _pages[_prevIndex],
  ),
)

// 新页面：从右/左滑入 + 淡入
SlideTransition(
  position: Tween<Offset>(
    begin: Offset(direction, 0),
    end: Offset.zero,
  ).animate(_pageController!),
  child: FadeTransition(opacity: _pageFade!, child: _pages[_selectedIndex]),
)
```

**动画效果**：
- 向右切换（旅行→探索）：新页面从右侧滑入，旧页面向左滑出 30%
- 向左切换（探索→旅行）：新页面从左侧滑入，旧页面向右滑出 30%
- 动画时长：250ms
- 首次加载无动画

#### 导航逻辑

```dart
void _switchPage(int index) {
  if (index == _selectedIndex) return;
  _prevIndex = _selectedIndex;
  _hasSwitched = true;
  setState(() => _selectedIndex = index);
  _pageController?.reset();
  _pageController?.forward();
}
```

---

### 5.3 底部导航栏（BottomNavBar）

**文件**：`lib/widgets/bottom_nav_bar.dart`

```dart
class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final VoidCallback onAddTap;
}
```

#### UI 结构

```
┌──────────────────────────────────────────┐
│  旅行    探索    [+]    市集    我的       │
│  [图标]  [图标]  [圆圈]  [图标]  [图标]   │
│  文字    文字          文字    文字       │
└──────────────────────────────────────────┘
```

**设计细节：**
- 白色背景，顶部圆角（24px）
- 5 个导航项均匀分布
- 中间"+"按钮为圆形（48x48），蓝灰色背景（#B0BEC5）
- 选中项文字加粗、深灰色（#333333）
- 未选中项文字常规、浅灰色（#999999）
- 图标尺寸：28x28

---

### 5.4 旅行页面（TravelPage）

**文件**：`lib/pages/travel_page.dart`

旅行页面展示用户的旅行票据，包含两个模块：

#### 页面结构

```
┌─────────────────────────────┐
│  🌍 CN    辙旅行迹            │  ← 顶部栏（语言切换 + 标题）
├─────────────────────────────┤
│                             │
│  ┌───────────────────────┐  │
│  │   机票样式背景图        │  │  ← 进行中的旅行（TravelTicket）
│  │   CODE / FROM / TO    │  │
│  │   PASSENGER / DATE    │  │
│  │   Duration / Distance │  │
│  └───────────────────────┘  │
│                             │
│  ┌───────────────────────┐  │
│  │   票据背景图           │  │  ← 已完成的旅行（CompletedTicket）
│  │   CODE / FROM / TO    │  │
│  │   PASSENGER / DATE    │  │
│  │   Duration / Distance │  │
│  └───────────────────────┘  │
│                             │
─────────────────────────────┘
```

#### 功能特性

1. **语言切换**：点击左上角地球图标 + "CN"文字，弹出底部语言选择面板
2. **票据居中**：每个票据模块在页面中水平居中，固定宽度
3. **票据可点击**：点击票据可跳转详情页（预留）
4. **背景图适配**：票据尺寸基于背景图比例自动计算

---

### 5.5 探索页面（ExplorePage）

**文件**：`lib/pages/explore_page.dart`

探索页面是内容发现和搜索的核心页面。

#### 页面结构

```
┌─────────────────────────────┐
│  🌍 CN    辙旅行迹            │  ← 顶部栏
─────────────────────────────┤
│  🔍 [按目的地搜索......] [搜索]│  ← 搜索栏（可直接输入）
├─────────────────────────────┤
│  📍 北京（自动定位）           │  ← 地理位置标签
├─────────────────────────────┤
│  附近的导览                    │  ← 横向滑动卡片列表
│  ┌────┐ ┌────┐ ┌────┐ ┌───┐ │
│  │卡片│ │卡片│ │卡片│ │...│ │  ← 6张卡片，每张宽280px
│  └────┘ └──── └────┘ └───┘ │
├─────────────────────────────┤
│  你可能感兴趣的旅程             │  ← 网格布局（一行两列）
│  ┌────┐ ┌────               │
│  │卡片│ │卡片│               │  ← 统一高度220px
│  └────┘ └────┘               │
│  ┌────┐ ┌────┐               │
│  │卡片│ │卡片│               │
│  └────┘ └────┘               │
└─────────────────────────────┘
```

#### 核心功能

##### 1. 地理位置定位

```dart
Future<void> _getCurrentLocation() async {
  // 1. 检查定位服务是否开启
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

  // 2. 检查并请求权限
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
  }

  // 3. 获取经纬度
  Position position = await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high,
  );

  // 4. 逆地理编码：经纬度 → 城市名
  List<Placemark> placemarks = await placemarkFromCoordinates(
    position.latitude, position.longitude,
  );
  String cityName = place.locality ?? place.subLocality ?? '';
}
```

**依赖包**：
- `geolocator: ^13.0.2` - GPS 定位
- `geocoding: ^3.0.0` - 逆地理编码

##### 2. 搜索功能

**搜索逻辑**：按优先级匹配

```
优先级：标题 > 地点 > 描述 > 内容
```

```dart
void _doSearch(String query) {
  final keyword = query.trim().toLowerCase();

  // 按优先级分桶收集
  final titleMatches = <Post>[];
  final locationMatches = <Post>[];
  final descMatches = <Post>[];
  final contentMatches = <Post>[];

  for (final post in _posts) {
    if (titleLower.contains(keyword)) {
      titleMatches.add(post);        // 最高优先级
    } else if (locationLower.contains(keyword)) {
      locationMatches.add(post);     // 第二优先级
    } else if (descLower.contains(keyword)) {
      descMatches.add(post);         // 第三优先级
    } else if (contentLower.contains(keyword)) {
      contentMatches.add(post);      // 最低优先级
    }
  }

  // 按优先级合并结果
  _searchResults = [
    ...titleMatches,
    ...locationMatches,
    ...descMatches,
    ...contentMatches,
  ];
}
```

**搜索 UI**：
- 搜索栏内直接输入，右侧"搜索"按钮触发
- 支持回车键提交
- 搜索结果以网格形式展示，显示匹配数量
- 可点击"清除"返回正常视图
- 切换语言时自动重新搜索

##### 3. 附近导览（横向滑动）

```dart
Widget _buildNearbyTours() {
  return SizedBox(
    height: 220,
    child: ListView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        // 6 张卡片，每张宽 280px
        _buildNearbyCard(..., 280, ...),
        const SizedBox(width: 12),
        _buildNearbyCard(..., 280, ...),
        // ...共 6 张
      ],
    ),
  );
}
```

卡片宽度固定 280px，超出屏幕范围，支持左右拖动浏览。

##### 4. 可能感兴趣的旅程（网格布局）

```dart
Widget _buildInterestedTrips() {
  return LayoutBuilder(
    builder: (context, constraints) {
      final cardWidth = (constraints.maxWidth - 12) / 2;  // 一行两列
      return Wrap(
        spacing: 12,      // 水平间距
        runSpacing: 12,   // 垂直间距
        children: _posts.map((post) =>
          _buildTripCard(width: cardWidth, height: 220, ...)
        ).toList(),
      );
    },
  );
}
```

使用 `Wrap` 布局实现一行两列的等宽卡片排列。

##### 5. 点赞功能

每张卡片底部显示空心爱心图标 + 获赞数量：
- 点击空心爱心 → 变为实心粉红色，数量 +1
- 再次点击 → 恢复空心，数量 -1

---

### 5.6 内容导入页面（ImportPage）

**文件**：`lib/pages/import_page.dart`

#### 页面结构

```
┌─────────────────────────────┐
│         内容导入      [↩]    │  ← 标题居中 + 返回按钮
├─────────────────────────────┤
│                             │
│  输入游记UID或其他平台链接     │  ← 说明文字
│  来快速创建旅游行程            │
│                             │
│  ┌─────────────────────┐    │
│  │                     │    │
│  │  ex: 9012494235     │    │  ← 大输入框（蓝色边框）
│  │                     │    │
│  │                     │    │
│  └─────────────────────┘    │
│                             │
│  ┌─────────────────────┐    │
│  │       确认           │    │  ← 绿色确认按钮
│  └─────────────────────┘    │
└─────────────────────────────┘
```

#### 功能特性

- 顶部标题"内容导入"居中，右上角返回按钮（使用 `return.png` 图标）
- 大文本输入框，蓝色边框（2px），圆角 12px
- 输入框支持多行文本输入
- 底部绿色确认按钮（#B8E6C8）
- 所有文案支持多语言

---

### 5.7 新建行程页面（CreateTripPage）

**文件**：`lib/pages/create_trip_page.dart`

#### 页面结构

```
┌─────────────────────────────┐
│        新建行程       [↩]    │  ← 标题居中 + 返回按钮
├─────────────────────────────
│                             │
│  为路程起个名字吧！            │  ← 标签
│  ┌─────────────────────┐    │
│  │ 点击此处添加文字       │    │  ← 文本输入框
│  └─────────────────────┘    │
│                             │
│  要去多久呢？                 │  ← 标签
│  ┌─────────────────────┐    │
│  │ 点击设置时间        > │    │  ← 带箭头的选择器（待实现）
│  └─────────────────────┘    │
│                             │
│  有什么一定要去的地方么？      │  ← 标签
│  告诉我吧！                   │
│  ┌─────────────────────┐    │
│  │ 点击添加地点        > │    │  ← 带箭头的选择器（待实现）
│  └─────────────────────┘    │
│                             │
│  ┌─────────────────────┐    │
│  │       确认           │    │  ← 绿色确认按钮
│  └─────────────────────┘    │
└─────────────────────────────┘
```

#### 功能特性

- 三个输入项：行程名称（TextField）、时长（选择器）、目的地（选择器）
- 输入框和选择器统一使用蓝色边框（2px），圆角 10px
- 选择器右侧显示箭头图标（`Icons.chevron_right`）
- 点击选择器预留打开选择器的交互（TODO）

---

## 6. 组件详解

### 6.1 日期选择器组件（DatePickerSheet）

**文件**：`lib/widgets/date_picker_sheet.dart`

日期范围选择器，以底部弹出面板（BottomSheet）形式展示，用于新建行程时选择出行日期范围。

#### 页面结构

```
┌─────────────────────────────┐
│          ═══ 拖拽手柄        │
─────────────────────────────┤
│  你想去多久？                │  ← 标题（居中）
│  时区: 北京 GMT +8:00        │  ← 时区信息
├─────────────────────────────
│      <  2026年7月  >         │  ← 月份导航
│  日  一  二  三  四  五  六   │  ← 星期标题
│              1   2  [3] [4]  │
│  [5] [6] [7] [8] [9] [10] 11│  ← 日期网格
│  12  13  14  15  16  17  18 │
│  ...                         │
├─────────────────────────────┤
│  ┌─────────────────────    │
│  │       确定           │    │  ← 黑色圆角按钮
│  └─────────────────────┘    │
─────────────────────────────┘
```

#### 核心功能

**1. 日期范围选择（灰色圆圈交互）**
- 第一次点击日期 → 显示灰色半透明圆圈（`Colors.grey.withValues(alpha: 0.3)`）
- 再次点击同一个日期 → 取消选择（清空状态）
- 点击其他日期 → 设为结束日期，形成完整范围
- 选中范围以深灰色（#444444）背景高亮显示
- 开始/结束日期圆角处理（左圆角/右圆角）

**2. 月份导航**
- 左右箭头切换月份
- 显示当前年月（如"2026年7月"）
- 最多显示6行日期（覆盖所有月份情况）

**3. 日期网格布局**
- 7列布局（日~六）
- 每行使用 `Row` + `Expanded` 实现等宽
- 月初空白用 `SizedBox` 填充
- 日期单元格高度 44px

**4. 特殊标记**
- **今天**：浅蓝色圆圈背景（#E3F2FD），日期文字蓝色（#1976D2），下方标注"今"
- **周末**：绿色"休"字标记（#4CAF50），字号 8px
- **选中范围**：深灰色背景（#444444），白色文字，首尾圆角
- **临时选中**：灰色半透明圆圈（alpha: 0.3），等待选择结束日期

#### 状态管理

```dart
class _DatePickerSheetState extends State<DatePickerSheet> {
  String _lang = 'cn';
  DateTime _focusedMonth = DateTime(2026, 7, 1);  // 当前显示的月份
  DateTime? _startDate;   // 开始日期
  DateTime? _endDate;     // 结束日期
}
```

#### 选择逻辑

```dart
void _onDateTap(DateTime date) {
  if (_startDate == null) {
    // 第一次点击：选中该日期，显示灰色圆圈
    _startDate = date;
    _endDate = null;
  } else if (_endDate == null) {
    if (_isSameDay(date, _startDate!)) {
      // 点击同一个日期 → 取消选择
      _startDate = null;
      _endDate = null;
    } else if (date.isBefore(_startDate!)) {
      // 点击更早的日期 → 交换
      _endDate = _startDate;
      _startDate = date;
    } else {
      // 点击更晚的日期 → 设为结束日期
      _endDate = date;
    }
  } else {
    // 已有完整范围，重新开始选择
    _startDate = date;
    _endDate = null;
  }
}
```

#### 在 CreateTripPage 中的集成

```dart
void _showDatePicker() {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => DatePickerSheet(
      onConfirm: (start, end) {
        setState(() {
          _startDate = start;
          _endDate = end;
        });
      },
    ),
  );
}
```

选择完成后，时长输入框显示格式：`2026.07.03 - 2026.07.10（8天）`

---

### 6.2 旅行票据组件（TravelTicket）

**文件**：`lib/widgets/travel_ticket.dart`

用于展示"进行中的旅行"，使用 `机票样式.png` 作为背景图。

#### 设计理念

**独立定位系统**：每个文字元素的位置完全独立，基于背景图的宽高百分比定位，文字之间互不关联。这样在页面尺寸变化时能自动适配。

#### 尺寸计算

```dart
final w = constraints.maxWidth;
final h = w / 2.9;  // 宽高比 2.9:1
```

#### 字段定位表

| 字段 | 定位方式 | left | top | 宽度 | 字号 | 字体 |
|------|---------|------|-----|------|------|------|
| CODE | 独立定位 | w×0.10 | h×0.15 | w×0.50 | h×0.065 | Microsoft YaHei |
| FROM | 居中+自动换行 | w×0.01 | h×0.44 | w×0.34 | h×0.085 | Microsoft YaHei |
| TO | 居中+自动换行 | w×0.43 | h×0.44 | w×0.34 | h×0.085 | Microsoft YaHei |
| PASSENGER | 独立定位 | w×0.10 | h×0.83 | w×0.30 | h×0.050 | Microsoft YaHei |
| DATE | 独立定位 | w×0.53 | h×0.83 | w×0.20 | h×0.050 | Microsoft YaHei |
| Duration | 独立定位 | w×0.73 | h×0.32 | w×0.20 | h×0.065 | Microsoft YaHei (Bold) |
| Distance | 独立定位 | w×0.73 | h×0.54 | w×0.20 | h×0.065 | Microsoft YaHei (Bold) |

#### FROM/TO 专用组件（_LocationText）

```dart
class _LocationText extends StatelessWidget {
  // 基础字号（<=10字时使用）
  final baseFontSize = height * 0.085;
  // 超过10字时缩小字号
  final fontSize = text.length > 10 ? baseFontSize * 0.7 : baseFontSize;
  // 容器宽度 = fontSize * 6，保证约5个中文字/行自动换行
  final containerWidth = fontSize * 6;
}
```

**特性**：
- 居中对齐（`TextAlign.center`）
- 每行最多约 5 个中文字，自动换行
- 文字超过 10 个时字号缩小至 70%

---

### 6.3 已完成票据组件（CompletedTicket）

**文件**：`lib/widgets/travel_ticket.dart`

用于展示"已完成的旅行"，使用 `票据.png` 作为背景图。

#### 与 TravelTicket 的区别

| 特性 | TravelTicket | CompletedTicket |
|------|-------------|-----------------|
| 背景图 | 机票样式.png | 票据.png |
| 宽高比 | w / 2.9 | w / 2.9 |
| FROM/TO | 居中+自动换行 | 左对齐 |
| 文字宽度 | 较窄 | 较宽（翻倍） |

#### 字段定位表

| 字段 | left | top | 宽度 | 字号 |
|------|------|-----|------|------|
| CODE | w×0.05 | h×0.20 | w×0.60 | h×0.060 |
| FROM | w×0.06 | h×0.41 | w×0.36 | h×0.090 |
| TO | w×0.06 | h×0.65 | w×0.36 | h×0.090 |
| PASSENGER | w×0.47 | h×0.48 | w×0.36 | h×0.060 |
| DATE | w×0.69 | h×0.48 | w×0.36 | h×0.060 |
| Distance | w×0.47 | h×0.69 | w×0.36 | h×0.060 |
| Duration | w×0.69 | h×0.69 | w×0.36 | h×0.060 |

---

### 6.4 探索卡片组件（ExploreCard）

**文件**：`lib/widgets/explore_card.dart`

用于探索页面的卡片展示。

#### UI 结构

```
┌─────────────────────────┐
│  顶部渐变遮罩             │  ← 黑色半透明渐变（上深下浅）
│  Title                   │
│  Description (3行)       │
│                         │
│  ┌─────────────────────┐│
│  │ 底部黑色半透明背景    ││  ← alpha: 0.5
│  │ 官方说明              ││
│  │ Subtitle            ││
│  │              ♡ 128  ││  ← 爱心图标 + 点赞数
│  └─────────────────────┘│
└─────────────────────────┘
```

**设计细节：**
- 圆角 16px
- 背景图使用 `默认填充风景.jpg`
- 顶部渐变遮罩：`Colors.black.withValues(alpha: 0.3)` → 透明
- 底部遮罩：`Colors.black.withValues(alpha: 0.5)`，圆角匹配卡片底部
- 点赞图标：空心爱心（`Icons.favorite_border`），点击变实心粉红色

---

## 7. 数据模型

### Post（帖子）

**文件**：`lib/models/post.dart`

```dart
class Post {
  final String id;          // 帖子唯一标识
  final String title;       // 标题
  final String location;    // 地点
  final String description; // 简短描述
  final String content;     // 详细内容
  final String subtitle;    // 副标题（卡片底部显示）
  final String likes;       // 点赞数量
  final String image;       // 背景图路径（默认：默认填充风景.jpg）
}
```

当前使用 6 条示例数据：

| ID | 标题 | 地点 | 副标题 | 点赞数 |
|----|------|------|--------|--------|
| 1 | 山水之间 | 桂林 | 7月份必去的山水胜地 | 128 |
| 2 | 古城漫步 | 丽江 | 您一定必去的古城 | 256 |
| 3 | 海岛度假 | 三亚 | 夏日海岛首选目的地 | 512 |
| 4 | 雪山探险 | 拉萨 | 心灵净化之旅 | 89 |
| 5 | 江南水乡 | 苏州 | 周末短途游推荐 | 342 |
| 6 | 沙漠奇观 | 敦煌 | 历史文化深度游 | 176 |

---

## 8. 多语言国际化（i18n）

**文件**：`lib/i18n/translations.dart`

### 支持语言

| 语言代码 | 语言名称 | 显示文本 |
|---------|---------|---------|
| `cn` | 中文 | 中文 |
| `en` | English | English |
| `fr` | Français | Français |

### 翻译键值表

| 键名 | 中文 | English | Français |
|------|------|---------|----------|
| `app_name` | 辙旅行迹 | Zhe Travel | Voyage Zhe |
| `now` | 我现在 | Now | Maintenant |
| `past` | 我曾经 | Past | Passé |
| `search_hint` | 按目的地搜索 | Search by destination | Rechercher par destination |
| `nearby_tours` | 附近的导览 | Nearby Tours | Visites à proximité |
| `interested_trips` | 你可能感兴趣的旅程 | Trips You May Like | Voyages qui pourraient vous plaire |
| `import_title` | 内容导入 | Content Import | Import de contenu |
| `create_title` | 新建行程 | New Trip | Nouveau voyage |
| `confirm` | 确认 | Confirm | Confirmer |

### 使用方式

```dart
// 在 StatefulWidget 中
String _lang = 'cn';
String t(String key) => AppTranslations.get(key, _lang);

// 使用
Text(t('app_name'))
```

### 特殊规则

- **App 名称不翻译**：Banner 中的"辙旅行迹"始终显示中文，不随语言切换
- 语言切换时，搜索结果会自动用新语言重新匹配

---

## 9. 图片资源

**目录**：`images/icon/`

| 文件名 | 用途 | 使用位置 |
|--------|------|---------|
| `earth.png` | 地球图标 | 顶部栏语言切换按钮 |
| `pin_point.png` | 定位图标 | 探索页面位置标签 |
| `return.png` | 返回箭头 | ImportPage / CreateTripPage 返回按钮 |
| `放大镜.png` | 放大镜图标 | 搜索栏 |
| `旅行.png` | 旅行图标 | 底部导航栏 |
| `探索.png` | 探索图标 | 底部导航栏 |
| `市集.png` | 市集图标 | 底部导航栏（待开发） |
| `我的.png` | 我的图标 | 底部导航栏（待开发） |
| `机票样式.png` | 机票背景图 | TravelTicket 背景 |
| `票据.png` | 票据背景图 | CompletedTicket 背景 |
| `默认填充风景.jpg` | 风景图片 | 探索卡片背景 |
| `探索背景.png` | 探索页背景 | 探索页面背景 |
| `头版.jpg` | 头版背景图 | 旅行页面背景 |
| `头像1~6.png` | 用户头像 | 待使用 |

所有图片资源在 `pubspec.yaml` 中统一声明：

```yaml
flutter:
  assets:
    - images/icon/
```

---

## 10. 依赖管理

**文件**：`pubspec.yaml`

### 核心依赖

| 依赖包 | 版本 | 用途 |
|--------|------|------|
| `flutter` | SDK | Flutter 框架 |
| `cupertino_icons` | ^1.0.8 | iOS 风格图标 |
| `provider` | ^6.1.2 | 状态管理（已引入，待使用） |
| `geolocator` | ^13.0.2 | GPS 地理位置获取 |
| `geocoding` | ^3.0.0 | 经纬度 ↔ 地址转换 |

### 开发依赖

| 依赖包 | 版本 | 用途 |
|--------|------|------|
| `flutter_test` | SDK | 单元测试 |
| `flutter_lints` | ^6.0.0 | 代码规范检查 |

---

## 11. 关键技术实现

### 11.1 独立定位系统

票据组件的核心设计思想。每个文字元素的位置通过百分比独立计算：

```dart
Positioned(
  left: w * 0.10,   // 距左边 10%
  top: h * 0.15,    // 距顶部 15%
  child: SizedBox(
    width: w * 0.50, // 容器宽度为总宽的 50%
    child: Text(...),
  ),
)
```

**优势**：
- 页面尺寸变化时自动适配
- 各元素互不影响，修改一个不影响其他
- 后续添加新票据时直接复用模板

### 11.2 页面切换动画

使用 `TickerProviderStateMixin` 支持多个 AnimationController：

```dart
class _MainShellState extends State<MainShell> with TickerProviderStateMixin {
  AnimationController? _animController;  // 弹出菜单动画
  AnimationController? _pageController;  // 页面切换动画
}
```

### 11.3 搜索优先级算法

```
输入关键词 → 遍历所有帖子
  ├─ 标题包含？ → titleMatches（优先级最高）
  ├─ 地点包含？ → locationMatches
  ├─ 描述包含？ → descMatches
  └─ 内容包含？ → contentMatches（优先级最低）

结果 = titleMatches + locationMatches + descMatches + contentMatches
```

### 11.4 地理位置服务

```
Geolocator.isLocationServiceEnabled()
  → Geolocator.checkPermission()
    → Geolocator.requestPermission()
      → Geolocator.getCurrentPosition()
        → placemarkFromCoordinates()
          → place.locality（城市名）
```

### 11.5 弹出菜单动画

使用 `TweenSequence` 实现弹性缩放效果：

```
0% ──60%──→ 130%（放大超出）──40%──→ 100%（回弹到位）
```

配合 `CurvedAnimation(curve: Curves.easeOut)` 实现自然减速。

---

## 12. 待开发功能

### 高优先级

| 功能 | 描述 | 涉及文件 |
|------|------|---------|
| 市集页面 | 底部导航第4个标签页 | `lib/pages/market_page.dart` |
| 我的页面 | 底部导航第5个标签页，用户中心 | `lib/pages/profile_page.dart` |
| 帖子详情页 | 点击卡片查看完整内容 | `lib/pages/post_detail_page.dart` |
| 票据详情页 | 点击票据查看旅行详情 | `lib/pages/trip_detail_page.dart` |
| 时长选择器 | CreateTripPage 中的时间选择 | `lib/pages/create_trip_page.dart` |
| 地点选择器 | CreateTripPage 中的地点选择 | `lib/pages/create_trip_page.dart` |
| 导入逻辑 | ImportPage 的确认按钮功能 | `lib/pages/import_page.dart` |
| 创建逻辑 | CreateTripPage 的确认按钮功能 | `lib/pages/create_trip_page.dart` |

### 中优先级

| 功能 | 描述 |
|------|------|
| 后端 API 对接 | 连接 Java 后端获取真实数据 |
| 用户认证 | 登录/注册功能 |
| 数据持久化 | 本地存储用户数据 |
| 更多语言 | 添加日语、韩语等 |

### 低优先级

| 功能 | 描述 |
|------|------|
| 深色模式 | 支持暗色主题 |
| 动画优化 | 更丰富的过渡动画 |
| 性能优化 | 图片缓存、懒加载 |

---

## 附录 A：文件清单

| 文件路径 | 行数（约） | 说明 |
|---------|-----------|------|
| `lib/main.dart` | 6 | 应用入口 |
| `lib/app.dart` | 24 | MaterialApp 配置 |
| `lib/routes/app_router.dart` | 19 | 路由配置 |
| `lib/models/post.dart` | 22 | 帖子数据模型 |
| `lib/i18n/translations.dart` | 238 | 多语言翻译（3种语言） |
| `lib/pages/main_shell.dart` | 227 | 主页面框架 |
| `lib/pages/travel_page.dart` | 217 | 旅行页面 |
| `lib/pages/explore_page.dart` | 834 | 探索页面 |
| `lib/pages/import_page.dart` | 123 | 内容导入页面 |
| `lib/pages/create_trip_page.dart` | 176 | 新建行程页面 |
| `lib/widgets/bottom_nav_bar.dart` | 96 | 底部导航栏 |
| `lib/widgets/travel_ticket.dart` | 383 | 旅行票据组件 |
| `lib/widgets/explore_card.dart` | - | 探索卡片组件 |
| `pubspec.yaml` | 88 | 项目配置 |

**总计**：约 13 个核心源文件，2500+ 行代码

---

## 附录 B：颜色规范

| 用途 | 色值 | 说明 |
|------|------|------|
| 主文字色 | `#333333` | 深灰色，用于主要文字 |
| 次要文字色 | `#999999` | 浅灰色，用于未选中导航文字 |
| 搜索栏背景 | `#7EC8E3` | 天蓝色 |
| 输入框边框 | `Colors.blue.shade200` | 浅蓝色 |
| 输入框提示文字 | `Colors.blue.shade300` | 蓝色 |
| 确认按钮 | `#B8E6C8` | 浅绿色 |
| 加号按钮 | `#B0BEC5` | 蓝灰色 |
| 遮罩背景 | `Colors.black.withValues(alpha: 0.4)` | 半透明黑色 |
| 卡片底部遮罩 | `Colors.black.withValues(alpha: 0.5)` | 半透明黑色 |
| 页面背景 | `#F5F5F5` | 浅灰色（探索页） |

---

## 附录 C：字体规范

| 用途 | 字体 | 说明 |
|------|------|------|
| 全局默认 | NotoSansSC | MaterialApp 主题配置 |
| 票据文字 | Microsoft YaHei | 旅行票据组件 |
| 探索页文字 | Microsoft YaHei | 探索页面组件 |
| 导航栏文字 | 默认 | 底部导航栏 |
| 票据 FROM/TO | Microsoft YaHei Bold | 加粗显示 |
| 票据 Duration/Distance | Microsoft YaHei Bold | 加粗显示 |

---

*文档版本：1.0*
*最后更新：2026-07-26*
*本文档将随项目开发持续更新*
