# 辙迹 - Java 后端 AI 开发指南

## 项目概述

**项目名称**：辙迹  
**后端技术栈**：Spring Boot 3.2.x + Java 21  
**数据库**：PostgreSQL（生产）/ H2（开发）  
**核心功能**：用户认证、AI路线生成、路线规划、游记管理、社区互动、用户关注、积分系统、浏览足迹、摄影师系统（预留）、皮肤系统（预留）  

---

## 一、技术选型说明

### 为什么选择 Java + Spring Boot

| 考量维度 | 说明 |
|---------|------|
| **开发效率** | Spring Boot生态成熟，脚手架完善，快速构建RESTful服务 |
| **AI辅助质量** | Java是AI训练最充分的语言之一，代码补全、Bug修复准确率极高 |
| **稳定性** | 企业级框架，适合生产环境部署 |
| **已有基础** | 当前项目已使用Spring Boot，迁移成本最低 |
| **生态丰富** | 高德API封装、JSON处理、数据库ORM都有成熟方案 |

### 核心依赖清单

```xml
<dependencies>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-web</artifactId>
    </dependency>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-data-jpa</artifactId>
    </dependency>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-validation</artifactId>
    </dependency>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-security</artifactId>
    </dependency>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-websocket</artifactId>
    </dependency>
    
    <dependency>
        <groupId>com.h2database</groupId>
        <artifactId>h2</artifactId>
        <scope>runtime</scope>
    </dependency>
    <dependency>
        <groupId>org.postgresql</groupId>
        <artifactId>postgresql</artifactId>
        <scope>runtime</scope>
    </dependency>
    
    <dependency>
        <groupId>com.fasterxml.jackson.core</groupId>
        <artifactId>jackson-databind</artifactId>
    </dependency>
    <dependency>
        <groupId>com.fasterxml.jackson.datatype</groupId>
        <artifactId>jackson-datatype-jsr310</artifactId>
    </dependency>
    
    <dependency>
        <groupId>org.apache.httpcomponents</groupId>
        <artifactId>httpclient</artifactId>
        <version>4.5.14</version>
    </dependency>
    
    <dependency>
        <groupId>io.jsonwebtoken</groupId>
        <artifactId>jjwt-api</artifactId>
        <version>0.12.3</version>
    </dependency>
    <dependency>
        <groupId>io.jsonwebtoken</groupId>
        <artifactId>jjwt-impl</artifactId>
        <version>0.12.3</version>
        <scope>runtime</scope>
    </dependency>
    <dependency>
        <groupId>io.jsonwebtoken</groupId>
        <artifactId>jjwt-jackson</artifactId>
        <version>0.12.3</version>
        <scope>runtime</scope>
    </dependency>
    
    <dependency>
        <groupId>org.projectlombok</groupId>
        <artifactId>lombok</artifactId>
        <optional>true</optional>
    </dependency>
    
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-webflux</artifactId>
    </dependency>
    
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-test</artifactId>
        <scope>test</scope>
    </dependency>
</dependencies>
```

---

## 二、项目结构规范

