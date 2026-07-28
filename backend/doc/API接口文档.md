# 辙旅行迹（ZheJi）后端 API 接口文档

> **版本**: v1.0  
> **Base URL**: `http://localhost:8080/api`  
> **协议**: HTTPS（生产环境）  
> **数据格式**: JSON  
> **字符编码**: UTF-8  

---

## 目录

1. [通用说明](#1-通用说明)
2. [认证模块（Auth）](#2-认证模块auth)
3. [路线管理模块（Routes）](#3-路线管理模块routes)
4. [游记管理模块（Journals）](#4-游记管理模块journals)
5. [关注系统模块（Follows）](#5-关注系统模块follows)
6. [互动系统模块（Interactions）](#6-互动系统模块interactions)
7. [积分系统模块（Points）](#7-积分系统模块points)
8. [浏览足迹模块（Browse）](#8-浏览足迹模块browse)
9. [景点模块（Attractions）](#9-景点模块attractions)
10. [POI 模块](#10-poi-模块)
11. [内容导入模块（Content Import）](#11-内容导入模块content-import)
12. [错误码说明](#12-错误码说明)

---

## 1. 通用说明

### 1.1 统一响应格式

所有接口均返回以下 JSON 结构：

```json
{
  "code": 200,
  "message": "success",
  "data": { ... }
}
```

| 字段 | 类型 | 说明 |
|------|------|------|
| `code` | Integer | 响应状态码，200 表示成功 |
| `message` | String | 响应描述信息 |
| `data` | Object/Array | 业务数据，具体结构见各接口说明 |

### 1.2 认证方式

需要认证的接口必须在请求头中携带 JWT Token：

```
Authorization: Bearer <token>
```

Token 通过 `POST /api/auth/login` 接口获取，有效期 24 小时。

### 1.3 分页说明

分页接口统一使用以下参数：

| 参数 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| `page` | Integer | 0 | 页码，从 0 开始 |
| `size` | Integer | 10 | 每页条数 |

分页响应格式：

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "content": [...],
    "totalElements": 100,
    "totalPages": 10,
    "size": 10,
    "number": 0,
    "first": true,
    "last": false
  }
}
```

---

## 2. 认证模块（Auth）

**Base Path**: `/api/auth`  
**认证要求**: 无需认证（公开接口）

### 2.1 用户注册

```
POST /api/auth/register
```

**请求体** (`RegisterRequest`):

| 字段 | 类型 | 必填 | 校验规则 | 说明 |
|------|------|------|----------|------|
| `nickname` | String | 是 | 2-20字符 | 用户昵称 |
| `email` | String | 是 | 邮箱格式 | 邮箱地址（登录账号） |
| `password` | String | 是 | 6-20字符 | 密码 |
| `phone` | String | 否 | 手机号格式 | 手机号码 |
| `language` | String | 否 | 默认 "zh" | 语言偏好，"zh" 或 "en" |

**请求示例**:

```json
{
  "nickname": "旅行者小明",
  "email": "xiaoming@example.com",
  "password": "password123",
  "phone": "13800138000",
  "language": "zh"
}
```

**响应示例** (`UserDTO`):

```json
{
  "code": 200,
  "message": "注册成功",
  "data": {
    "id": 6,
    "nickname": "旅行者小明",
    "avatar": null,
    "email": "xiaoming@example.com",
    "phone": "13800138000",
    "points": 0,
    "language": "zh",
    "isPhotographer": false,
    "photographerStatus": "pending",
    "createdAt": "2026-07-27T10:00:00"
  }
}
```

---

### 2.2 用户登录

```
POST /api/auth/login
```

**请求体** (`LoginRequest`):

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `email` | String | 是 | 邮箱地址 |
| `password` | String | 是 | 密码 |

**请求示例**:

```json
{
  "email": "userA@test.com",
  "password": "password123"
}
```

**响应示例**:

```json
{
  "code": 200,
  "message": "登录成功",
  "data": {
    "token": "eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiIxIiwiZW1haWwiOiJ1c2VyQUB0ZXN0LmNvbSIsImlhdCI6MTc4NTA3MDI1NSwiZXhwIjoxNzg1MTU2NjU1fQ.xxx",
    "user": {
      "id": 1,
      "nickname": "辙迹用户A",
      "avatar": "https://example.com/avatar1.jpg",
      "email": "userA@test.com",
      "phone": "13800000001",
      "points": 150,
      "language": "zh",
      "isPhotographer": false,
      "photographerStatus": "pending",
      "createdAt": "2026-07-01T10:00:00"
    }
  }
}
```

> **注意**: 前端需将 `token` 存储在本地（如 localStorage），后续所有需要认证的请求均需在 Header 中携带 `Authorization: Bearer <token>`。

---

### 2.3 获取当前用户资料

```
GET /api/auth/profile
```

**认证**: 需要  
**请求参数**: 无（从 Token 中获取用户 ID）

**响应示例** (`UserDTO`):

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "nickname": "辙迹用户A",
    "avatar": "https://example.com/avatar1.jpg",
    "email": "userA@test.com",
    "phone": "13800000001",
    "points": 150,
    "language": "zh",
    "isPhotographer": false,
    "photographerStatus": "pending",
    "createdAt": "2026-07-01T10:00:00"
  }
}
```

---

## 3. 路线管理模块（Routes）

**Base Path**: `/api/routes`  
**认证要求**: 需要认证

### 3.1 创建路线

```
POST /api/routes
```

**请求体** (`RoutePlanDTO`):

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `name` | String | 是 | 路线名称 |
| `description` | String | 否 | 路线描述 |
| `startDate` | String | 否 | 开始日期，格式 `yyyy-MM-dd` |
| `endDate` | String | 否 | 结束日期，格式 `yyyy-MM-dd` |
| `pois` | Array | 否 | POI 点位列表（见 3.7 POI 数据结构） |

**请求示例**:

```json
{
  "name": "北京三日游",
  "description": "故宫、颐和园、八达岭长城",
  "startDate": "2026-08-01",
  "endDate": "2026-08-03",
  "pois": [
    {
      "name": "故宫",
      "latitude": 39.9163,
      "longitude": 116.3972,
      "address": "北京市东城区景山前街4号",
      "dayNumber": 1,
      "orderIndex": 0,
      "notes": "建议游览3-4小时"
    }
  ]
}
```

**响应示例**:

```json
{
  "code": 200,
  "message": "创建成功",
  "data": {
    "id": 7,
    "name": "北京三日游",
    "description": "故宫、颐和园、八达岭长城",
    "status": "draft",
    "startDate": "2026-08-01",
    "endDate": "2026-08-03",
    "totalDistance": null,
    "totalDuration": null,
    "pois": [
      {
        "id": 13,
        "routeId": 7,
        "name": "故宫",
        "latitude": 39.9163,
        "longitude": 116.3972,
        "address": "北京市东城区景山前街4号",
        "dayNumber": 1,
        "orderIndex": 0,
        "color": "#8b2252",
        "entranceLat": null,
        "entranceLng": null,
        "notes": "建议游览3-4小时",
        "description": null
      }
    ]
  }
}
```

---

### 3.2 获取当前用户所有路线

```
GET /api/routes
```

**响应**: `List<RoutePlanDTO>`，按创建时间倒序排列。

---

### 3.3 获取路线详情

```
GET /api/routes/{id}
```

**路径参数**:

| 参数 | 类型 | 说明 |
|------|------|------|
| `id` | Long | 路线 ID |

**响应**: `RoutePlanDTO`，包含完整 POI 列表。

---

### 3.4 按状态获取路线

```
GET /api/routes/status/{status}
```

**路径参数**:

| 参数 | 类型 | 说明 |
|------|------|------|
| `status` | String | 路线状态 |

**状态枚举**:

| 值 | 说明 |
|----|------|
| `draft` | 草稿 |
| `edit` | 编辑中 |
| `confirmed` | 已确认 |
| `traveling` | 进行中 |
| `finished` | 已结束 |

---

### 3.5 获取首页路线概览

```
GET /api/routes/home
```

**响应**: 按状态分组的路线数据

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "traveling": [...],
    "draft": [...],
    "finished": [...]
  }
}
```

---

### 3.6 更新路线

```
PUT /api/routes/{id}
```

**请求体**: 同 3.1 创建路线的请求体格式。

---

### 3.7 删除路线

```
DELETE /api/routes/{id}
```

**响应**:

```json
{
  "code": 200,
  "message": "删除成功",
  "data": null
}
```

---

### 3.8 确认路线

```
POST /api/routes/{id}/confirm
```

将路线状态从 `edit` 变更为 `confirmed`。

---

### 3.9 开始行程

```
POST /api/routes/{id}/start
```

将路线状态从 `confirmed` 变更为 `traveling`。

---

### 3.10 结束行程

```
POST /api/routes/{id}/finish
```

将路线状态从 `traveling` 变更为 `finished`，并自动创建关联的游记草稿。

---

### 3.11 AI 路线规划

```
POST /api/routes/plan
```

**请求体** (`RoutePlanRequest`):

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `origin` | String | 是 | 起点名称 |
| `destination` | String | 是 | 终点名称 |
| `days` | Integer | 是 | 旅行天数 |
| `preferences` | String | 否 | 偏好描述（如"喜欢历史文化"） |

**响应**: 自动生成的 `RoutePlanDTO`，包含 AI 规划的 POI 列表。

---

### 3.12 POI 数据结构（RoutePlanDTO.pois）

```json
{
  "id": 1,
  "routeId": 1,
  "name": "故宫",
  "latitude": 39.9163,
  "longitude": 116.3972,
  "address": "北京市东城区景山前街4号",
  "dayNumber": 1,
  "orderIndex": 0,
  "color": "#8b2252",
  "entranceLat": null,
  "entranceLng": null,
  "notes": "建议游览3-4小时",
  "description": null
}
```

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | Long | POI ID |
| `routeId` | Long | 所属路线 ID |
| `name` | String | 地点名称 |
| `latitude` | Double | 纬度 |
| `longitude` | Double | 经度 |
| `address` | String | 地址 |
| `dayNumber` | Integer | 第几天（从 1 开始） |
| `orderIndex` | Integer | 当天排序序号（从 0 开始） |
| `color` | String | 标记颜色（默认 `#8b2252`） |
| `entranceLat` | Double | 入口纬度（可选） |
| `entranceLng` | Double | 入口经度（可选） |
| `notes` | String | 备注 |
| `description` | String | 描述 |

---

## 4. 游记管理模块（Journals）

**Base Path**: `/api/journals`  
**认证要求**: 部分接口需要认证

### 4.1 创建游记

```
POST /api/journals
```

**认证**: 需要

**请求体** (`JournalCreateRequest`):

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `title` | String | 是 | 游记标题 |
| `content` | String | 是 | 游记正文内容 |
| `routeId` | Long | 否 | 关联路线 ID |
| `tags` | String | 否 | 标签，逗号分隔（如 "北京,美食,自由行"） |
| `isPublic` | Boolean | 否 | 是否公开，默认 false |

**请求示例**:

```json
{
  "title": "成都美食之旅",
  "content": "这次成都之行让我爱上了川菜...",
  "routeId": 3,
  "tags": "成都,美食,自由行",
  "isPublic": true
}
```

**响应** (`TravelJournalDTO`):

```json
{
  "code": 200,
  "message": "创建成功",
  "data": {
    "id": 5,
    "userId": 1,
    "routeId": 3,
    "title": "成都美食之旅",
    "content": "这次成都之行让我爱上了川菜...",
    "isPublic": true,
    "tags": "成都,美食,自由行",
    "status": "draft",
    "likeCount": 0,
    "collectCount": 0,
    "images": [],
    "createdAt": "2026-07-27T10:00:00",
    "updatedAt": "2026-07-27T10:00:00"
  }
}
```

---

### 4.2 获取公开游记列表（分页）

```
GET /api/journals
```

**认证**: 不需要

**查询参数**:

| 参数 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| `page` | Integer | 0 | 页码 |
| `size` | Integer | 10 | 每页条数 |

**响应**: `Page<TravelJournalDTO>`

---

### 4.3 获取游记详情

```
GET /api/journals/{id}
```

**认证**: 不需要

**响应** (`TravelJournalDTO`):

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "userId": 1,
    "routeId": 3,
    "title": "成都美食之旅",
    "content": "这次成都之行让我爱上了川菜...",
    "isPublic": true,
    "tags": "成都,美食,自由行",
    "status": "published",
    "likeCount": 28,
    "collectCount": 15,
    "images": [
      {
        "id": 1,
        "journalId": 1,
        "poiId": 7,
        "imageUrl": "https://example.com/images/kuanzhai.jpg",
        "description": "宽窄巷子",
        "orderIndex": 0
      }
    ],
    "createdAt": "2026-07-01T10:00:00",
    "updatedAt": "2026-07-01T10:00:00"
  }
}
```

**TravelJournalDTO 字段说明**:

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | Long | 游记 ID |
| `userId` | Long | 作者用户 ID |
| `routeId` | Long | 关联路线 ID（可为 null） |
| `title` | String | 标题 |
| `content` | String | 正文内容 |
| `isPublic` | Boolean | 是否公开 |
| `tags` | String | 标签（逗号分隔） |
| `status` | String | 状态：`draft` / `published` |
| `likeCount` | Integer | 点赞数 |
| `collectCount` | Integer | 收藏数 |
| `images` | Array | 图片列表（见下方结构） |
| `createdAt` | String | 创建时间 |
| `updatedAt` | String | 更新时间 |

**图片对象结构**:

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | Long | 图片 ID |
| `journalId` | Long | 所属游记 ID |
| `poiId` | Long | 关联 POI ID（可为 null） |
| `imageUrl` | String | 图片 URL |
| `description` | String | 图片描述 |
| `orderIndex` | Integer | 排序序号 |

---

### 4.4 获取用户游记列表（分页）

```
GET /api/journals/user/{userId}
```

**认证**: 不需要

**路径参数**:

| 参数 | 类型 | 说明 |
|------|------|------|
| `userId` | Long | 用户 ID |

**查询参数**: `page`, `size`（同 4.2）

---

### 4.5 更新游记

```
PUT /api/journals/{id}
```

**认证**: 需要（仅作者可操作）

**请求体** (`JournalUpdateRequest`):

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `title` | String | 否 | 标题 |
| `content` | String | 否 | 正文内容 |
| `tags` | String | 否 | 标签 |
| `isPublic` | Boolean | 否 | 是否公开 |

---

### 4.6 删除游记

```
DELETE /api/journals/{id}
```

**认证**: 需要（仅作者可操作）

---

### 4.7 发布游记

```
POST /api/journals/{id}/publish
```

**认证**: 需要（仅作者可操作）

将游记状态从 `draft` 变更为 `published`，并关联的路线标记为官方路线（`isOfficial = true`）。

---

## 5. 关注系统模块（Follows）

**Base Path**: `/api/follows`  
**认证要求**: 部分接口需要认证

### 5.1 关注用户

```
POST /api/follows
```

**认证**: 需要

**请求体** (`FollowRequest`):

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `followingId` | Long | 是 | 被关注用户 ID |

**请求示例**:

```json
{
  "followingId": 3
}
```

**响应** (`FollowDTO`):

```json
{
  "code": 200,
  "message": "关注成功",
  "data": {
    "id": 9,
    "followerId": 1,
    "followingId": 3,
    "createdAt": "2026-07-27T10:00:00"
  }
}
```

---

### 5.2 取消关注

```
DELETE /api/follows/{followingId}
```

**认证**: 需要

**路径参数**:

| 参数 | 类型 | 说明 |
|------|------|------|
| `followingId` | Long | 被取消关注的用户 ID |

---

### 5.3 获取粉丝列表

```
GET /api/follows/followers/{userId}
```

**认证**: 不需要

**响应**: `List<FollowDTO>`

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 4,
      "followerId": 2,
      "followingId": 1,
      "createdAt": "2026-07-01T10:00:00"
    },
    {
      "id": 7,
      "followerId": 4,
      "followingId": 1,
      "createdAt": "2026-07-01T10:00:00"
    }
  ]
}
```

---

### 5.4 获取关注列表

```
GET /api/follows/following/{userId}
```

**认证**: 不需要

**响应**: `List<FollowDTO>`

---

### 5.5 检查是否已关注

```
GET /api/follows/check/{followingId}
```

**认证**: 需要

**响应**:

```json
{
  "code": 200,
  "message": "success",
  "data": true
}
```

---

### 5.6 获取关注统计

```
GET /api/follows/count/{userId}
```

**认证**: 不需要

**响应**:

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "followerCount": 2,
    "followingCount": 2
  }
}
```

---

## 6. 互动系统模块（Interactions）

**Base Path**: `/api/interactions`  
**认证要求**: 需要认证

### 6.1 点赞

```
POST /api/interactions/like
```

**请求体**:

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `targetType` | String | 是 | 目标类型：`journal` / `poi` |
| `targetId` | Long | 是 | 目标 ID |

**请求示例**:

```json
{
  "targetType": "journal",
  "targetId": 1
}
```

**响应**:

```json
{
  "code": 200,
  "message": "点赞成功",
  "data": {
    "liked": true,
    "likeCount": 29
  }
}
```

---

### 6.2 取消点赞

```
DELETE /api/interactions/like
```

**请求体**: 同 6.1

**响应**:

```json
{
  "code": 200,
  "message": "取消点赞成功",
  "data": {
    "liked": false,
    "likeCount": 28
  }
}
```

---

### 6.3 收藏

```
POST /api/interactions/collect
```

**请求体**: 同 6.1

**响应**:

```json
{
  "code": 200,
  "message": "收藏成功",
  "data": {
    "collected": true,
    "collectCount": 16
  }
}
```

---

### 6.4 取消收藏

```
DELETE /api/interactions/collect
```

**请求体**: 同 6.1

---

### 6.5 获取互动状态

```
GET /api/interactions/status?targetType={type}&targetId={id}
```

**查询参数**:

| 参数 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `targetType` | String | 是 | 目标类型：`journal` / `poi` |
| `targetId` | Long | 是 | 目标 ID |

**响应**:

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "liked": true,
    "collected": false,
    "likeCount": 28,
    "collectCount": 15
  }
}
```

---

## 7. 积分系统模块（Points）

**Base Path**: `/api/points`  
**认证要求**: 需要认证

### 7.1 获取积分余额

```
GET /api/points/balance
```

**响应**:

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "userId": 1,
    "balance": 150
  }
}
```

---

### 7.2 获取积分交易历史

```
GET /api/points/history
```

**响应**:

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "userId": 1,
      "amount": 50,
      "reason": "注册奖励",
      "relatedId": null,
      "balanceAfter": 50,
      "createdAt": "2026-07-01T10:00:00"
    },
    {
      "id": 2,
      "userId": 1,
      "amount": 20,
      "reason": "完成行程",
      "relatedId": 3,
      "balanceAfter": 70,
      "createdAt": "2026-07-03T10:00:00"
    }
  ]
}
```

**PointTransactionDTO 字段说明**:

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | Long | 交易记录 ID |
| `userId` | Long | 用户 ID |
| `amount` | Integer | 变动金额（正数为增加，负数为减少） |
| `reason` | String | 变动原因 |
| `relatedId` | Long | 关联业务 ID（如路线 ID、游记 ID） |
| `balanceAfter` | Integer | 变动后余额 |
| `createdAt` | String | 创建时间 |

---

### 7.3 积分兑换

```
POST /api/points/redeem
```

**请求体**:

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `points` | Integer | 是 | 兑换积分数 |
| `itemName` | String | 是 | 兑换物品名称 |

**请求示例**:

```json
{
  "points": 50,
  "itemName": "旅行贴纸套装"
}
```

**响应**:

```json
{
  "code": 200,
  "message": "兑换成功",
  "data": {
    "userId": 1,
    "balance": 100
  }
}
```

---

## 8. 浏览足迹模块（Browse）

**Base Path**: `/api/browse`  
**认证要求**: 需要认证

### 8.1 记录浏览

```
POST /api/browse
```

**请求体**:

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `targetType` | String | 是 | 目标类型：`journal` / `poi` / `route` |
| `targetId` | Long | 是 | 目标 ID |

**请求示例**:

```json
{
  "targetType": "journal",
  "targetId": 1
}
```

---

### 8.2 获取浏览历史

```
GET /api/browse/history
```

**响应**:

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "userId": 1,
      "targetType": "journal",
      "targetId": 2,
      "browsedAt": "2026-07-20T10:30:00"
    },
    {
      "id": 2,
      "userId": 1,
      "targetType": "journal",
      "targetId": 3,
      "browsedAt": "2026-07-21T14:20:00"
    },
    {
      "id": 3,
      "userId": 1,
      "targetType": "poi",
      "targetId": 10,
      "browsedAt": "2026-07-22T09:15:00"
    }
  ]
}
```

---

### 8.3 删除单条浏览记录

```
DELETE /api/browse/{id}
```

---

### 8.4 清空浏览历史

```
DELETE /api/browse/clear
```

---

## 9. 景点模块（Attractions）

**Base Path**: `/api/attractions`  
**认证要求**: 不需要（公开接口）

### 9.1 获取景点列表（分页 + 筛选）

```
GET /api/attractions
```

**查询参数**:

| 参数 | 类型 | 必填 | 默认值 | 说明 |
|------|------|------|--------|------|
| `country` | String | 否 | "中国" | 国家 |
| `city` | String | 否 | "北京" | 城市 |
| `district` | String | 否 | - | 地区/区县 |
| `category` | String | 否 | - | 分类 |
| `keyword` | String | 否 | - | 关键词（搜索名称和描述） |
| `page` | Integer | 否 | 0 | 页码 |
| `size` | Integer | 否 | 20 | 每页条数 |

**请求示例**:

```
GET /api/attractions?country=中国&city=北京&district=海淀区&category=皇家园林
```

**响应**: `Page<AttractionDTO>`

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "content": [
      {
        "id": 3,
        "name": "颐和园",
        "country": "中国",
        "province": "北京市",
        "city": "北京",
        "district": "海淀区",
        "address": "北京市海淀区新建宫门路19号",
        "latitude": 39.999432,
        "longitude": 116.276234,
        "imageUrl": "https://dimg04.c-ctrip.com/images/...",
        "description": "中国现存规模最大、保存最完整的皇家园林...",
        "ticketPrice": 30.00,
        "ticketNote": "旺季30元/淡季20元，联票60元",
        "xiaohongshuSummary": "优点：湖光山色优美，园林建筑精致...；缺点：面积大需体力...",
        "xiaohongshuLinks": "https://www.xiaohongshu.com/explore/颐和园攻略,...",
        "category": "皇家园林",
        "rating": 4.8,
        "visitCount": 10230,
        "isPopular": true,
        "createdAt": "2026-07-27T10:00:00"
      }
    ],
    "totalElements": 24,
    "totalPages": 2,
    "size": 20,
    "number": 0
  }
}
```

