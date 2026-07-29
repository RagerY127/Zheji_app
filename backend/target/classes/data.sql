-- 辙迹项目初始测试数据
-- 密码统一为：password123（BCrypt加密）
-- BCrypt hash: $2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy

-- ==================== 用户数据 ====================
INSERT INTO users (id, nickname, avatar, email, phone, password, points, language, is_photographer, photographer_status) VALUES
(1, 'UserA', 'https://example.com/avatar1.jpg', 'userA@test.com', '13800000001', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 150, 'zh', FALSE, 'pending'),
(2, 'UserB', 'https://example.com/avatar2.jpg', 'userB@test.com', '13800000002', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 80, 'zh', FALSE, 'pending'),
(3, 'UserC', 'https://example.com/avatar3.jpg', 'userC@test.com', '13800000003', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 320, 'en', TRUE, 'approved'),  
(4, 'UserD', 'https://example.com/avatar4.jpg', 'userD@test.com', '13800000004', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 45, 'zh', FALSE, 'pending'),
(5, 'UserE', 'https://example.com/avatar5.jpg', 'userE@test.com', '13800000005', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 500, 'zh', TRUE, 'approved');

-- ==================== 路线数据（不同状态） ====================
-- 用户A的路线：草稿、编辑中、已结束
INSERT INTO travel_route (id, user_id, name, description, status, start_date, end_date, total_distance, total_duration) VALUES
(1, 1, '北京三日游', '故宫、颐和园、八达岭长城', 'draft', NULL, NULL, NULL, NULL),
(2, 1, '上海周末游', '外滩、东方明珠、迪士尼', 'edit', '2026-08-01', '2026-08-02', 45000, 7200),
(3, 1, '成都美食之旅', '宽窄巷子、锦里、春熙路', 'finished', '2026-06-01', '2026-06-03', 32000, 5400),
(4, 1, '杭州西湖行', '西湖、灵隐寺、宋城', 'confirmed', '2026-08-10', '2026-08-11', 28000, 4800);

-- 用户B的路线：进行中
INSERT INTO travel_route (id, user_id, name, description, status, start_date, end_date, total_distance, total_duration) VALUES
(5, 2, '西安历史之旅', '兵马俑、华清池、大雁塔', 'traveling', '2026-07-20', '2026-07-23', 56000, 9600);

-- 用户C的路线：已结束
INSERT INTO travel_route (id, user_id, name, description, status, start_date, end_date, total_distance, total_duration) VALUES
(6, 3, '云南大理丽江', '洱海、古城、玉龙雪山', 'finished', '2026-05-10', '2026-05-15', 120000, 18000);

-- ==================== POI 数据 ====================
-- 北京三日游（路线1）
INSERT INTO poi (id, route_id, name, latitude, longitude, address, day_number, order_index, notes) VALUES
(1, 1, '故宫', 39.9163, 116.3972, '北京市东城区景山前街4号', 1, 0, '建议游览3-4小时'),
(2, 1, '颐和园', 39.9994, 116.2762, '北京市海淀区新建宫门路19号', 2, 0, '建议游览半天'),
(3, 1, '八达岭长城', 40.3516, 116.0235, '北京市延庆区G6京藏高速', 3, 0, '建议早起出发');

-- 上海周末游（路线2）
INSERT INTO poi (id, route_id, name, latitude, longitude, address, day_number, order_index, notes) VALUES
(4, 2, '外滩', 31.2400, 121.4900, '上海市黄浦区中山东一路', 1, 0, '夜景最佳'),
(5, 2, '东方明珠', 31.2397, 121.4993, '上海市浦东新区世纪大道1号', 1, 1, '建议提前购票'),
(6, 2, '迪士尼乐园', 31.1434, 121.6580, '上海市浦东新区川沙镇', 2, 0, '全天游玩');