```
src/main/java/com/travel/planner/
├── TravelPlannerApplication.java    # Spring Boot启动类
├── config/                          # 配置类
│   ├── CorsConfig.java              # CORS跨域配置
│   ├── SecurityConfig.java          # Spring Security配置
│   ├── JwtConfig.java               # JWT配置
│   ├── DataInitializer.java         # 初始数据填充
│   └── WebSocketConfig.java         # WebSocket配置（协同编辑预留）
├── controller/                      # REST API控制层
│   ├── AuthController.java          # 用户认证接口
│   ├── POIController.java           # POI相关接口
│   ├── RouteController.java         # 路线规划接口
│   ├── JournalController.java       # 游记管理接口
│   ├── InteractionController.java   # 互动功能接口
│   ├── FollowController.java        # 关注系统接口
│   ├── PointController.java          # 积分系统接口
│   ├── BrowseController.java        # 浏览足迹接口
│   ├── PhotographerController.java  # 摄影师接口（预留）
│   └── SkinController.java          # 皮肤接口（预留）
├── service/                         # 业务逻辑层
│   ├── AuthService.java             # 用户认证服务
│   ├── POIService.java              # POI业务逻辑
│   ├── RoutePlanningService.java    # 路线规划逻辑
│   ├── GaodeService.java            # 高德API调用封装
│   ├── JournalService.java          # 游记业务逻辑
│   ├── InteractionService.java      # 互动功能服务
│   ├── FollowService.java           # 关注系统服务
│   ├── PointService.java            # 积分系统服务
│   ├── BrowseHistoryService.java    # 浏览足迹服务
│   ├── PhotographerService.java     # 摄影师服务（预留）
│   └── SkinService.java             # 皮肤服务（预留）
├── repository/                      # 数据访问层
│   ├── UserRepository.java          # 用户数据访问
│   ├── POIRepository.java           # POI数据访问
│   ├── TravelRouteRepository.java   # 路线数据访问
│   ├── RouteSegmentRepository.java  # 路线段数据访问
│   ├── TravelJournalRepository.java # 游记数据访问
│   ├── JournalImageRepository.java  # 游记图片数据访问
│   ├── InteractionRepository.java   # 互动数据访问
│   ├── FollowRepository.java        # 关注数据访问
│   ├── PointTransactionRepository.java # 积分变动数据访问
│   ├── UserBrowseHistoryRepository.java # 浏览足迹数据访问
│   ├── UserJournalCollectRepository.java # 收藏游记数据访问
│   ├── PhotographerRepository.java  # 摄影师数据访问（预留）
│   └── SkinRepository.java          # 皮肤数据访问（预留）
├── model/                           # 数据库实体模型
│   ├── User.java                    # 用户实体
│   ├── POI.java                     # 景点/地点实体
│   ├── TravelRoute.java             # 行程路线实体
│   ├── RouteSegment.java            # 路线段实体
│   ├── TravelJournal.java           # 游记实体
│   ├── JournalImage.java            # 游记图片实体
│   ├── Interaction.java             # 互动实体
│   ├── Follow.java                  # 关注关系实体
│   ├── PointTransaction.java        # 积分变动实体
│   ├── UserBrowseHistory.java       # 浏览足迹实体
│   ├── UserJournalCollect.java      # 收藏游记实体
│   ├── Photographer.java            # 摄影师实体（预留）
│   └── Skin.java                    # 皮肤实体（预留）
├── dto/                             # 数据传输对象
│   ├── request/                     # 请求DTO
│   │   ├── LoginRequest.java
│   │   ├── RegisterRequest.java
│   │   ├── RoutePlanRequest.java
│   │   ├── AIGenerateRequest.java
│   │   ├── JournalCreateRequest.java
│   │   ├── JournalUpdateRequest.java
│   │   ├── InteractionRequest.java
│   │   ├── FollowRequest.java
│   │   ├── PointExchangeRequest.java
│   │   └── BrowseRecordRequest.java
│   └── response/                    # 响应DTO
│       ├── UserDTO.java
│       ├── POIDTO.java
│       ├── RoutePlanDTO.java
│       ├── TravelJournalDTO.java
│       ├── JournalImageDTO.java
│       ├── AIGenerateResponse.java
│       ├── ApiResponse.java
│       ├── FollowDTO.java
│       ├── PointTransactionDTO.java
│       └── BrowseHistoryDTO.java
├── exception/                       # 异常处理
│   ├── GlobalExceptionHandler.java  # 全局异常处理
│   ├── BusinessException.java       # 业务异常定义
│   └── ResourceNotFoundException.java
├── security/                        # 安全相关
│   ├── JwtAuthenticationFilter.java # JWT认证过滤器
│   └── UserDetailsServiceImpl.java  # 用户详情服务
└── util/                            # 工具类
    ├── JwtUtil.java                 # JWT工具类
    ├── PolylineDecoder.java         # 高德polyline解码
    └── ImageUtil.java               # 图片处理工具
```

---

## 三、编码规范

### 命名规则

| 类型 | 规范 | 示例 |
|------|------|------|
| 包名 | 小写 | `com.travel.planner` |
| 类名 | 大驼峰 | `POIController` |
| 方法名 | 小驼峰 | `getPOIById()` |
| 变量名 | 小驼峰 | `currentDay` |
| 常量 | 全大写+下划线 | `WEB_SERVICE_KEY` |
| 数据库表名 | 小写+下划线 | `poi`, `travel_route` |
| 数据库字段名 | 小写+下划线 | `entrance_lat`, `order_index` |

### 代码风格

1. **Controller层**：只负责接收请求和返回响应，不包含业务逻辑
   ```java
   @RestController
   @RequestMapping("/api/poi")
   public class POIController {
       @Autowired
       private POIService poiService;
       
       @GetMapping("/{id}")
       public ResponseEntity<POIDTO> getPOIById(@PathVariable Long id) {
           return ResponseEntity.ok(poiService.getPOIById(id));
       }
   }
   ```

2. **Service层**：包含核心业务逻辑，使用 `@Service` 注解
   ```java
   @Service
   public class POIService {
       @Autowired
       private POIRepository poiRepository;
       
       public POIDTO getPOIById(Long id) {
           POI poi = poiRepository.findById(id)
               .orElseThrow(() -> new ResourceNotFoundException("POI not found"));
           return convertToDTO(poi);
       }
   }
   ```

3. **DTO模式**：避免直接暴露实体类，使用DTO进行数据传输
   ```java
   @Data
   public class POIDTO {
       private Long id;
       private String name;
       private Double latitude;
       private Double longitude;
       private String notes;
       private String description;
   }
   ```

4. **异常处理**：统一异常处理，返回标准化错误响应
   ```java
   @ControllerAdvice
   public class GlobalExceptionHandler {
       @ExceptionHandler(ResourceNotFoundException.class)
       public ResponseEntity<ApiResponse> handleResourceNotFoundException(ResourceNotFoundException e) {
           return ResponseEntity.status(HttpStatus.NOT_FOUND)
               .body(ApiResponse.error(e.getMessage()));
       }
   }
   ```

5. **安全注解**：使用 `@PreAuthorize` 进行权限控制
   ```java
   @RestController
   @RequestMapping("/api/journals")
   public class JournalController {
       @PostMapping
       @PreAuthorize("isAuthenticated()")
       public ResponseEntity<TravelJournalDTO> createJournal(@RequestBody JournalCreateRequest request) {
           // ...
       }
   }
   ```

---

## 四、核心功能实现指南

### 1. 用户认证