**AttractionDTO 字段说明**:

| 字段 | 类型 | 说明 |
|------|------|------|
| `id` | Long | 景点 ID |
| `name` | String | 景点名称 |
| `country` | String | 国家 |
| `province` | String | 省份 |
| `city` | String | 城市 |
| `district` | String | 区县 |
| `address` | String | 详细地址 |
| `latitude` | BigDecimal | 纬度 |
| `longitude` | BigDecimal | 经度 |
| `imageUrl` | String | 封面图片 URL |
| `description` | String | 景点描述 |
| `ticketPrice` | BigDecimal | 门票价格（元） |
| `ticketNote` | String | 门票说明 |
| `xiaohongshuSummary` | String | 小红书优缺点总结 |
| `xiaohongshuLinks` | String | 小红书链接（逗号分隔） |
| `category` | String | 分类（历史古迹/皇家园林/博物馆等） |
| `rating` | Double | 评分（0-5） |
| `visitCount` | Integer | 访问次数 |
| `isPopular` | Boolean | 是否热门 |
| `createdAt` | String | 创建时间 |

---

### 9.2 获取景点详情

```
GET /api/attractions/{id}
```

**响应**: `AttractionDTO`（同 9.1 中单个景点结构）

---

### 9.3 获取热门景点

```
GET /api/attractions/popular
```

