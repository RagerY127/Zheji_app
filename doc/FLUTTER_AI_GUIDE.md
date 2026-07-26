# 辙迹 - Flutter 前端 AI 开发指南

## 项目概述

**项目名称**：辙迹  
**项目定位**：智能旅行规划与游记分享平台，支持AI路线生成、多人协同编辑、社区分享  
**前端技术栈**：Flutter 3.x + Dart  
**目标平台**：iOS 12+ / Android API 21+  

---

## 一、技术选型说明

### 为什么选择 Flutter

| 考量维度 | 说明 |
|---------|------|
| **开发效率** | 一套代码双端运行，一个月内完成双端开发的最佳选择 |
| **AI辅助质量** | 主流AI对Flutter/Dart支持极佳，代码补全、Bug修复准确率高 |
| **性能表现** | Skia渲染引擎，地图类应用流畅度有保障 |
| **地图集成** | 高德地图有官方Flutter SDK，集成便捷 |
| **热重载** | 开发调试效率高，UI迭代快速 |

### 核心依赖清单

```yaml
dependencies:
  # 地图相关
  amap_flutter_base: ^3.0.0          # 高德地图基础组件
  amap_flutter_map: ^3.0.0           # 高德地图地图组件
  amap_flutter_location: ^3.0.0      # 定位服务
  
  # 网络请求
  http: ^1.1.0                       # HTTP请求
  dio: ^5.0.0                        # 增强型HTTP客户端（推荐）
  
  # 状态管理
  provider: ^6.0.0                   # 轻量级状态管理（简单场景）
  riverpod: ^2.0.0                   # 响应式状态管理（复杂场景）
  
  # 数据持久化
  shared_preferences: ^2.0.0         # 轻量本地存储（备注、设置、皮肤偏好）
  sqflite: ^2.0.0                    # SQLite本地数据库（行程数据缓存、游记草稿）
  
  # UI组件
  flutter_svg: ^2.0.0                # SVG图标支持（皮肤系统）
  intl: ^0.19.0                      # 国际化和日期格式化
  photo_view: ^0.14.0                # 图片预览（游记图片）
  image_picker: ^1.0.0               # 图片选择（游记上传）
  flutter_staggered_grid_view: ^0.7.0 # 瀑布流布局（社区页面）
  
  # 工具类
  json_annotation: ^4.8.0            # JSON序列化注解
  uuid: ^4.0.0                       # UUID生成
  flutter_markdown: ^0.6.0           # Markdown渲染（游记内容）
  
  # 实时通信（协同编辑预留）
  web_socket_channel: ^2.0.0         # WebSocket通信（v2版本）
```

---

## 二、项目结构规范

```
lib/
├── main.dart                        # 应用入口
├── app.dart                         # 根组件（ThemeProvider包裹）
├── routes/                          # 路由配置
│   └── app_router.dart
├── pages/                           # 页面组件
│   ├── splash_page.dart             # 启动页
│   ├── login_page.dart              # 登录页
│   ├── home_page.dart               # 首页（路线列表）
│   ├── ai_chat_page.dart            # AI对话生成路线页
│   ├── route_edit_page.dart         # 路线编辑页（地图+点位）
│   ├── route_overview_page.dart     # 路线总览页
│   ├── journal_edit_page.dart       # 游记编辑页
│   ├── journal_detail_page.dart     # 游记详情页
│   ├── community_page.dart          # 社区页（瀑布流）
│   ├── photographer_page.dart       # 摄影师列表页（预留）
│   ├── profile_page.dart            # 个人中心页
│   └── settings_page.dart           # 设置页
├── widgets/                         # 可复用组件
│   ├── map_widget.dart              # 地图组件封装
│   ├── poi_card.dart                # POI地点卡片
│   ├── poi_detail_sheet.dart        # POI详情底部弹窗
│   ├── transport_selector.dart      # 交通方式选择器
│   ├── notes_input.dart             # 备注输入框
│   ├── day_tab.dart                 # 天数标签
│   ├── ai_chat_bubble.dart          # AI对话气泡
│   ├── journal_card.dart            # 游记卡片（社区）
│   ├── image_uploader.dart          # 图片上传组件
│   ├── like_button.dart             # 点赞按钮
│   ├── collect_button.dart          # 收藏按钮
│   └── skin_icon.dart               # 皮肤化图标组件
├── models/                          # 数据模型
│   ├── user.dart                    # 用户模型
│   ├── poi.dart                     # 景点/地点模型
│   ├── route.dart                   # 路线模型
│   ├── route_segment.dart           # 路线段模型
│   ├── travel_journal.dart          # 游记模型
│   ├── journal_image.dart           # 游记图片模型
│   ├── interaction.dart             # 互动模型
│   ├── photographer.dart            # 摄影师模型（预留）
│   └── skin.dart                    # 皮肤模型（预留）
├── services/                        # 服务层
│   ├── api_service.dart             # 后端API服务（完整CRUD）
│   ├── gaode_service.dart           # 高德地图API服务
│   ├── storage_service.dart         # 本地存储服务
│   └── socket_service.dart          # WebSocket服务（协同编辑预留）
├── providers/                       # 状态管理（Provider）
│   ├── auth_provider.dart           # 用户认证状态
│   ├── route_provider.dart          # 路线数据状态
│   ├── journal_provider.dart        # 游记数据状态
│   ├── community_provider.dart      # 社区数据状态
│   ├── skin_provider.dart           # 皮肤状态（预留）
│   └── app_state_provider.dart      # 应用全局状态
├── utils/                           # 工具类
│   ├── polyline_decoder.dart        # 高德polyline解码
│   ├── constants.dart               # 常量定义
│   ├── helpers.dart                 # 通用辅助函数
│   └── image_compressor.dart        # 图片压缩工具
└── theme/                           # 主题配置（皮肤系统基础）
    ├── skin_manager.dart            # 皮肤管理器
    ├── colors.dart                  # 颜色定义（中式风格默认）
    ├── styles.dart                  # 样式定义
    ├── icons.dart                   # 图标资源管理
    └── theme.dart                   # 主题入口
```