**认证流程**：
```
用户注册 → 密码BCrypt加密存储 → 用户登录 → 返回JWT Token → 后续请求携带Token
```

**关键代码**：
```java
@Service
public class AuthService {
    public String login(LoginRequest request) {
        User user = userRepository.findByEmail(request.getEmail())
            .orElseThrow(() -> new BusinessException("用户不存在"));
        
        if (!passwordEncoder.matches(request.getPassword(), user.getPassword())) {
            throw new BusinessException("密码错误");
        }
        
        return jwtUtil.generateToken(user.getId(), user.getEmail());
    }
}

@Component
public class JwtUtil {
    public String generateToken(Long userId, String email) {
        return Jwts.builder()
            .subject(String.valueOf(userId))
            .claim("email", email)
            .expiration(Date.from(Instant.now().plusHours(24)))
            .signWith(key, Jwts.SIG.HS256)
            .compact();
    }
}
```

### 2. AI路线生成

**功能说明**：用户通过自然语言描述需求，后端调用AI生成结构化路线

**API接口**：`POST /api/routes/ai/generate`

**请求体**：
```json
{
  "prompt": "帮我规划一条北京三日游路线，包含故宫、颐和园、八达岭长城"
}
```

**响应体**：
```json
{
  "message": "已为您生成北京三日游路线",
  "route": {
    "name": "北京三日游",
    "pois": [
      {"name": "故宫", "latitude": 39.9163, "longitude": 116.3972},
      {"name": "颐和园", "latitude": 39.9994, "longitude": 116.2762},
      {"name": "八达岭长城", "latitude": 40.3516, "longitude": 116.0235}
    ]
  }
}
```

**实现要点**：
- 调用AI API（如OpenAI、文心一言等）
- 解析AI返回的JSON格式路线数据
- 创建路线和POI记录

### 3. 路线规划

**核心流程**：
1. 接收前端请求（天数、交通方式、POI列表）
2. 调用高德API获取路线数据
3. 解析路线polyline、距离、时间
4. 保存路线到数据库
5. 返回路线规划结果

**RoutePlanningService 核心代码**：
```java
@Service
public class RoutePlanningService {
    @Autowired
    private GaodeService gaodeService;
    
    @Autowired
    private TravelRouteRepository routeRepository;
    
    public RoutePlanDTO planRoute(int dayNumber, String preference, List<Long> poiIds) {
        List<POI> pois = getPOIsByIds(poiIds);
        
        Map<String, Object> gaodeResult = gaodeService.calculateRoute(
            pois, preference, dayNumber
        );
        
        RoutePlanDTO route = parseGaodeResult(gaodeResult, pois, preference);
        
        saveRoute(route, dayNumber);
        
        return route;
    }
}
```

### 4. 路线状态管理

**状态流转**：
```
draft → edit → confirmed → traveling → finished
```

**状态变更API**：
- `POST /api/routes/{id}/confirm` - 确认保存
- `POST /api/routes/{id}/start` - 开始行程
- `POST /api/routes/{id}/finish` - 结束行程（自动创建游记草稿）

**关键逻辑**：
```java
public TravelRoute finishRoute(Long routeId) {
    TravelRoute route = routeRepository.findById(routeId)
        .orElseThrow(() -> new ResourceNotFoundException("路线不存在"));
    
    route.setStatus("finished");
    route.setEndDate(LocalDate.now());
    routeRepository.save(route);
    
    createJournalDraft(route);
    
    return route;
}
```

### 5. 游记管理

**游记创建**：
- 行程结束时自动创建草稿
- 用户可手动创建

**游记编辑**：
- 标题、正文编辑
- 图片上传（支持批量）
- Pin点详情编辑（每点最多3张图、200字描述）

**图片上传**：
```java
@PostMapping("/{id}/images")
public ResponseEntity<JournalImageDTO> uploadImage(
    @PathVariable Long id,
    @RequestParam("file") MultipartFile file,
    @RequestParam(value = "poiId", required = false) Long poiId
) {
    TravelJournal journal = journalRepository.findById(id)
        .orElseThrow(() -> new ResourceNotFoundException("游记不存在"));
    
    String imageUrl = imageUtil.upload(file);
    
    JournalImage image = new JournalImage();
    image.setJournal(journal);
    image.setPoiId(poiId);
    image.setImageUrl(imageUrl);
    journalImageRepository.save(image);
    
    return ResponseEntity.ok(convertToDTO(image));
}
```

**自动保存草稿**：
- 前端每30秒调用一次更新接口
- 后端保存到数据库

### 6. 社区互动

**互动类型**：
- 点赞：`POST /api/journals/{id}/like`
- 收藏：`POST /api/journals/{id}/collect`
- 复制路线：`POST /api/journals/{id}/copy-route`
- 收藏Pin点：`POST /api/poi/collect/{id}`

**实现要点**：
```java
public void likeJournal(Long journalId, Long userId) {
    TravelJournal journal = journalRepository.findById(journalId)
        .orElseThrow(() -> new ResourceNotFoundException("游记不存在"));
    
    if (interactionRepository.existsByUserIdAndTargetIdAndInteractionType(
        userId, journalId, "like")) {
        throw new BusinessException("已点赞");
    }
    
    Interaction interaction = new Interaction();
    interaction.setUserId(userId);
    interaction.setTargetType("journal");
    interaction.setTargetId(journalId);
    interaction.setInteractionType("like");
    interactionRepository.save(interaction);
    
    journal.setLikeCount(journal.getLikeCount() + 1);
    journalRepository.save(journal);
}
```