**响应**: `List<AttractionDTO>`，返回 `isPopular = true` 的景点列表。

---

### 9.4 获取地区列表

```
GET /api/attractions/districts?country=中国&city=北京
```

**响应**:

```json
{
  "code": 200,
  "message": "success",
  "data": ["东城区", "西城区", "海淀区", "朝阳区", "延庆区", "昌平区", "怀柔区", "通州区"]
}
```

---

### 9.5 获取分类列表

```
GET /api/attractions/categories?country=中国&city=北京
```

**响应**:

```json
{
  "code": 200,
  "message": "success",
  "data": ["历史古迹", "皇家园林", "博物馆", "文化艺术", "现代建筑", "宗教文化", "自然风景", "主题乐园", "文化街区", "亲子游乐"]
}
```

---

### 9.6 增加访问次数

```
POST /api/attractions/{id}/visit
```

**响应**: 更新后的 `AttractionDTO`。

---

## 10. POI 模块

**Base Path**: `/api/pois`  
**认证要求**: 需要认证

### 10.1 创建 POI

```
POST /api/pois
```

**请求体** (`POIDTO`):

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `routeId` | Long | 是 | 所属路线 ID |
| `name` | String | 是 | 地点名称 |
| `latitude` | Double | 是 | 纬度 |
| `longitude` | Double | 是 | 经度 |
| `address` | String | 否 | 地址 |
| `dayNumber` | Integer | 否 | 第几天（默认 1） |
| `orderIndex` | Integer | 否 | 排序序号（默认 0） |
| `color` | String | 否 | 标记颜色（默认 `#8b2252`） |
| `entranceLat` | Double | 否 | 入口纬度 |
| `entranceLng` | Double | 否 | 入口经度 |
| `notes` | String | 否 | 备注 |
| `description` | String | 否 | 描述 |