---

## 三、编码规范

### 命名规则

| 类型 | 规范 | 示例 |
|------|------|------|
| 文件名 | 小写+下划线 | `route_edit_page.dart` |
| 类名 | 大驼峰 | `RouteEditPage` |
| 函数名 | 小驼峰 | `fetchPOIs()` |
| 变量名 | 小驼峰 | `selectedDay` |
| 常量 | 全大写+下划线 | `BASE_URL` |
| 私有成员 | 下划线前缀 | `_currentPOI` |

### 代码风格

1. **Widget构建**：使用 `const` 构造函数，避免不必要的重建
   ```dart
   const Text('福旅记', style: TextStyle(fontSize: 18));
   ```

2. **状态管理**：优先使用 Provider/Riverpod，避免 setState 嵌套
   ```dart
   Consumer<RouteProvider>(
     builder: (context, provider, child) {
       return ListView.builder(
         itemCount: provider.pois.length,
         itemBuilder: (_, index) => POICard(poi: provider.pois[index]),
       );
     },
   );
   ```

3. **异步处理**：使用 `async/await`，配合 `FutureBuilder` 处理UI
   ```dart
   FutureBuilder<List<POI>>(
     future: apiService.getPOIs(),
     builder: (context, snapshot) {
       if (snapshot.hasData) {
         return POIList(pois: snapshot.data!);
       }
       return const CircularProgressIndicator();
     },
   );
   ```

4. **错误处理**：统一封装异常，提供友好的错误提示
   ```dart
   try {
     await apiService.createPOI(poi);
   } on ApiException catch (e) {
     ScaffoldMessenger.of(context).showSnackBar(
       SnackBar(content: Text(e.message)),
     );
   }
   ```

5. **UI资源规范化**：所有图标通过 `SkinIcon` 组件引用，支持皮肤切换
   ```dart
   SkinIcon(
     icon: SkinIcons.pin,
     size: 24,
     color: context.watch<SkinProvider>().currentSkin.mainColor,
   );
   ```

---

## 四、核心功能实现指南

### 1. AI对话生成路线

**页面结构**：`ai_chat_page.dart`

**功能要点**：
- 聊天界面，用户输入自然语言需求
- AI返回结构化路线建议
- 支持"使用此路线"或"继续调整"

**关键代码示例**：
```dart
void sendMessage(String message) async {
  setState(() {
    messages.add(ChatMessage(text: message, isUser: true));
    isLoading = true;
  });
  
  final response = await apiService.aiGenerateRoute(message);
  setState(() {
    messages.add(ChatMessage(
      text: response.message,
      isUser: false,
      route: response.route,
    ));
    isLoading = false;
  });
}

void useGeneratedRoute(Route route) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => RouteEditPage(route: route),
    ),
  );
}
```

**API接口**：`POST /api/routes/ai/generate`

### 2. 路线编辑模式