### 7. 摄影师系统（预留）

**数据模型**：
```java
@Entity
@Data
@Table(name = "photographer")
public class Photographer {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @OneToOne
    @JoinColumn(name = "user_id")
    private User user;
    
    private String bio;
    private String specialty;
    private String serviceAreas;
    private String portfolioUrls;
    private String status = "pending";
}
```

**预留接口**：
- `GET /api/photographers` - 获取摄影师列表
- `POST /api/photographers/apply` - 申请摄影师认证
- `POST /api/routes/{id}/photographer` - 为路线添加摄影师

### 8. 皮肤系统（预留）

**数据模型**：
```java
@Entity
@Data
@Table(name = "skin")
public class Skin {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    private String name;
    private String mainColor;
    private String secondaryColor;
    private String iconPack;
    private Boolean isDefault = false;
}
```

**预留接口**：
- `GET /api/skins` - 获取皮肤列表
- `POST /api/skins/{id}` - 切换皮肤

### 9. 关注系统

**功能说明**：用户可单向关注其他用户，支持关注列表和粉丝列表查询

**数据模型**：
```java
@Entity
@Data
@Table(name = "follow")
public class Follow {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    @JoinColumn(name = "follower_id", nullable = false)
    private User follower;
    
    @ManyToOne
    @JoinColumn(name = "following_id", nullable = false)
    private User following;
    
    private LocalDateTime createdAt;
}
```

**核心逻辑**：
```java
@Service
public class FollowService {
    public void followUser(Long followerId, Long followingId) {
        if (followerId.equals(followingId)) {
            throw new BusinessException("不能关注自己");
        }
        if (followRepository.existsByFollowerIdAndFollowingId(followerId, followingId)) {
            throw new BusinessException("已关注该用户");
        }
        Follow follow = new Follow();
        follow.setFollowerId(followerId);
        follow.setFollowingId(followingId);
        followRepository.save(follow);
    }
    
    public void unfollowUser(Long followerId, Long followingId) {
        followRepository.deleteByFollowerIdAndFollowingId(followerId, followingId);
    }
}
```

### 10. 积分系统

**功能说明**：用户通过签到、完成行程、游记被点赞等方式获取积分，可用于商城兑换

**积分获取规则**：
- 每日签到：+5 积分
- 完成行程：+20 积分
- 游记被点赞：+2 积分/次
- 游记被收藏：+5 积分/次

**数据模型**：
```java
@Entity
@Data
@Table(name = "point_transaction")
public class PointTransaction {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private User user;
    
    private Integer amount;
    private String reason;
    private Long relatedId;
    private Integer balanceAfter;
    private LocalDateTime createdAt;
}
```

**核心逻辑**：
```java
@Service
public class PointService {
    @Autowired
    private UserRepository userRepository;
    @Autowired
    private PointTransactionRepository transactionRepository;
    
    public void addPoints(Long userId, int amount, String reason, Long relatedId) {
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));
        
        int newBalance = user.getPoints() + amount;
        user.setPoints(newBalance);
        userRepository.save(user);
        
        PointTransaction tx = new PointTransaction();
        tx.setUserId(userId);
        tx.setAmount(amount);
        tx.setReason(reason);
        tx.setRelatedId(relatedId);
        tx.setBalanceAfter(newBalance);
        transactionRepository.save(tx);
    }
    
    public boolean exchangePoints(Long userId, int cost, String item) {
        User user = userRepository.findById(userId)
            .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));
        
        if (user.getPoints() < cost) {
            throw new BusinessException("积分不足");
        }
        
        addPoints(userId, -cost, "商城兑换", null);
        return true;
    }
}
```

### 11. 浏览足迹

**功能说明**：自动记录用户浏览的游记、POI、路线，支持足迹回溯和删除

**核心逻辑**：
```java
@Service
public class BrowseHistoryService {
    public void recordBrowse(Long userId, String targetType, Long targetId) {
        UserBrowseHistory history = new UserBrowseHistory();
        history.setUserId(userId);
        history.setTargetType(targetType);
        history.setTargetId(targetId);
        history.setBrowsedAt(LocalDateTime.now());
        historyRepository.save(history);
    }
    
    public List<BrowseHistoryDTO> getBrowseHistory(Long userId, int page, int size) {
        Pageable pageable = PageRequest.of(page, size, Sort.by("browsed_at").descending());
        return historyRepository.findByUserIdOrderByBrowsedAtDesc(userId, pageable)
            .getContent()
            .stream()
            .map(this::convertToDTO)
            .toList();
    }
}
```

---

## 五、数据模型设计

### 5.1 用户表（user）