-- 成都美食之旅（路线3，已结束）
INSERT INTO poi (id, route_id, name, latitude, longitude, address, day_number, order_index, notes, description) VALUES
(7, 3, '宽窄巷子', 30.6699, 104.0555, '成都市青羊区宽窄巷子', 1, 0, '品尝成都小吃', '宽窄巷子是成都最具代表性的历史文化街区，品尝了地道的川菜和火锅。'),
(8, 3, '锦里', 30.6456, 104.0483, '成都市武侯区武侯祠大街231号', 2, 0, '三国文化主题', '锦里古街充满了三国文化气息，夜景很美。'),
(9, 3, '春熙路', 30.6571, 104.0817, '成都市锦江区春熙路', 3, 0, '购物天堂', '春熙路是成都最繁华的商业街，各种美食和购物。');

-- 西安历史之旅（路线5，进行中）
INSERT INTO poi (id, route_id, name, latitude, longitude, address, day_number, order_index, notes) VALUES
(10, 5, '兵马俑', 34.3841, 109.2785, '西安市临潼区秦陵北路', 1, 0, '世界第八大奇迹'),
(11, 5, '华清池', 34.3667, 109.2167, '西安市临潼区华清路38号', 2, 0, '唐代皇家温泉'),
(12, 5, '大雁塔', 34.2186, 108.9641, '西安市雁塔区慈恩路1号', 3, 0, '玄奘法师译经处');

-- ==================== 路线段数据 ====================
INSERT INTO route_segment (route_id, from_poi_id, to_poi_id, distance, duration, transport_mode) VALUES
(1, 1, 2, 15000, 1800, 'driving'),
(1, 2, 3, 60000, 3600, 'driving'),
(2, 4, 5, 2000, 300, 'walking'),
(2, 5, 6, 35000, 2700, 'driving'),
(3, 7, 8, 3000, 600, 'walking'),
(3, 8, 9, 5000, 900, 'driving'),
(5, 10, 11, 8000, 1200, 'driving'),
(5, 11, 12, 40000, 3600, 'driving');

-- ==================== 游记数据 ====================
INSERT INTO travel_journal (id, route_id, user_id, title, content, is_public, tags, like_count, collect_count, status) VALUES
(1, 3, 1, '成都美食之旅', '这次成都之行让我爱上了川菜，宽窄巷子的火锅、锦里的小吃，每一口都是幸福的味道。', TRUE, '成都,美食,自由行', 28, 15, 'published'),
(2, 6, 3, '云南大理丽江七日游', '苍山洱海，古城夜色，玉龙雪山的壮丽，云南的美让人流连忘返。', TRUE, '云南,大理,丽江,自然风光', 56, 32, 'published'),
(3, NULL, 1, '周末上海探店', '发现了一家超棒的咖啡馆，环境很好，适合拍照打卡。', TRUE, '上海,咖啡,探店', 12, 5, 'published'),
(4, NULL, 2, '西安美食攻略', '肉夹馍、凉皮、羊肉泡馍，西安的美食太多了！', TRUE, '西安,美食', 8, 3, 'draft');

-- ==================== 游记图片数据 ====================
INSERT INTO journal_image (journal_id, poi_id, image_url, description, order_index) VALUES
(1, 7, 'https://example.com/images/kuanzhai.jpg', '宽窄巷子', 0),
(1, 8, 'https://example.com/images/jinli.jpg', '锦里夜景', 1),
(1, 9, 'https://example.com/images/chunxi.jpg', '春熙路', 2),
(2, NULL, 'https://example.com/images/dali_earhai.jpg', '洱海日出', 0),
(2, NULL, 'https://example.com/images/yulong.jpg', '玉龙雪山', 1);

-- ==================== 关注数据（单向） ====================
INSERT INTO follow (follower_id, following_id) VALUES
(1, 3),  -- 用户A 关注 用户C
(1, 5),  -- 用户A 关注 用户E
(2, 1),  -- 用户B 关注 用户A
(2, 3),  -- 用户B 关注 用户C
(3, 5),  -- 用户C 关注 用户E
(4, 1),  -- 用户D 关注 用户A
(4, 2),  -- 用户D 关注 用户B
(4, 3);  -- 用户D 关注 用户C