**页面结构**：`route_edit_page.dart`

**核心功能**：
- 地图实时显示路线和点位
- 支持添加/删除/排序点位
- 交通方式选择（步行/驾车）
- 多人协同编辑（v2预留）
- 右上角显示摄影师信息（预留）

**地图交互示例**：
```dart
AMapWidget(
  apiKey: const AMapApiKey(
    iosKey: '你的iOS高德Key',
    androidKey: '你的Android高德Key',
  ),
  onMapCreated: (controller) {
    _mapController = controller;
  },
  markers: _buildMarkers(),
  polylines: _buildPolylines(),
  onTap: (location) {
    _showAddPOIBottomSheet(location);
  },
),
```

**点位拖拽排序**：
```dart
ReorderableListView(
  onReorder: (oldIndex, newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;
      final item = pois.removeAt(oldIndex);
      pois.insert(newIndex, item);
      pois.asMap().forEach((index, poi) {
        poi.orderIndex = index;
      });
      apiService.updatePOIs(pois);
    });
  },
  children: pois.map((poi) => POICard(key: Key(poi.id.toString()), poi: poi)).toList(),
),
```

### 3. 路线总览

**页面结构**：`route_overview_page.dart`

**功能要点**：
- 显示所有天数路线
- 路线上显示"Day X"标签
- 点位按天数颜色区分
- 缩小地图时隐藏点位标记

### 4. 路线状态管理

**状态流转**：
```
draft → edit → confirmed → traveling → finished
```

**关键操作**：
- **确认保存**：调用 `POST /api/routes/{id}/confirm`
- **开始行程**：调用 `POST /api/routes/{id}/start`
- **结束行程**：调用 `POST /api/routes/{id}/finish`，自动跳转游记模式

```dart
void finishTrip() async {
  await apiService.finishRoute(routeId);
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (_) => JournalEditPage(routeId: routeId)),
  );
}
```

### 5. 游记编辑模式

**页面结构**：`journal_edit_page.dart`

**功能模块**：
- 总体文字编辑（标题、正文）
- 图片管理（批量添加、排序、删除）
- Pin点详情编辑（每点最多3张图、200字描述）
- 路线总览（嵌入地图预览）

**Pin点详情编辑示例**：
```dart
void uploadPOIImages(int poiId) async {
  final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
  if (pickedFile != null) {
    final compressedFile = await ImageCompressor.compress(pickedFile.path);
    await apiService.uploadJournalImage(
      journalId: currentJournal.id,
      poiId: poiId,
      imagePath: compressedFile.path,
    );
  }
}

TextField(
  maxLength: 200,
  controller: _poiDescriptionController,
  decoration: const InputDecoration(
    hintText: '记录这个景点的故事...',
    counterText: '',
  ),
  onChanged: (value) {
    currentJournal.updatePOIDescription(poiId, value);
  },
),
```

**自动保存草稿**：
```dart
@override
void initState() {
  super.initState();
  _autoSaveTimer = Timer.periodic(const Duration(seconds: 30), (_) {
    if (_hasChanges) {
      saveDraft();
    }
  });
}
```

### 6. 社区功能

**页面结构**：`community_page.dart`

**展示形式**：类似小红书的瀑布流

```dart
StaggeredGridView.countBuilder(
  crossAxisCount: 2,
  itemCount: journals.length,
  itemBuilder: (_, index) {
    return JournalCard(journal: journals[index]);
  },
  staggeredTileBuilder: (index) => StaggeredTile.fit(1),
  mainAxisSpacing: 8,
  crossAxisSpacing: 8,
),
```

**互动功能**：
```dart
void likeJournal(int journalId) async {
  await apiService.likeJournal(journalId);
  setState(() {
    _updateJournalLikeCount(journalId);
  });
}

void collectJournal(int journalId) async {
  await apiService.collectJournal(journalId);
}

void copyRoute(int journalId) async {
  final newRoute = await apiService.copyRouteFromJournal(journalId);
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => RouteEditPage(route: newRoute)),
  );
}

void collectPOI(int poiId) async {
  await apiService.collectPOI(poiId);
}
```

### 7. UI资源管理与皮肤系统

**核心设计**：所有UI资源集中管理，支持一键更换

**图标管理**：
```dart
class SkinIcons {
  static const String pin = 'assets/icons/pin.svg';
  static const String camera = 'assets/icons/camera.svg';
  static const String like = 'assets/icons/like.svg';
  static const String collect = 'assets/icons/collect.svg';
  static const String edit = 'assets/icons/edit.svg';
  static const String share = 'assets/icons/share.svg';
}

SkinIcon(
  icon: SkinIcons.pin,
  size: 24,
),
```