| 字段名 | 类型 | 约束 | 说明 |
|--------|------|------|------|
| id | BIGINT | PRIMARY KEY AUTO_INCREMENT | 用户ID |
| nickname | VARCHAR(50) | NOT NULL | 昵称 |
| avatar | VARCHAR(255) | | 头像URL |
| email | VARCHAR(100) | UNIQUE | 邮箱 |
| phone | VARCHAR(20) | UNIQUE | 手机号 |
| password | VARCHAR(255) | NOT NULL | 密码（BCrypt加密） |
| points | INT | DEFAULT 0 | 用户积分 |
| language | VARCHAR(10) | DEFAULT 'zh' | 界面语言（zh/en/ja） |
| is_photographer | BOOLEAN | DEFAULT false | 是否摄影师 |
| photographer_status | VARCHAR(20) | DEFAULT 'pending' | 摄影师审核状态 |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | 创建时间 |
| updated_at | TIMESTAMP | | 更新时间 |

### 5.2 路线表（travel_route）

| 字段名 | 类型 | 约束 | 说明 |
|--------|------|------|------|
| id | BIGINT | PRIMARY KEY AUTO_INCREMENT | 路线ID |
| user_id | BIGINT | FOREIGN KEY | 创建者ID |
| name | VARCHAR(100) | NOT NULL | 路线名称 |
| description | VARCHAR(500) | | 路线描述 |
| status | VARCHAR(20) | DEFAULT 'draft' | 状态 |
| start_date | DATE | | 开始日期 |
| end_date | DATE | | 结束日期 |
| total_distance | INT | | 总距离（米） |
| total_duration | INT | | 总时长（秒） |
| photographer_id | BIGINT | FOREIGN KEY | 关联摄影师ID |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | 创建时间 |
| updated_at | TIMESTAMP | | 更新时间 |

### 5.3 点位表（poi）

| 字段名 | 类型 | 约束 | 说明 |
|--------|------|------|------|
| id | BIGINT | PRIMARY KEY AUTO_INCREMENT | 点位ID |
| route_id | BIGINT | FOREIGN KEY | 所属路线ID |
| name | VARCHAR(100) | NOT NULL | 点位名称 |
| latitude | DOUBLE | NOT NULL | 纬度 |
| longitude | DOUBLE | NOT NULL | 经度 |
| address | VARCHAR(200) | | 地址 |
| day_number | INT | DEFAULT 1 | 所属天数 |
| order_index | INT | DEFAULT 0 | 排序索引 |
| color | VARCHAR(20) | DEFAULT '#8b2252' | 颜色 |
| entrance_lat | DOUBLE | | 入口纬度 |
| entrance_lng | DOUBLE | | 入口经度 |
| notes | VARCHAR(2000) | | 备注 |
| description | VARCHAR(200) | | 游记描述（200字以内） |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | 创建时间 |

### 5.4 路线段表（route_segment）

| 字段名 | 类型 | 约束 | 说明 |
|--------|------|------|------|
| id | BIGINT | PRIMARY KEY AUTO_INCREMENT | 路线段ID |
| route_id | BIGINT | FOREIGN KEY | 所属路线ID |
| from_poi_id | BIGINT | NOT NULL | 起点点位ID |
| to_poi_id | BIGINT | NOT NULL | 终点点位ID |
| distance | INT | | 距离（米） |
| duration | INT | | 时长（秒） |
| polyline | VARCHAR(50000) | | 路线polyline |
| transport_mode | VARCHAR(20) | | 交通方式 |

### 5.5 游记表（travel_journal）

| 字段名 | 类型 | 约束 | 说明 |
|--------|------|------|------|
| id | BIGINT | PRIMARY KEY AUTO_INCREMENT | 游记ID |
| route_id | BIGINT | FOREIGN KEY | 关联路线ID |
| user_id | BIGINT | FOREIGN KEY | 作者ID |
| title | VARCHAR(100) | NOT NULL | 标题 |
| content | TEXT | | 正文内容 |
| is_public | BOOLEAN | DEFAULT true | 是否公开 |
| tags | VARCHAR(500) | | 标签（逗号分隔） |
| like_count | INT | DEFAULT 0 | 点赞数 |
| collect_count | INT | DEFAULT 0 | 收藏数 |
| status | VARCHAR(20) | DEFAULT 'draft' | 状态 |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | 创建时间 |
| updated_at | TIMESTAMP | | 更新时间 |

### 5.6 游记图片表（journal_image）

| 字段名 | 类型 | 约束 | 说明 |
|--------|------|------|------|
| id | BIGINT | PRIMARY KEY AUTO_INCREMENT | 图片ID |
| journal_id | BIGINT | FOREIGN KEY | 所属游记ID |
| poi_id | BIGINT | FOREIGN KEY | 关联点位ID |
| image_url | VARCHAR(255) | NOT NULL | 图片URL |
| description | VARCHAR(200) | | 图片描述 |
| order_index | INT | DEFAULT 0 | 排序索引 |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | 创建时间 |

### 5.7 互动表（interaction）

| 字段名 | 类型 | 约束 | 说明 |
|--------|------|------|------|
| id | BIGINT | PRIMARY KEY AUTO_INCREMENT | 互动ID |
| user_id | BIGINT | FOREIGN KEY | 用户ID |
| target_type | VARCHAR(20) | NOT NULL | 目标类型：journal/poi |
| target_id | BIGINT | NOT NULL | 目标ID |
| interaction_type | VARCHAR(20) | NOT NULL | 互动类型：like/collect |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | 创建时间 |

### 5.8 关注表（follow）

**说明**：单向关注关系，用户A关注用户B