---

### 10.2 获取 POI 详情

```
GET /api/pois/{id}
```

---

### 10.3 获取路线下所有 POI

```
GET /api/pois/route/{routeId}
```

**响应**: `List<POIDTO>`，按 `dayNumber` 和 `orderIndex` 排序。

---

### 10.4 更新 POI

```
PUT /api/pois/{id}
```

---

### 10.5 删除 POI

```
DELETE /api/pois/{id}
```

---

## 11. 内容导入模块（Content Import）

**Base Path**: `/api/content-import`  
**认证要求**: 需要认证

### 11.1 导入内容

```
POST /api/content-import
```

**请求体** (`ContentImportRequest`):

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `input` | String | 是 | 输入内容：路线 UID（纯数字）或网页 URL |

**请求示例 1 - 内部路线 UID**:

```json
{
  "input": "1"
}
```

**响应示例 1**:

```json
{
  "code": 200,
  "message": "导入成功",
  "data": {
    "routeId": 1,
    "routeName": "北京三日游",
    "description": "故宫、颐和园、八达岭长城",
    "pois": [
      {
        "name": "故宫",
        "latitude": 39.9163,
        "longitude": 116.3972,
        "address": "北京市东城区景山前街4号",
        "dayNumber": 1,
        "orderIndex": 0,
        "notes": "建议游览3-4小时"
      },
      {
        "name": "颐和园",
        "latitude": 39.9994,
        "longitude": 116.2762,
        "address": "北京市海淀区新建宫门路19号",
        "dayNumber": 2,
        "orderIndex": 0,
        "notes": "建议游览半天"
      },
      {
        "name": "八达岭长城",
        "latitude": 40.3516,
        "longitude": 116.0235,
        "address": "北京市延庆区G6京藏高速",
        "dayNumber": 3,
        "orderIndex": 0,
        "notes": "建议早起出发"
      }
    ]
  }
}
```