**颜色管理**：
```dart
class AppColors {
  static const Color primary = Color(0xFF8b2252);
  static const Color secondary = Color(0xFFd4a574);
  static const Color background = Color(0xFFfaf8f5);
  static const Color text = Color(0xFF3d3d3d);
  
  static const List<Color> dayColors = [
    Color(0xFF8b2252),
    Color(0xFFf57c00),
    Color(0xFF1565c0),
    Color(0xFF2e7d32),
    Color(0xFF7b1fa2),
  ];
}
```

**皮肤管理器**（预留）：
```dart
class SkinManager {
  static Skin currentSkin = Skin.defaultSkin;
  
  static void setSkin(Skin skin) {
    currentSkin = skin;
  }
  
  static Color getMainColor() {
    return currentSkin.mainColor;
  }
  
  static String getIconPath(String iconName) {
    return '${currentSkin.iconPack}/$iconName.svg';
  }
}
```

### 8. 摄影师系统（预留接口）

**页面结构**：`photographer_page.dart`

**功能预留**：
- 摄影师列表展示
- 摄影师详情页
- 预约功能

**编辑界面显示**：
```dart
if (route.photographer != null) {
  Positioned(
    top: 16,
    right: 16,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 2)],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 12,
            backgroundImage: NetworkImage(route.photographer.avatar),
          ),
          const SizedBox(width: 4),
          Text(route.photographer.nickname, style: const TextStyle(fontSize: 12)),
        ],
      ),
    ),
  );
}
```

---

## 五、API 接口清单

### 5.1 用户认证接口

| 接口 | 方法 | 说明 |
|------|------|------|
| `/api/auth/register` | POST | 用户注册 |
| `/api/auth/login` | POST | 用户登录 |
| `/api/auth/profile` | GET | 获取用户信息 |
| `/api/auth/profile` | PUT | 更新用户信息 |

### 5.2 路线接口

| 接口 | 方法 | 说明 |
|------|------|------|
| `/api/routes` | POST | 创建路线 |
| `/api/routes` | GET | 获取用户路线列表 |
| `/api/routes/{id}` | GET | 获取路线详情 |
| `/api/routes/{id}` | PUT | 更新路线 |
| `/api/routes/{id}` | DELETE | 删除路线 |
| `/api/routes/{id}/confirm` | POST | 确认保存路线 |
| `/api/routes/{id}/start` | POST | 开始行程 |
| `/api/routes/{id}/finish` | POST | 结束行程 |
| `/api/routes/{id}/share` | POST | 生成分享链接 |
| `/api/routes/ai/generate` | POST | AI生成路线 |

### 5.3 POI接口

| 接口 | 方法 | 说明 |
|------|------|------|
| `/api/poi` | POST | 添加点位 |
| `/api/poi/{id}` | PUT | 更新点位 |
| `/api/poi/{id}` | DELETE | 删除点位 |
| `/api/poi/{id}/notes` | PATCH | 更新点位备注 |
| `/api/poi/{id}/description` | PATCH | 更新点位游记描述 |
| `/api/poi/collect/{id}` | POST | 收藏点位 |
| `/api/poi/collect/{id}` | DELETE | 取消收藏点位 |

### 5.4 游记接口

| 接口 | 方法 | 说明 |
|------|------|------|
| `/api/journals` | POST | 创建游记 |
| `/api/journals` | GET | 获取游记列表（社区） |
| `/api/journals/{id}` | GET | 获取游记详情 |
| `/api/journals/{id}` | PUT | 更新游记 |
| `/api/journals/{id}` | DELETE | 删除游记 |
| `/api/journals/{id}/publish` | POST | 发布游记 |
| `/api/journals/{id}/like` | POST | 点赞游记 |
| `/api/journals/{id}/collect` | POST | 收藏游记 |
| `/api/journals/{id}/copy-route` | POST | 复制路线 |

### 5.5 图片上传接口

| 接口 | 方法 | 说明 |
|------|------|------|
| `/api/journals/{id}/images` | POST | 上传游记图片 |
| `/api/journals/{id}/images/{imageId}` | DELETE | 删除游记图片 |

### 5.6 摄影师接口（预留）