| 字段名 | 类型 | 约束 | 说明 |
|--------|------|------|------|
| id | BIGINT | PRIMARY KEY AUTO_INCREMENT | 关注ID |
| follower_id | BIGINT | FOREIGN KEY, NOT NULL | 关注者用户ID |
| following_id | BIGINT | FOREIGN KEY, NOT NULL | 被关注者用户ID |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | 关注时间 |

**索引**：`UNIQUE(follower_id, following_id)` 防止重复关注

### 5.9 积分变动记录表（point_transaction）

**说明**：记录每次积分变动，用于商城兑换和积分来源追溯

| 字段名 | 类型 | 约束 | 说明 |
|--------|------|------|------|
| id | BIGINT | PRIMARY KEY AUTO_INCREMENT | 变动记录ID |
| user_id | BIGINT | FOREIGN KEY, NOT NULL | 用户ID |
| amount | INT | NOT NULL | 变动积分（正数增加，负数减少） |
| reason | VARCHAR(50) | NOT NULL | 变动原因：签到/完成行程/游记被点赞/商城兑换/管理员调整 |
| related_id | BIGINT | | 关联业务ID（如游记ID、路线ID等） |
| balance_after | INT | NOT NULL | 变动后积分余额 |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | 变动时间 |

### 5.10 浏览足迹表（user_browse_history）

**说明**：记录用户的浏览历史，支持足迹回溯

| 字段名 | 类型 | 约束 | 说明 |
|--------|------|------|------|
| id | BIGINT | PRIMARY KEY AUTO_INCREMENT | 足迹ID |
| user_id | BIGINT | FOREIGN KEY, NOT NULL | 用户ID |
| target_type | VARCHAR(20) | NOT NULL | 目标类型：journal/poi/route |
| target_id | BIGINT | NOT NULL | 目标ID |
| browsed_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | 浏览时间 |

**索引**：`INDEX(user_id, browsed_at)` 按时间排序查询足迹

### 5.11 收藏游记表（user_journal_collect）

**说明**：用户收藏的游记记录

| 字段名 | 类型 | 约束 | 说明 |
|--------|------|------|------|
| id | BIGINT | PRIMARY KEY AUTO_INCREMENT | 收藏ID |
| user_id | BIGINT | FOREIGN KEY, NOT NULL | 用户ID |
| journal_id | BIGINT | FOREIGN KEY, NOT NULL | 游记ID |
| collected_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | 收藏时间 |

**索引**：`UNIQUE(user_id, journal_id)` 防止重复收藏

---

## 六、API 接口设计

### 6.1 用户认证接口

| 接口 | 方法 | 说明 | 权限 |
|------|------|------|------|
| `/api/auth/register` | POST | 用户注册 | 公开 |
| `/api/auth/login` | POST | 用户登录 | 公开 |
| `/api/auth/profile` | GET | 获取用户信息 | 登录 |
| `/api/auth/profile` | PUT | 更新用户信息 | 登录 |

**注册请求体**：
```json
{
  "email": "user@example.com",
  "password": "password123",
  "nickname": "用户名"
}
```

**登录请求体**：
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**登录响应体**：
```json
{
  "code": 200,
  "message": "登录成功",
  "data": {
    "token": "jwt_token_here",
    "user": {
      "id": 1,
      "nickname": "用户名",
      "email": "user@example.com"
    }
  }
}
```

### 6.2 路线接口

| 接口 | 方法 | 说明 | 权限 |
|------|------|------|------|
| `/api/routes` | POST | 创建路线 | 登录 |
| `/api/routes` | GET | 获取用户路线列表 | 登录 |
| `/api/routes/{id}` | GET | 获取路线详情 | 登录 |
| `/api/routes/{id}` | PUT | 更新路线 | 登录 |
| `/api/routes/{id}` | DELETE | 删除路线 | 登录 |
| `/api/routes/{id}/confirm` | POST | 确认保存路线 | 登录 |
| `/api/routes/{id}/start` | POST | 开始行程 | 登录 |
| `/api/routes/{id}/finish` | POST | 结束行程（自动创建游记草稿） | 登录 |
| `/api/routes/{id}/share` | POST | 生成分享链接 | 登录 |
| `/api/routes/ai/generate` | POST | AI生成路线 | 登录 |

**AI生成路线请求体**：
```json
{
  "prompt": "帮我规划一条北京三日游路线"
}
```

**AI生成路线响应体**：
```json
{
  "code": 200,
  "message": "路线生成成功",
  "data": {
    "message": "已为您生成北京三日游路线",
    "route": {
      "id": 1,
      "name": "北京三日游",
      "pois": [...]
    }
  }
}
```

### 6.3 POI接口

| 接口 | 方法 | 说明 | 权限 |
|------|------|------|------|
| `/api/poi` | POST | 添加点位 | 登录 |
| `/api/poi/{id}` | PUT | 更新点位 | 登录 |
| `/api/poi/{id}` | DELETE | 删除点位 | 登录 |
| `/api/poi/{id}/notes` | PATCH | 更新点位备注 | 登录 |
| `/api/poi/{id}/description` | PATCH | 更新点位游记描述 | 登录 |
| `/api/poi/collect/{id}` | POST | 收藏点位 | 登录 |
| `/api/poi/collect/{id}` | DELETE | 取消收藏点位 | 登录 |

### 6.4 游记接口