**请求示例 2 - 网页 URL**:

```json
{
  "input": "https://www.xiaohongshu.com/explore/123456"
}
```

**处理流程**:
1. 抓取网页内容
2. 调用 Azure OpenAI GPT-4o 分析内容，提取地名和位置信息（按游览顺序）
3. 调用高德地图 API 对每个地点进行地理编码，获取经纬度坐标
4. 创建新路线并保存到当前用户个人名下（`isOfficial = false`）

**响应示例 2**:

```json
{
  "code": 200,
  "message": "导入成功",
  "data": {
    "routeId": 7,
    "routeName": "导入路线-1785070255",
    "description": "从URL导入的路线",
    "pois": [
      {
        "name": "故宫博物院",
        "latitude": 39.916345,
        "longitude": 116.397155,
        "address": "北京市东城区景山前街4号",
        "dayNumber": 1,
        "orderIndex": 0,
        "notes": "建议游览3-4小时，需提前7天预约"
      }
    ]
  }
}
```

**ContentImportResponse.ImportedPOI 字段说明**:

| 字段 | 类型 | 说明 |
|------|------|------|
| `name` | String | 地点名称 |
| `latitude` | Double | 纬度（地理编码失败时为 null） |
| `longitude` | Double | 经度（地理编码失败时为 null） |
| `address` | String | 地址 |
| `dayNumber` | Integer | 第几天 |
| `orderIndex` | Integer | 排序序号 |
| `notes` | String | 备注信息 |