| 接口 | 方法 | 说明 |
|------|------|------|
| `/api/photographers` | GET | 获取摄影师列表 |
| `/api/photographers/{id}` | GET | 获取摄影师详情 |
| `/api/photographers/apply` | POST | 申请摄影师认证 |
| `/api/routes/{id}/photographer` | POST | 为路线添加摄影师 |

### 5.7 皮肤接口（预留）

| 接口 | 方法 | 说明 |
|------|------|------|
| `/api/skins` | GET | 获取皮肤列表 |
| `/api/skins/{id}` | POST | 切换皮肤 |

---

## 六、数据模型定义

### 6.1 User 模型

```dart
@JsonSerializable()
class User {
  final int id;
  final String nickname;
  final String? avatar;
  final String email;
  final bool isPhotographer;
  final String photographerStatus;
  final DateTime createdAt;
  
  User({
    required this.id,
    required this.nickname,
    this.avatar,
    required this.email,
    required this.isPhotographer,
    required this.photographerStatus,
    required this.createdAt,
  });
  
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
```

### 6.2 POI 模型

```dart
@JsonSerializable()
class POI {
  final int id;
  final String name;
  final double latitude;
  final double longitude;
  final String? address;
  final int dayNumber;
  final int orderIndex;
  final String color;
  final double? entranceLat;
  final double? entranceLng;
  final String? notes;
  final String? description;
  final List<JournalImage>? images;
  
  POI({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    this.address,
    required this.dayNumber,
    required this.orderIndex,
    required this.color,
    this.entranceLat,
    this.entranceLng,
    this.notes,
    this.description,
    this.images,
  });
  
  factory POI.fromJson(Map<String, dynamic> json) => _$POIFromJson(json);
  Map<String, dynamic> toJson() => _$POIToJson(this);
}
```

### 6.3 Route 模型

```dart
@JsonSerializable()
class Route {
  final int id;
  final int userId;
  final String name;
  final String? description;
  final String status;
  final DateTime? startDate;
  final DateTime? endDate;
  final int totalDistance;
  final int totalDuration;
  final List<POI> pois;
  final List<RouteSegment> segments;
  final Photographer? photographer;
  final DateTime createdAt;
  
  Route({
    required this.id,
    required this.userId,
    required this.name,
    this.description,
    required this.status,
    this.startDate,
    this.endDate,
    required this.totalDistance,
    required this.totalDuration,
    required this.pois,
    required this.segments,
    this.photographer,
    required this.createdAt,
  });
  
  factory Route.fromJson(Map<String, dynamic> json) => _$RouteFromJson(json);
  Map<String, dynamic> toJson() => _$RouteToJson(this);
}
```

### 6.4 TravelJournal 模型

```dart
@JsonSerializable()
class TravelJournal {
  final int id;
  final int routeId;
  final int userId;
  final String title;
  final String content;
  final bool isPublic;
  final List<String> tags;
  final int likeCount;
  final int collectCount;
  final String status;
  final List<JournalImage> images;
  final User? author;
  final DateTime createdAt;
  
  TravelJournal({
    required this.id,
    required this.routeId,
    required this.userId,
    required this.title,
    required this.content,
    required this.isPublic,
    required this.tags,
    required this.likeCount,
    required this.collectCount,
    required this.status,
    required this.images,
    this.author,
    required this.createdAt,
  });
  
  factory TravelJournal.fromJson(Map<String, dynamic> json) => _$TravelJournalFromJson(json);
  Map<String, dynamic> toJson() => _$TravelJournalToJson(this);
}
```

### 6.5 JournalImage 模型

```dart
@JsonSerializable()
class JournalImage {
  final int id;
  final int journalId;
  final int? poiId;
  final String imageUrl;
  final String? description;
  final int orderIndex;
  
  JournalImage({
    required this.id,
    required this.journalId,
    this.poiId,
    required this.imageUrl,
    this.description,
    required this.orderIndex,
  });
  
  factory JournalImage.fromJson(Map<String, dynamic> json) => _$JournalImageFromJson(json);
  Map<String, dynamic> toJson() => _$JournalImageToJson(this);
}
```

---

## 七、主题风格

### 中式风格配色方案（默认）

| 用途 | 颜色 | 说明 |
|------|------|------|
| 主色调 | `#8b2252` | 绛红色（中式主色） |
| 辅助色 | `#d4a574` | 米色/象牙色 |
| 背景色 | `#faf8f5` | 浅米色背景 |
| 文字色 | `#3d3d3d` | 深灰色文字 |
| 路线色（Day1） | `#8b2252` | 绛红 |
| 路线色（Day2） | `#f57c00` | 琥珀橙 |
| 路线色（Day3） | `#1565c0` | 深蓝 |
| 路线色（Day4） | `#2e7d32` | 深绿 |
| 路线色（Day5） | `#7b1fa2` | 深紫 |