| 接口 | 方法 | 说明 | 权限 |
|------|------|------|------|
| `/api/journals` | POST | 创建游记 | 登录 |
| `/api/journals` | GET | 获取游记列表（社区） | 公开 |
| `/api/journals/{id}` | GET | 获取游记详情 | 公开 |
| `/api/journals/{id}` | PUT | 更新游记 | 登录 |
| `/api/journals/{id}` | DELETE | 删除游记 | 登录 |
| `/api/journals/{id}/publish` | POST | 发布游记 | 登录 |
| `/api/journals/{id}/like` | POST | 点赞游记 | 登录 |
| `/api/journals/{id}/collect` | POST | 收藏游记 | 登录 |
| `/api/journals/{id}/copy-route` | POST | 复制路线 | 登录 |

**创建游记请求体**：
```json
{
  "routeId": 1,
  "title": "我的北京之旅",
  "content": "这次旅行非常难忘...",
  "tags": ["北京", "旅行", "自由行"],
  "isPublic": true
}
```

### 6.5 图片上传接口

| 接口 | 方法 | 说明 | 权限 |
|------|------|------|------|
| `/api/journals/{id}/images` | POST | 上传游记图片 | 登录 |
| `/api/journals/{id}/images/{imageId}` | DELETE | 删除游记图片 | 登录 |

**上传请求**：`multipart/form-data`
- `file`: 图片文件
- `poiId`: 可选，关联点位ID

### 6.6 摄影师接口（预留）

| 接口 | 方法 | 说明 | 权限 |
|------|------|------|------|
| `/api/photographers` | GET | 获取摄影师列表 | 公开 |
| `/api/photographers/{id}` | GET | 获取摄影师详情 | 公开 |
| `/api/photographers/apply` | POST | 申请摄影师认证 | 登录 |
| `/api/routes/{id}/photographer` | POST | 为路线添加摄影师 | 登录 |

### 6.7 皮肤接口（预留）

| 接口 | 方法 | 说明 | 权限 |
|------|------|------|------|
| `/api/skins` | GET | 获取皮肤列表 | 公开 |
| `/api/skins/{id}` | POST | 切换皮肤 | 登录 |

### 6.8 关注接口

| 接口 | 方法 | 说明 | 权限 |
|------|------|------|------|
| `/api/follows/{userId}` | POST | 关注用户 | 登录 |
| `/api/follows/{userId}` | DELETE | 取消关注 | 登录 |
| `/api/follows/following` | GET | 获取关注列表 | 登录 |
| `/api/follows/followers` | GET | 获取粉丝列表 | 登录 |
| `/api/follows/check/{userId}` | GET | 检查是否已关注 | 登录 |

### 6.9 积分接口

| 接口 | 方法 | 说明 | 权限 |
|------|------|------|------|
| `/api/points` | GET | 获取当前积分 | 登录 |
| `/api/points/transactions` | GET | 获取积分变动记录 | 登录 |
| `/api/points/exchange` | POST | 积分兑换（商城） | 登录 |
| `/api/points/checkin` | POST | 每日签到获取积分 | 登录 |

### 6.10 浏览足迹接口

| 接口 | 方法 | 说明 | 权限 |
|------|------|------|------|
| `/api/browse/history` | GET | 获取浏览足迹列表 | 登录 |
| `/api/browse/record` | POST | 记录浏览足迹 | 登录 |
| `/api/browse/history/{id}` | DELETE | 删除单条足迹 | 登录 |
| `/api/browse/history` | DELETE | 清空所有足迹 | 登录 |

### 6.11 用户收藏游记接口

| 接口 | 方法 | 说明 | 权限 |
|------|------|------|------|
| `/api/users/collects` | GET | 获取收藏游记列表 | 登录 |
| `/api/users/collects/{journalId}` | POST | 收藏游记 | 登录 |
| `/api/users/collects/{journalId}` | DELETE | 取消收藏游记 | 登录 |
| `/api/users/collects/check/{journalId}` | GET | 检查是否已收藏 | 登录 |

---

## 七、安全配置

### JWT认证流程

```
1. 用户登录 → 后端验证 → 返回JWT Token
2. 前端存储Token（localStorage）
3. 后续请求在Header中携带：Authorization: Bearer {token}
4. 后端过滤器验证Token → 提取用户ID → 设置SecurityContext
5. Controller使用@PreAuthorize("isAuthenticated()")控制访问
```

### 安全配置要点

```java
@Configuration
@EnableWebSecurity
public class SecurityConfig {
    @Autowired
    private JwtAuthenticationFilter jwtAuthenticationFilter;
    
    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .csrf(csrf -> csrf.disable())
            .sessionManagement(session -> session.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
            .authorizeHttpRequests(auth -> auth
                .requestMatchers("/api/auth/**", "/api/journals", "/api/journals/{id}").permitAll()
                .requestMatchers("/api/photographers").permitAll()
                .requestMatchers("/api/skins").permitAll()
                .requestMatchers("/api/follows/**", "/api/points/**", "/api/browse/**", "/api/users/collects/**").authenticated()
                .anyRequest().authenticated()
            )
            .addFilterBefore(jwtAuthenticationFilter, UsernamePasswordAuthenticationFilter.class);
        
        return http.build();
    }
}
```

---

## 八、AI 辅助开发提示

### 向 AI 提问的最佳实践