> **注意**: URL 导入创建的路线存储在用户个人名下（`isOfficial = false`）。只有当用户将关联游记发布后，路线才会被标记为官方路线。

---

## 12. 错误码说明

| HTTP 状态码 | 说明 | 常见场景 |
|-------------|------|----------|
| `200` | 成功 | 请求正常处理 |
| `400` | 请求参数错误 | 必填字段缺失、格式不正确 |
| `401` | 未认证 | 未携带 Token 或 Token 过期 |
| `403` | 无权限 | 无权操作该资源（如修改他人游记） |
| `404` | 资源不存在 | 路线/游记/景点 ID 不存在 |
| `500` | 服务器内部错误 | 系统异常 |

**错误响应示例**:

```json
{
  "code": 404,
  "message": "景点不存在",
  "data": null
}
```

```json
{
  "code": 400,
  "message": "输入格式不正确，请输入有效的URL或路线UID",
  "data": null
}
```

---

## 附录 A: 路线状态流转图

```
draft(草稿) → edit(编辑中) → confirmed(已确认) → traveling(进行中) → finished(已结束)
```

| 操作 | 接口 | 状态变更 |
|------|------|----------|
| 创建路线 | `POST /api/routes` | → `draft` |
| 编辑路线 | `PUT /api/routes/{id}` | → `edit` |
| 确认路线 | `POST /api/routes/{id}/confirm` | `edit` → `confirmed` |
| 开始行程 | `POST /api/routes/{id}/start` | `confirmed` → `traveling` |
| 结束行程 | `POST /api/routes/{id}/finish` | `traveling` → `finished` |

---

## 附录 B: 积分获取规则

| 行为 | 积分 |
|------|------|
| 注册奖励 | +50 |
| 完成行程 | +20 |
| 游记被点赞 | +10 |
| 游记被收藏 | +5 |
| 每日签到 | +5 |
| 摄影师认证通过 | +100~200 |
| 商城兑换 | 负值（消耗） |

---

## 附录 C: 测试账号

| 邮箱 | 密码 | 角色 | 积分 |
|------|------|------|------|
| `userA@test.com` | `password123` | 普通用户 | 150 |
| `userB@test.com` | `password123` | 普通用户 | 80 |
| `userC@test.com` | `password123` | 认证摄影师 | 320 |
| `userD@test.com` | `password123` | 普通用户 | 45 |
| `userE@test.com` | `password123` | 认证摄影师 | 500 |

---

*文档生成时间: 2026-07-27*  
*辙旅行迹后端团队*