### 字体规范

- 标题：PingFang SC / Noto Sans SC，粗体，18-20sp
- 正文：PingFang SC / Noto Sans SC，常规，14-16sp
- 辅助文字：PingFang SC / Noto Sans SC，常规，12sp

---

## 八、AI 辅助开发提示

### 向 AI 提问的最佳实践

1. **明确需求**：描述清楚要实现的功能，包含输入输出
2. **提供上下文**：粘贴相关代码或数据结构
3. **指定技术栈**：明确使用 Flutter/Dart，避免 AI 使用其他技术
4. **分步请求**：复杂功能拆分成多个小问题
5. **要求测试**：让 AI 生成单元测试或 Widget 测试
6. **指定规范**：要求遵循项目编码规范和UI资源管理规范

### 常见 AI 辅助场景

| 场景 | 提示词示例 |
|------|-----------|
| AI对话页面 | "帮我写一个 AI对话页面，包含聊天气泡、发送输入框、AI生成路线后显示路线预览卡片" |
| 路线编辑 | "帮我写一个 RouteEditPage，包含地图、POI列表、交通方式选择器、添加点位功能" |
| 路线总览 | "帮我写一个 RouteOverviewPage，显示所有天数路线、Day标签、颜色区分" |
| 游记编辑 | "帮我写一个 JournalEditPage，包含标题输入、正文编辑、图片上传、Pin点详情编辑" |
| 社区页面 | "帮我写一个社区页面，类似小红书瀑布流展示，包含游记卡片、点赞收藏功能" |
| 地图组件 | "帮我封装一个 MapWidget，支持显示标记、路线、点击添加点位、缩放控制" |
| API服务 | "帮我写一个完整的 api_service.dart，包含用户认证、路线CRUD、游记CRUD、互动功能的所有API调用方法" |
| 状态管理 | "帮我用 Provider 创建一个 RouteProvider，管理路线数据、POI列表、路线规划状态" |
| 皮肤系统 | "帮我设计一个皮肤系统架构，包含 SkinManager、颜色管理、图标管理，支持一键切换主题" |

---

## 九、注意事项

1. **高德API Key**：iOS和Android需要不同的Key，在 `AndroidManifest.xml` 和 `Info.plist` 中配置
2. **权限申请**：定位权限、网络权限、相机权限、相册权限需要提前申请
3. **iOS适配**：注意刘海屏、底部安全区适配
4. **性能优化**：地图组件避免频繁重建，使用 `repaintBoundary` 包裹
5. **错误边界**：关键操作添加 try-catch，提供友好的错误提示
6. **数据同步**：本地缓存与后端数据保持同步，处理网络异常场景
7. **图片压缩**：上传图片前进行压缩，避免网络传输过慢
8. **自动保存**：游记编辑过程中定时自动保存草稿
9. **UI资源规范化**：所有图标和颜色通过统一入口管理，方便皮肤系统扩展
10. **预留接口**：摄影师系统和皮肤系统提前预留API接口和页面结构

---

## 十、开发路线图

### 第1周：基础架构搭建

| 任务 | 说明 |
|------|------|
| 环境搭建 | Flutter SDK安装、项目初始化 |
| 路由配置 | 基础路由系统搭建 |
| 用户认证 | 登录/注册页面和接口 |
| 主题配置 | 中式风格主题和颜色 |

### 第2周：路线规划核心

| 任务 | 说明 |
|------|------|
| AI对话生成 | AI路线生成页面和接口 |
| 路线编辑 | 地图编辑、POI管理 |
| 路线规划 | 高德API集成、路线可视化 |
| 路线总览 | 总览页面、Day标签显示 |

### 第3周：游记编辑

| 任务 | 说明 |
|------|------|
| 行程结束 | 路线状态流转、自动跳转 |
| 游记编辑 | 文字编辑、图片上传、Pin点详情 |
| 草稿保存 | 自动保存机制 |
| 游记发布 | 发布功能、状态管理 |

### 第4周：社区功能

| 任务 | 说明 |
|------|------|
| 社区浏览 | 瀑布流展示、筛选功能 |
| 互动功能 | 点赞、收藏、复制路线、收藏Pin点 |
| 个人中心 | 用户主页、收藏列表 |
| 测试优化 | Bug修复、性能优化、双端打包 |