-- ==================== 积分变动记录 ====================
INSERT INTO point_transaction (user_id, amount, reason, related_id, balance_after) VALUES
(1, 50, '注册奖励', NULL, 50),
(1, 20, '完成行程', 3, 70),
(1, 10, '游记被点赞', 1, 80),
(1, 5, '每日签到', NULL, 85),
(1, 65, '游记被收藏', 1, 150),
(2, 50, '注册奖励', NULL, 50),
(2, 20, '完成行程', 5, 70),
(2, 10, '每日签到', NULL, 80),
(3, 50, '注册奖励', NULL, 50),
(3, 20, '完成行程', 6, 70),
(3, 100, '摄影师认证奖励', NULL, 170),
(3, 150, '游记被点赞', 2, 320),
(4, 50, '注册奖励', NULL, 50),
(4, -5, '商城兑换', NULL, 45),
(5, 50, '注册奖励', NULL, 50),
(5, 200, '摄影师认证奖励', NULL, 250),
(5, 250, '游记被收藏', NULL, 500);

-- ==================== 浏览足迹 ====================
INSERT INTO user_browse_history (user_id, target_type, target_id, browsed_at) VALUES
(1, 'journal', 2, '2026-07-20 10:30:00'),
(1, 'journal', 3, '2026-07-21 14:20:00'),
(1, 'poi', 10, '2026-07-22 09:15:00'),
(2, 'journal', 1, '2026-07-20 16:45:00'),
(2, 'journal', 2, '2026-07-21 11:30:00'),
(2, 'route', 1, '2026-07-22 08:00:00'),
(3, 'journal', 1, '2026-07-19 20:10:00'),
(3, 'journal', 3, '2026-07-20 15:30:00'),
(4, 'journal', 1, '2026-07-22 12:00:00'),
(4, 'journal', 2, '2026-07-22 13:30:00'),
(4, 'journal', 3, '2026-07-22 14:00:00');

-- ==================== 收藏游记 ====================
INSERT INTO user_journal_collect (user_id, journal_id) VALUES
(1, 2),  -- 用户A 收藏 云南游记
(2, 1),  -- 用户B 收藏 成都游记
(2, 2),  -- 用户B 收藏 云南游记
(3, 1),  -- 用户C 收藏 成都游记
(4, 1),  -- 用户D 收藏 成都游记
(4, 2),  -- 用户D 收藏 云南游记
(4, 3);  -- 用户D 收藏 上海探店

-- ==================== 互动数据 ====================
INSERT INTO interaction (user_id, target_type, target_id, interaction_type) VALUES
(2, 'journal', 1, 'like'),
(3, 'journal', 1, 'like'),
(4, 'journal', 1, 'like'),
(1, 'journal', 2, 'like'),
(2, 'journal', 2, 'like'),
(4, 'journal', 2, 'like'),
(1, 'journal', 2, 'collect'),
(2, 'journal', 1, 'collect'),
(3, 'journal', 1, 'collect'),
(4, 'journal', 1, 'collect'),
(1, 'poi', 7, 'collect'),
(2, 'poi', 10, 'collect');

-- ==================== 皮肤数据 ====================
INSERT INTO skin (name, main_color, secondary_color, icon_pack, is_default) VALUES
('默认主题', '#4A90E2', '#FFFFFF', 'default', TRUE),
('暗夜模式', '#1A1A2E', '#16213E', 'dark', FALSE),
('海洋蓝', '#0077B6', '#90E0EF', 'ocean', FALSE),
('森林绿', '#2D6A4F', '#95D5B2', 'forest', FALSE);

-- ==================== 重置自增序列 ====================
ALTER TABLE travel_route ALTER COLUMN id RESTART WITH 7;
ALTER TABLE poi ALTER COLUMN id RESTART WITH 13;
ALTER TABLE route_segment ALTER COLUMN id RESTART WITH 9;
ALTER TABLE travel_journal ALTER COLUMN id RESTART WITH 5;
ALTER TABLE journal_image ALTER COLUMN id RESTART WITH 6;
ALTER TABLE follow ALTER COLUMN id RESTART WITH 9;
ALTER TABLE point_transaction ALTER COLUMN id RESTART WITH 18;
ALTER TABLE user_browse_history ALTER COLUMN id RESTART WITH 12;
ALTER TABLE interaction ALTER COLUMN id RESTART WITH 13;
ALTER TABLE skin ALTER COLUMN id RESTART WITH 5;