1. **明确需求**：描述清楚要实现的功能，包含输入输出
2. **提供上下文**：粘贴相关代码（实体类、现有服务类）
3. **指定技术栈**：明确使用 Spring Boot 3.x + Java 21
4. **分步请求**：复杂功能拆分成多个小问题
5. **要求注解**：提醒AI添加必要的Spring注解（@RestController, @Service等）
6. **安全要求**：提醒AI添加适当的权限控制和异常处理

### 常见 AI 辅助场景

| 场景 | 提示词示例 |
|------|-----------|
| 用户认证 | "帮我写一个完整的用户认证模块，包含注册、登录、JWT Token生成、Spring Security配置" |
| AI路线生成 | "帮我写一个 AI生成路线的接口，接收用户自然语言输入，调用外部AI API，返回结构化路线数据" |
| 路线规划 | "帮我写一个 RoutePlanningService，包含调用高德API规划驾车/步行路线、解析polyline、保存路线到数据库" |
| 游记管理 | "帮我写一个完整的游记管理模块，包含创建、编辑、发布、图片上传、草稿保存功能" |
| 社区互动 | "帮我写一个互动功能模块，包含点赞、收藏、复制路线、收藏Pin点的接口和业务逻辑" |
| 异常处理 | "帮我写一个 GlobalExceptionHandler，统一处理异常并返回标准化JSON错误响应" |
| JWT过滤器 | "帮我写一个 JwtAuthenticationFilter，验证Token并设置SecurityContext" |
| 图片上传 | "帮我写一个图片上传服务，包含文件压缩、存储、返回URL" |

---

## 九、开发环境配置

### IDE配置

推荐使用 **IntelliJ IDEA**：
1. 安装 Lombok 插件
2. 配置 Java 21 SDK
3. 启用 Spring Boot 插件
4. 安装 JPA Buddy 插件

### 运行配置

**开发环境**（H2数据库）：
```bash
mvn spring-boot:run
```

**生产环境**（PostgreSQL）：
```bash
mvn clean package
java -jar target/travel-planner-1.0.0.jar --spring.profiles.active=prod
```

### 配置文件

**application.properties**（开发）：
```properties
spring.datasource.url=jdbc:h2:mem:travel_planner
spring.datasource.username=sa
spring.datasource.password=
spring.h2.console.enabled=true

gaode.web-service-key=你的Web服务Key
gaode.web-key=你的Web端Key

jwt.secret=your_jwt_secret_key_here
jwt.expiration=86400000
```

**application-prod.properties**（生产）：
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/travel_planner
spring.datasource.username=postgres
spring.datasource.password=your_password

spring.jpa.hibernate.ddl-auto=update
```

---

## 十、注意事项

1. **高德API Key安全**：不要将API Key硬编码在代码中，使用环境变量或配置中心
2. **密码安全**：使用BCrypt加密存储密码，禁止明文存储
3. **JWT安全**：Token过期时间设置合理，使用强密钥
4. **CORS配置**：确保配置正确的跨域规则，允许前端域名访问
5. **数据校验**：使用 `@Valid` 注解进行请求参数校验
6. **日志记录**：关键操作添加日志，便于排查问题
7. **异常处理**：所有外部API调用（高德、AI）添加异常捕获
8. **性能优化**：路线规划可能耗时较长，考虑使用异步处理或缓存
9. **API限流**：考虑对高德API调用和AI API调用添加限流
10. **文件上传**：限制文件大小和类型，防止恶意文件上传
11. **权限控制**：使用Spring Security进行细粒度权限控制
12. **单元测试**：核心业务逻辑编写单元测试，确保代码质量

---

## 十一、开发路线图

### 第1周：基础架构搭建

| 任务 | 说明 |
|------|------|
| 环境搭建 | Spring Boot项目初始化、依赖配置 |
| 数据库设计 | 设计数据库表结构、实体类（含关注、积分、足迹表） |
| 用户认证 | JWT认证、注册登录接口 |
| 安全配置 | Spring Security配置、权限控制 |
| 用户扩展 | 积分、语言字段，关注/积分/足迹实体类 |

### 第2周：路线规划核心

| 任务 | 说明 |
|------|------|
| AI路线生成 | AI接口集成、路线解析 |
| POI管理 | POI增删改查、入口坐标获取 |
| 路线规划 | 高德API集成、路线可视化数据 |
| 状态管理 | 路线状态流转、确认/开始/结束 |
| 首页聚合 | 按状态分组查询路线（已结束/编辑中/进行中） |

### 第3周：游记编辑

| 任务 | 说明 |
|------|------|
| 游记创建 | 自动创建草稿、手动创建 |
| 游记编辑 | 文字编辑、图片上传、Pin点详情 |
| 草稿保存 | 自动保存机制 |
| 游记发布 | 发布功能、状态管理 |
| 浏览足迹 | 记录浏览历史、足迹回溯 |

### 第4周：社区功能

| 任务 | 说明 |
|------|------|
| 社区浏览 | 游记列表、瀑布流数据 |
| 互动功能 | 点赞、收藏、复制路线、收藏Pin点 |
| 关注系统 | 关注/取关、关注列表、粉丝列表 |
| 积分系统 | 签到、积分获取、积分兑换 |
| 个人中心 | 用户主页、收藏列表、足迹管理 |
| 测试优化 | Bug修复、性能优化、接口文档 |