-- 国际城市景点初始数据
-- 包含15个国际城市，每个城市10-12个热门景点

-- ============ 日本东京 (Tokyo, Japan) ============

-- 东京塔
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('东京塔', '日本', '东京都', 'Tokyo', '港区', '东京都港区芝公园4-2-8', 35.6586, 139.7454, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/51/Tokyo_Tower_%28in_explore%29_-_Flickr_-_yawning_hunter.jpg/800px-Tokyo_Tower_%28in_explore%29_-_Flickr_-_yawning_hunter.jpg', '东京地标性建筑，高333米，红白相间的铁塔，夜景绝美', 1200.00, '主甲板900日元，顶层甲板2000日元', '优点：东京地标，夜景浪漫，拍照出片；缺点：排队时间长，门票较贵', 'https://www.xiaohongshu.com/explore/东京塔攻略,https://www.xiaohongshu.com/explore/东京塔夜景', '现代建筑', 4.6, 12500, true);

-- 浅草寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('浅草寺', '日本', '东京都', 'Tokyo', '台东区', '东京都台东区浅草2-3-1', 35.7148, 139.7967, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4b/Asakusa_Sensoji_Kaminarimon_2012.JPG/800px-Asakusa_Sensoji_Kaminarimon_2012.JPG', '东京最古老的寺庙，雷门大灯笼是标志性景观', 0.00, '免费参观', '优点：历史悠久的古寺，雷门拍照必打卡，仲见世商店街热闹；缺点：游客众多，商业化较重', 'https://www.xiaohongshu.com/explore/浅草寺攻略,https://www.xiaohongshu.com/explore/浅草寺雷门', '宗教文化', 4.7, 14200, true);

-- 明治神宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('明治神宫', '日本', '东京都', 'Tokyo', '涩谷区', '东京都涩谷区代々木神園町1-1', 35.6764, 139.6993, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/17/Meiji_Jingu_Torii.jpg/800px-Meiji_Jingu_Torii.jpg', '供奉明治天皇的神社，位于原宿市中心的一片森林中', 0.00, '免费参观', '优点：森林环绕，环境清幽，可体验日本传统文化；缺点：位置较偏，需步行较长距离', 'https://www.xiaohongshu.com/explore/明治神宫攻略,https://www.xiaohongshu.com/explore/明治神宫祈福', '宗教文化', 4.6, 9800, true);

-- 新宿御苑
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('新宿御苑', '日本', '东京都', 'Tokyo', '新宿区', '东京都新宿区内藤町11', 35.6852, 139.7100, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/14/Shinjuku-Gyoen_Japan-garden.jpg/800px-Shinjuku-Gyoen_Japan-garden.jpg', '东京著名的日式、英式和法式庭园，春季赏樱胜地', 500.00, '成人500日元', '优点：四季花卉美丽，赏樱赏枫好去处，环境优雅；缺点：旺季人多，周一闭园', 'https://www.xiaohongshu.com/explore/新宿御苑攻略,https://www.xiaohongshu.com/explore/新宿御苑樱花', '自然风景', 4.7, 8500, true);

-- 上野公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('上野公园', '日本', '东京都', 'Tokyo', '台东区', '东京都台东区上野公园', 35.7146, 139.7745, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/57/Flickr_-_yeowatzup_-_Ueno_Park%2C_Tokyo%2C_Japan_%284%29.jpg/800px-Flickr_-_yeowatzup_-_Ueno_Park%2C_Tokyo%2C_Japan_%284%29.jpg', '东京最大的公园之一，内有博物馆、动物园和神社', 0.00, '免费开放，园内设施另收费', '优点：赏樱名所，博物馆众多，交通便利；缺点：旺季人多，部分设施需另付费', 'https://www.xiaohongshu.com/explore/上野公园攻略,https://www.xiaohongshu.com/explore/上野公园樱花', '自然风景', 4.5, 11200, true);

-- 东京晴空塔
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('东京晴空塔', '日本', '东京都', 'Tokyo', '墨田区', '东京都墨田区押上1-1-2', 35.7101, 139.8107, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7c/Tokyo_Skytree_from_Monzen-Nakacho.jpg/800px-Tokyo_Skytree_from_Monzen-Nakacho.jpg', '日本最高建筑，高634米，世界第二高塔', 2100.00, '天望甲板2100日元，天望回廊3100日元', '优点：东京全景，夜景壮观，购物方便；缺点：门票贵，排队时间长', 'https://www.xiaohongshu.com/explore/晴空塔攻略,https://www.xiaohongshu.com/explore/晴空塔夜景', '现代建筑', 4.6, 10800, true);

-- 皇居
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('皇居', '日本', '东京都', 'Tokyo', '千代田区', '东京都千代田区千代田1-1', 35.6852, 139.7528, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Imperial_Palace_Tokyo_2018.jpg/800px-Imperial_Palace_Tokyo_2018.jpg', '日本天皇的居所，二重桥是标志性景观', 0.00, '免费参观，需提前预约', '优点：历史底蕴深厚，二重桥拍照打卡，环境优雅；缺点：需提前预约，内部参观受限', 'https://www.xiaohongshu.com/explore/皇居攻略,https://www.xiaohongshu.com/explore/皇居二重桥', '历史古迹', 4.5, 7600, true);

-- 涩谷
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('涩谷', '日本', '东京都', 'Tokyo', '涩谷区', '东京都涩谷区道玄坂', 35.6580, 139.7016, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Shibuya_Crossing_2017.jpg/800px-Shibuya_Crossing_2017.jpg', '世界最繁忙的十字路口，东京年轻人文化发源地', 0.00, '免费开放', '优点：时尚潮流，购物美食丰富，夜景壮观；缺点：人多拥挤，消费较高', 'https://www.xiaohongshu.com/explore/涩谷攻略,https://www.xiaohongshu.com/explore/涩谷十字路口', '文化街区', 4.4, 13500, true);

-- 秋叶原
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('秋叶原', '日本', '东京都', 'Tokyo', '千代田区', '东京都千代田区外神田', 35.7023, 139.7745, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Akihabara_Station_East_Exit_2019.jpg/800px-Akihabara_Station_East_Exit_2019.jpg', '电器街和动漫文化圣地，宅文化发源地', 0.00, '免费开放', '优点：动漫周边丰富，电子产品齐全，女仆咖啡厅特色；缺点：人多拥挤，部分店铺价格高', 'https://www.xiaohongshu.com/explore/秋叶原攻略,https://www.xiaohongshu.com/explore/秋叶原动漫', '文化街区', 4.5, 9200, true);

-- 台场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('台场', '日本', '东京都', 'Tokyo', '港区', '东京都港区台场', 35.6290, 139.7754, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Odaiba_Tokyo_2019.jpg/800px-Odaiba_Tokyo_2019.jpg', '东京湾的人工岛，集购物、娱乐、观光于一体', 0.00, '免费开放，部分设施收费', '优点：海景优美，彩虹桥夜景美，购物方便；缺点：位置较偏，交通时间长', 'https://www.xiaohongshu.com/explore/台场攻略,https://www.xiaohongshu.com/explore/台场彩虹桥', '现代建筑', 4.5, 8900, true);

-- 东京迪士尼乐园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('东京迪士尼乐园', '日本', '千叶县', 'Tokyo', '浦安市', '千叶县浦安市舞滨1-1', 35.6339, 139.8806, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5c/Tokyo_Disneyland_Cinderella_Castle.jpg/800px-Tokyo_Disneyland_Cinderella_Castle.jpg', '亚洲第一座迪士尼乐园，童话世界的完美呈现', 7900.00, '单日票7900日元起', '优点：童话氛围浓厚，项目精彩，服务周到；缺点：门票贵，排队时间长，节假日人多', 'https://www.xiaohongshu.com/explore/东京迪士尼攻略,https://www.xiaohongshu.com/explore/迪士尼城堡', '主题乐园', 4.8, 14800, true);

-- 银座
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('银座', '日本', '东京都', 'Tokyo', '中央区', '东京都中央区银座', 35.6717, 139.7649, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5d/Ginza_Street_2019.jpg/800px-Ginza_Street_2019.jpg', '东京最繁华的商业街，世界三大购物中心之一', 0.00, '免费开放', '优点：奢侈品齐全，购物环境好，夜景繁华；缺点：消费水平高，周末步行者天国人多', 'https://www.xiaohongshu.com/explore/银座攻略,https://www.xiaohongshu.com/explore/银座购物', '文化街区', 4.4, 10500, true);

-- ============ 美国纽约 (New York, USA) ============

-- 自由女神像
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('自由女神像', '美国', '纽约州', 'New York', '曼哈顿', '纽约港自由岛', 40.6892, -74.0445, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a1/Statue_of_Liberty_7.jpg/800px-Statue_of_Liberty_7.jpg', '美国象征，法国赠送的礼物，高93米的新古典主义雕塑', 24.00, '成人24美元，含渡轮和皇冠', '优点：美国地标，历史意义深远，拍照必打卡；缺点：排队时间长，需提前预约皇冠', 'https://www.xiaohongshu.com/explore/自由女神攻略,https://www.xiaohongshu.com/explore/自由女神像', '历史古迹', 4.7, 15000, true);

-- 时代广场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('时代广场', '美国', '纽约州', 'New York', '曼哈顿', '百老汇大道与第七大道交汇处', 40.7580, -73.9855, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/47/Times_Square_2019.jpg/800px-Times_Square_2019.jpg', '世界的十字路口，霓虹灯闪烁的不夜城', 0.00, '免费开放', '优点：霓虹灯壮观，百老汇剧院集中，氛围热烈；缺点：人多拥挤，商业化严重', 'https://www.xiaohongshu.com/explore/时代广场攻略,https://www.xiaohongshu.com/explore/时代广场夜景', '文化街区', 4.5, 14500, true);

-- 中央公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('中央公园', '美国', '纽约州', 'New York', '曼哈顿', '曼哈顿中心', 40.7829, -73.9654, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Central_Park_2019.jpg/800px-Central_Park_2019.jpg', '纽约的绿洲，世界最著名的城市公园之一', 0.00, '免费开放', '优点：城市绿洲，景色优美，适合休闲运动；缺点：面积大易迷路，部分区域不安全', 'https://www.xiaohongshu.com/explore/中央公园攻略,https://www.xiaohongshu.com/explore/中央公园秋景', '自然风景', 4.7, 13800, true);

-- 帝国大厦
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('帝国大厦', '美国', '纽约州', 'New York', '曼哈顿', '第五大道350号', 40.7484, -73.9857, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/54/Empire_State_Building_2019.jpg/800px-Empire_State_Building_2019.jpg', '纽约地标，高443米的装饰艺术风格摩天大楼', 44.00, '成人44美元，顶层观景台', '优点：纽约全景，夜景浪漫，电影取景地；缺点：排队时间长，门票较贵', 'https://www.xiaohongshu.com/explore/帝国大厦攻略,https://www.xiaohongshu.com/explore/帝国大厦夜景', '现代建筑', 4.6, 12500, true);

-- 大都会博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大都会博物馆', '美国', '纽约州', 'New York', '曼哈顿', '第五大道1000号', 40.7794, -73.9632, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Metropolitan_Museum_of_Art_2019.jpg/800px-Metropolitan_Museum_of_Art_2019.jpg', '世界四大博物馆之一，收藏超过200万件艺术品', 30.00, '成人30美元，建议捐赠', '优点：馆藏丰富，展览质量高，建筑精美；缺点：面积大需体力，周一闭馆', 'https://www.xiaohongshu.com/explore/大都会博物馆攻略,https://www.xiaohongshu.com/explore/大都会展览', '博物馆', 4.8, 11200, true);

-- 布鲁克林大桥
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('布鲁克林大桥', '美国', '纽约州', 'New York', '布鲁克林', '连接曼哈顿与布鲁克林', 40.7061, -73.9969, 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/fb/Brooklyn_Bridge_2019.jpg/800px-Brooklyn_Bridge_2019.jpg', '纽约最古老的悬索桥，哥特式桥塔是标志性景观', 0.00, '免费通行', '优点：建筑壮观，步行体验佳，曼哈顿全景；缺点：人多拥挤，风大需注意安全', 'https://www.xiaohongshu.com/explore/布鲁克林大桥攻略,https://www.xiaohongshu.com/explore/布鲁克林大桥夜景', '历史古迹', 4.6, 9800, true);

-- 华尔街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('华尔街', '美国', '纽约州', 'New York', '曼哈顿', '曼哈顿下城', 40.7074, -74.0113, 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/39/Wall_Street_2019.jpg/800px-Wall_Street_2019.jpg', '世界金融中心，纽约证券交易所所在地', 0.00, '免费参观', '优点：金融地标，铜牛拍照打卡，历史建筑；缺点：街道狭窄，人多拥挤，周末冷清', 'https://www.xiaohongshu.com/explore/华尔街攻略,https://www.xiaohongshu.com/explore/华尔街铜牛', '文化街区', 4.4, 8500, true);

-- 第五大道
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('第五大道', '美国', '纽约州', 'New York', '曼哈顿', '曼哈顿中城', 40.7636, -73.9724, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Fifth_Avenue_2019.jpg/800px-Fifth_Avenue_2019.jpg', '世界最著名的购物街之一，奢侈品品牌聚集地', 0.00, '免费开放', '优点：奢侈品齐全，橱窗展示精美，建筑优雅；缺点：消费水平高，旺季人多', 'https://www.xiaohongshu.com/explore/第五大道攻略,https://www.xiaohongshu.com/explore/第五大道购物', '文化街区', 4.5, 10200, true);

-- 百老汇
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('百老汇', '美国', '纽约州', 'New York', '曼哈顿', '时代广场周边', 40.7590, -73.9845, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Broadway_Theatre_2019.jpg/800px-Broadway_Theatre_2019.jpg', '世界戏剧中心，音乐剧和话剧的殿堂', 150.00, '票价150-300美元不等', '优点：演出质量高，剧院氛围好，文化体验佳；缺点：票价贵，需提前订票', 'https://www.xiaohongshu.com/explore/百老汇攻略,https://www.xiaohongshu.com/explore/百老汇音乐剧', '文化艺术', 4.7, 7600, true);

-- 现代艺术博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('现代艺术博物馆', '美国', '纽约州', 'New York', '曼哈顿', '西53街11号', 40.7614, -73.9776, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/MoMA_2019.jpg/800px-MoMA_2019.jpg', '世界最著名的现代艺术博物馆，收藏梵高、毕加索等大师作品', 25.00, '成人25美元', '优点：艺术品珍贵，展览质量高，建筑现代；缺点：面积大需体力，周五闭馆', 'https://www.xiaohongshu.com/explore/MoMA攻略,https://www.xiaohongshu.com/explore/MoMA展览', '博物馆', 4.7, 8900, true);

-- 自然历史博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('自然历史博物馆', '美国', '纽约州', 'New York', '曼哈顿', '中央公园西侧79街', 40.7813, -73.9740, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/American_Museum_of_Natural_History_2019.jpg/800px-American_Museum_of_Natural_History_2019.jpg', '世界最大的自然历史博物馆之一，恐龙化石闻名', 28.00, '成人28美元，建议捐赠', '优点：展品丰富，恐龙化石震撼，适合亲子；缺点：面积大需体力，周一闭馆', 'https://www.xiaohongshu.com/explore/自然历史博物馆攻略,https://www.xiaohongshu.com/explore/恐龙化石', '博物馆', 4.6, 9500, true);

-- 洛克菲勒中心
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('洛克菲勒中心', '美国', '纽约州', 'New York', '曼哈顿', '第五大道30号', 40.7587, -73.9787, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Rockefeller_Center_2019.jpg/800px-Rockefeller_Center_2019.jpg', '纽约的商业和娱乐中心，峭石之巅观景台闻名', 38.00, '成人38美元，峭石之巅', '优点：曼哈顿全景，夜景壮观，购物方便；缺点：门票贵，排队时间长', 'https://www.xiaohongshu.com/explore/洛克菲勒攻略,https://www.xiaohongshu.com/explore/峭石之巅', '现代建筑', 4.5, 8200, true);

-- ============ 英国伦敦 (London, UK) ============

-- 大本钟
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大本钟', '英国', '英格兰', 'London', '威斯敏斯特', '威斯敏斯特宫北端', 51.5007, -0.1246, 'https://upload.wikimedia.org/wikipedia/commons/d/d5/Big_Ben_2007-1.jpg', '伦敦地标，世界最著名的钟楼，泰晤士河畔的哥特式建筑', 0.00, '外部免费参观，内部需预约', '优点：伦敦地标，夜景壮观，泰晤士河畔漫步；缺点：内部参观受限，周边人多', 'https://www.xiaohongshu.com/explore/大本钟攻略,https://www.xiaohongshu.com/explore/大本钟夜景', '历史古迹', 4.6, 14200, true);

-- 伦敦塔桥
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('伦敦塔桥', '英国', '英格兰', 'London', '萨瑟克', '泰晤士河上', 51.5055, -0.0754, 'https://upload.wikimedia.org/wikipedia/commons/1/15/Tower_bridge_in_London_England.jpg', '伦敦象征，维多利亚时代的开启桥，哥特式风格', 11.40, '成人11.4英镑', '优点：建筑壮观，玻璃步道刺激，泰晤士河景；缺点：门票较贵，排队时间长', 'https://www.xiaohongshu.com/explore/塔桥攻略,https://www.xiaohongshu.com/explore/塔桥夜景', '历史古迹', 4.7, 12500, true);

-- 白金汉宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('白金汉宫', '英国', '英格兰', 'London', '威斯敏斯特', '伦敦威斯敏斯特城', 51.5014, -0.1419, 'https://upload.wikimedia.org/wikipedia/commons/b/b4/Buckingham_Palace%2C_London_-_April_2009.jpg', '英国君主的官邸，皇家卫队换岗仪式闻名', 30.00, '成人30英镑，夏季开放', '优点：皇家气派，换岗仪式精彩，历史底蕴；缺点：仅夏季开放，门票贵，人多', 'https://www.xiaohongshu.com/explore/白金汉宫攻略,https://www.xiaohongshu.com/explore/换岗仪式', '历史古迹', 4.6, 11800, true);

-- 大英博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大英博物馆', '英国', '英格兰', 'London', '卡姆登', '大罗素街', 51.5194, -0.1270, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/89/The_Erechtheum_Caryatid%2C_British_Museum_%2826950536276%29.jpg/800px-The_Erechtheum_Caryatid%2C_British_Museum_%2826950536276%29.jpg', '世界四大博物馆之一，收藏800万件文物', 0.00, '免费开放，特展另收费', '优点：馆藏丰富，免费参观，历史文物珍贵；缺点：面积大需体力，周一闭馆', 'https://www.xiaohongshu.com/explore/大英博物馆攻略,https://www.xiaohongshu.com/explore/大英博物馆展览', '博物馆', 4.8, 14500, true);

-- 伦敦眼
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('伦敦眼', '英国', '英格兰', 'London', '兰贝斯', '泰晤士河南岸', 51.5033, -0.1195, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ae/London_Eye_Kabine.JPG/800px-London_Eye_Kabine.JPG', '世界第四大摩天轮，伦敦最受欢迎的景点', 35.00, '成人35英镑', '优点：伦敦全景，夜景浪漫，泰晤士河景；缺点：门票贵，排队时间长', 'https://www.xiaohongshu.com/explore/伦敦眼攻略,https://www.xiaohongshu.com/explore/伦敦眼夜景', '现代建筑', 4.5, 13200, true);

-- 特拉法加广场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('特拉法加广场', '英国', '英格兰', 'London', '威斯敏斯特', '伦敦市中心', 51.5080, -0.1281, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4a/London_National_Gallery_from_Trafalgar_Square.jpg/800px-London_National_Gallery_from_Trafalgar_Square.jpg', '伦敦市中心广场，纳尔逊勋纪柱是标志性景观', 0.00, '免费开放', '优点：伦敦地标，鸽子广场，国家美术馆；缺点：人多拥挤，鸽子粪便多', 'https://www.xiaohongshu.com/explore/特拉法加广场攻略,https://www.xiaohongshu.com/explore/纳尔逊柱', '文化街区', 4.4, 10500, true);

-- 海德公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('海德公园', '英国', '英格兰', 'London', '威斯敏斯特', '伦敦市中心', 51.5073, -0.1657, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/12/Hyde_Park_London_2.jpg/800px-Hyde_Park_London_2.jpg', '伦敦最大的皇家公园，演讲角闻名', 0.00, '免费开放', '优点：城市绿洲，湖泊优美，适合休闲运动；缺点：面积大易迷路，部分区域不安全', 'https://www.xiaohongshu.com/explore/海德公园攻略,https://www.xiaohongshu.com/explore/海德公园天鹅', '自然风景', 4.6, 9800, true);

-- 温莎城堡
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('温莎城堡', '英国', '英格兰', 'London', '温莎', '伯克郡温莎', 51.4839, -0.6044, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4b/Windsor_Castle_from_Round_Tower.jpg/800px-Windsor_Castle_from_Round_Tower.jpg', '英国王室的居所，世界最大的有人居住的城堡', 27.50, '成人27.5英镑', '优点：皇家气派，历史底蕴，卫兵换岗；缺点：位置较远，门票贵，部分区域关闭', 'https://www.xiaohongshu.com/explore/温莎城堡攻略,https://www.xiaohongshu.com/explore/温莎卫兵', '历史古迹', 4.7, 8500, true);

-- 牛津街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('牛津街', '英国', '英格兰', 'London', '威斯敏斯特', '伦敦西区', 51.5152, -0.1410, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/83/Oxford_Street_London_2.jpg/800px-Oxford_Street_London_2.jpg', '伦敦最著名的购物街，百货公司聚集地', 0.00, '免费开放', '优点：购物方便，品牌齐全，交通便利；缺点：人多拥挤，消费水平高', 'https://www.xiaohongshu.com/explore/牛津街攻略,https://www.xiaohongshu.com/explore/牛津街购物', '文化街区', 4.3, 11200, true);

-- 摄政公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('摄政公园', '英国', '英格兰', 'London', '卡姆登', '伦敦西北部', 51.5313, -0.1570, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1a/Regent%27s_Park_London.jpg/800px-Regent%27s_Park_London.jpg', '伦敦最优雅的公园，玫瑰园和动物园闻名', 0.00, '免费开放，动物园另收费', '优点：玫瑰园美丽，动物园适合亲子，环境优雅；缺点：位置较偏，冬季景色一般', 'https://www.xiaohongshu.com/explore/摄政公园攻略,https://www.xiaohongshu.com/explore/摄政公园玫瑰', '自然风景', 4.5, 7600, true);

-- 圣保罗大教堂
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('圣保罗大教堂', '英国', '英格兰', 'London', '伦敦城', '伦敦城圣保罗教堂院', 51.5138, -0.0984, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6b/St_Paul%27s_Cathedral_London_2.jpg/800px-St_Paul%27s_Cathedral_London_2.jpg', '伦敦主教座堂，巴洛克风格的圆顶建筑', 23.00, '成人23英镑', '优点：建筑壮观，圆顶精美，戴安娜婚礼地；缺点：门票贵，登顶较累', 'https://www.xiaohongshu.com/explore/圣保罗大教堂攻略,https://www.xiaohongshu.com/explore/圣保罗圆顶', '宗教文化', 4.6, 8900, true);

-- 碎片大厦
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('碎片大厦', '英国', '英格兰', 'London', '萨瑟克', '伦敦桥街', 51.5045, -0.0865, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/90/The_Shard_London_2.jpg/800px-The_Shard_London_2.jpg', '西欧最高建筑，高309米的玻璃金字塔', 32.00, '成人32英镑，观景台', '优点：伦敦全景，夜景壮观，建筑独特；缺点：门票贵，排队时间长', 'https://www.xiaohongshu.com/explore/碎片大厦攻略,https://www.xiaohongshu.com/explore/碎片大厦夜景', '现代建筑', 4.5, 7800, true);

-- ============ 法国巴黎 (Paris, France) ============

-- 埃菲尔铁塔
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('埃菲尔铁塔', '法国', '法兰西岛', 'Paris', '第七区', '战神广场', 48.8584, 2.2945, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/85/Tour_Eiffel_2019.jpg/800px-Tour_Eiffel_2019.jpg', '巴黎地标，世界最著名的建筑之一，高324米', 26.80, '成人26.8欧元，顶层', '优点：巴黎象征，夜景壮观，塞纳河畔漫步；缺点：排队时间长，门票贵，周边小偷多', 'https://www.xiaohongshu.com/explore/埃菲尔铁塔攻略,https://www.xiaohongshu.com/explore/铁塔夜景', '现代建筑', 4.7, 15000, true);

-- 卢浮宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('卢浮宫', '法国', '法兰西岛', 'Paris', '第一区', '卢浮宫杜乐丽花园', 48.8606, 2.3376, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/66/Louvre_Museum_2019.jpg/800px-Louvre_Museum_2019.jpg', '世界四大博物馆之一，蒙娜丽莎和维纳斯雕像所在地', 17.00, '成人17欧元', '优点：馆藏丰富，艺术品珍贵，建筑精美；缺点：面积大需体力，周二闭馆', 'https://www.xiaohongshu.com/explore/卢浮宫攻略,https://www.xiaohongshu.com/explore/蒙娜丽莎', '博物馆', 4.8, 14500, true);

-- 凯旋门
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('凯旋门', '法国', '法兰西岛', 'Paris', '第八区', '戴高乐广场', 48.8738, 2.2950, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/85/Arc_de_Triomphe_2019.jpg/800px-Arc_de_Triomphe_2019.jpg', '巴黎地标，拿破仑为纪念胜利而建', 13.00, '成人13欧元', '优点：巴黎全景，香榭丽舍大街起点，历史意义；缺点：登顶较累，周边交通复杂', 'https://www.xiaohongshu.com/explore/凯旋门攻略,https://www.xiaohongshu.com/explore/凯旋门夜景', '历史古迹', 4.6, 12800, true);

-- 巴黎圣母院
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('巴黎圣母院', '法国', '法兰西岛', 'Paris', '第四区', '西岱岛', 48.8530, 2.3499, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Notre_Dame_de_Paris_2019.jpg/800px-Notre_Dame_de_Paris_2019.jpg', '哥特式教堂典范，雨果笔下的钟楼怪人发生地', 0.00, '免费参观，火灾后修复中', '优点：建筑壮观，哥特式精美，塞纳河畔；缺点：火灾后关闭，修复中无法进入', 'https://www.xiaohongshu.com/explore/巴黎圣母院攻略,https://www.xiaohongshu.com/explore/圣母院修复', '宗教文化', 4.5, 11500, true);

-- 香榭丽舍大街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('香榭丽舍大街', '法国', '法兰西岛', 'Paris', '第八区', '协和广场至凯旋门', 48.8698, 2.3078, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Champs_Elysees_2019.jpg/800px-Champs_Elysees_2019.jpg', '世界最美大街之一，奢侈品品牌和咖啡馆聚集', 0.00, '免费开放', '优点：购物天堂，咖啡馆氛围好，夜景繁华；缺点：消费水平高，游客众多', 'https://www.xiaohongshu.com/explore/香榭丽舍攻略,https://www.xiaohongshu.com/explore/香榭丽舍购物', '文化街区', 4.5, 13200, true);

-- 凡尔赛宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('凡尔赛宫', '法国', '法兰西岛', 'Paris', '凡尔赛', '凡尔赛宫广场', 48.8049, 2.1204, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/66/Palace_of_Versailles_2019.jpg/800px-Palace_of_Versailles_2019.jpg', '法国王宫，镜厅和花园闻名，世界文化遗产', 21.00, '成人21欧元，含花园', '优点：皇家气派，镜厅震撼，花园优美；缺点：位置较远，门票贵，人多', 'https://www.xiaohongshu.com/explore/凡尔赛宫攻略,https://www.xiaohongshu.com/explore/凡尔赛镜厅', '历史古迹', 4.7, 10800, true);

-- 蒙马特高地
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('蒙马特高地', '法国', '法兰西岛', 'Paris', '第十八区', '蒙马特', 48.8867, 2.3431, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Montmartre_2019.jpg/800px-Montmartre_2019.jpg', '巴黎艺术家聚集地，圣心大教堂和画家广场闻名', 0.00, '免费开放', '优点：艺术氛围浓厚，画家广场有趣，巴黎全景；缺点：坡度较陡，小偷较多', 'https://www.xiaohongshu.com/explore/蒙马特攻略,https://www.xiaohongshu.com/explore/画家广场', '文化街区', 4.6, 9500, true);

-- 塞纳河
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('塞纳河', '法国', '法兰西岛', 'Paris', '巴黎市区', '横穿巴黎市区', 48.8566, 2.3522, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Seine_River_2019.jpg/800px-Seine_River_2019.jpg', '巴黎的母亲河，游船欣赏两岸风光', 15.00, '游船15欧元起', '优点：河景优美，游船浪漫，两岸古迹众多；缺点：游船时间固定，冬季较冷', 'https://www.xiaohongshu.com/explore/塞纳河攻略,https://www.xiaohongshu.com/explore/塞纳河游船', '自然风景', 4.7, 11200, true);

-- 奥赛博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('奥赛博物馆', '法国', '法兰西岛', 'Paris', '第七区', '塞纳河畔', 48.8600, 2.3266, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Musee_dOrsay_2019.jpg/800px-Musee_dOrsay_2019.jpg', '印象派艺术殿堂，莫奈、梵高作品丰富', 16.00, '成人16欧元', '优点：印象派珍品多，建筑精美，塞纳河畔；缺点：周一闭馆，面积大需体力', 'https://www.xiaohongshu.com/explore/奥赛博物馆攻略,https://www.xiaohongshu.com/explore/印象派展览', '博物馆', 4.7, 8900, true);

-- 圣心大教堂
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('圣心大教堂', '法国', '法兰西岛', 'Paris', '第十八区', '蒙马特高地', 48.8867, 2.3431, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Sacre_Coeur_2019.jpg/800px-Sacre_Coeur_2019.jpg', '巴黎地标，白色圆顶的罗马式教堂', 0.00, '免费参观，圆顶另收费', '优点：巴黎全景，建筑精美，蒙马特氛围；缺点：坡度较陡，小偷较多', 'https://www.xiaohongshu.com/explore/圣心大教堂攻略,https://www.xiaohongshu.com/explore/圣心大教堂全景', '宗教文化', 4.6, 10500, true);

-- 蓬皮杜中心
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('蓬皮杜中心', '法国', '法兰西岛', 'Paris', '第四区', '蓬皮杜中心广场', 48.8606, 2.3522, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Centre_Pompidou_2019.jpg/800px-Centre_Pompidou_2019.jpg', '现代艺术博物馆，外露管道的后现代建筑', 15.00, '成人15欧元', '优点：现代艺术丰富，建筑独特，展览前卫；缺点：部分展览难懂，周二闭馆', 'https://www.xiaohongshu.com/explore/蓬皮杜攻略,https://www.xiaohongshu.com/explore/现代艺术', '博物馆', 4.4, 7600, true);

-- 拉丁区
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('拉丁区', '法国', '法兰西岛', 'Paris', '第五区', '塞纳河左岸', 48.8496, 2.3451, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Latin_Quarter_2019.jpg/800px-Latin_Quarter_2019.jpg', '巴黎学生区，咖啡馆和书店聚集', 0.00, '免费开放', '优点：学术氛围浓厚，咖啡馆有趣，美食丰富；缺点：街道狭窄，游客众多', 'https://www.xiaohongshu.com/explore/拉丁区攻略,https://www.xiaohongshu.com/explore/拉丁区咖啡馆', '文化街区', 4.5, 8200, true);

-- ============ 新加坡 (Singapore, Singapore) ============

-- 鱼尾狮公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('鱼尾狮公园', '新加坡', '新加坡', 'Singapore', '市中心', '富勒顿路', 1.2864, 103.8545, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Merlion_Park_2019.jpg/800px-Merlion_Park_2019.jpg', '新加坡地标，鱼尾狮雕像喷水是必拍照景点', 0.00, '免费开放', '优点：新加坡象征，拍照打卡，滨海湾景；缺点：人多拥挤，周边商业配套少', 'https://www.xiaohongshu.com/explore/鱼尾狮攻略,https://www.xiaohongshu.com/explore/鱼尾狮拍照', '现代建筑', 4.5, 14200, true);

-- 滨海湾花园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('滨海湾花园', '新加坡', '新加坡', 'Singapore', '市中心', '滨海湾南', 1.2816, 103.8636, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Gardens_by_the_Bay_2019.jpg/800px-Gardens_by_the_Bay_2019.jpg', '未来主义花园，超级树和花穹是标志性景观', 28.00, '成人28新加坡元，含两个温室', '优点：建筑独特，夜景壮观，花卉丰富；缺点：门票贵，排队时间长', 'https://www.xiaohongshu.com/explore/滨海湾花园攻略,https://www.xiaohongshu.com/explore/超级树夜景', '自然风景', 4.7, 13500, true);

-- 圣淘沙岛
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('圣淘沙岛', '新加坡', '新加坡', 'Singapore', '圣淘沙', '圣淘沙岛', 1.2590, 103.8230, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Sentosa_Island_2019.jpg/800px-Sentosa_Island_2019.jpg', '新加坡度假胜地，环球影城和水上乐园闻名', 0.00, '免费进入，景点另收费', '优点：娱乐设施丰富，海滩优美，适合亲子；缺点：消费水平高，周末人多', 'https://www.xiaohongshu.com/explore/圣淘沙攻略,https://www.xiaohongshu.com/explore/圣淘沙海滩', '主题乐园', 4.6, 12800, true);

-- 新加坡动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('新加坡动物园', '新加坡', '新加坡', 'Singapore', '万礼', '万礼路80号', 1.4049, 103.7890, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Singapore_Zoo_2019.jpg/800px-Singapore_Zoo_2019.jpg', '世界最佳热带动物园，开放式展示闻名', 40.00, '成人40新加坡元', '优点：动物种类多，环境自然，表演精彩；缺点：位置较远，门票贵', 'https://www.xiaohongshu.com/explore/新加坡动物园攻略,https://www.xiaohongshu.com/explore/动物表演', '亲子游乐', 4.6, 9800, true);

-- 夜间野生动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('夜间野生动物园', '新加坡', '新加坡', 'Singapore', '万礼', '万礼路80号', 1.4049, 103.7890, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Night_Safari_2019.jpg/800px-Night_Safari_2019.jpg', '世界首个夜间动物园，夜间观赏动物', 48.00, '成人48新加坡元', '优点：夜间体验独特，动物活跃，氛围神秘；缺点：门票贵，位置较远', 'https://www.xiaohongshu.com/explore/夜间动物园攻略,https://www.xiaohongshu.com/explore/夜间动物', '亲子游乐', 4.5, 8500, true);

-- 乌节路
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('乌节路', '新加坡', '新加坡', 'Singapore', '乌节', '乌节路', 1.3040, 103.8318, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Orchard_Road_2019.jpg/800px-Orchard_Road_2019.jpg', '新加坡购物街，百货公司和奢侈品店聚集', 0.00, '免费开放', '优点：购物天堂，品牌齐全，交通便利；缺点：消费水平高，周末人多', 'https://www.xiaohongshu.com/explore/乌节路攻略,https://www.xiaohongshu.com/explore/乌节路购物', '文化街区', 4.4, 11200, true);

-- 牛车水
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('牛车水', '新加坡', '新加坡', 'Singapore', '牛车水', '新桥路', 1.2839, 103.8437, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Chinatown_Singapore_2019.jpg/800px-Chinatown_Singapore_2019.jpg', '新加坡唐人街，华人文化和美食聚集地', 0.00, '免费开放', '优点：华人文化浓厚，美食丰富，夜市热闹；缺点：商业化严重，游客众多', 'https://www.xiaohongshu.com/explore/牛车水攻略,https://www.xiaohongshu.com/explore/牛车水美食', '文化街区', 4.5, 10500, true);

-- 小印度
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('小印度', '新加坡', '新加坡', 'Singapore', '小印度', '实龙岗路', 1.3090, 103.8490, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Little_India_Singapore_2019.jpg/800px-Little_India_Singapore_2019.jpg', '印度文化区，寺庙和香料店闻名', 0.00, '免费开放', '优点：印度文化浓厚，色彩丰富，美食地道；缺点：街道狭窄，气味较重', 'https://www.xiaohongshu.com/explore/小印度攻略,https://www.xiaohongshu.com/explore/小印度寺庙', '文化街区', 4.3, 7600, true);

-- 甘榜格南
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('甘榜格南', '新加坡', '新加坡', 'Singapore', '甘榜格南', '阿拉伯街', 1.3010, 103.8570, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Kampong_Glam_2019.jpg/800px-Kampong_Glam_2019.jpg', '马来和阿拉伯文化区，苏丹回教堂闻名', 0.00, '免费开放', '优点：文化多元，色彩丰富，美食地道；缺点：街道狭窄，游客众多', 'https://www.xiaohongshu.com/explore/甘榜格南攻略,https://www.xiaohongshu.com/explore/苏丹回教堂', '文化街区', 4.4, 8200, true);

-- 新加坡摩天轮
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('新加坡摩天轮', '新加坡', '新加坡', 'Singapore', '市中心', '滨海中心', 1.2890, 103.8636, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Singapore_Flyer_2019.jpg/800px-Singapore_Flyer_2019.jpg', '世界最大的摩天轮之一，高165米', 33.00, '成人33新加坡元', '优点：新加坡全景，夜景壮观，滨海湾景；缺点：门票贵，排队时间长', 'https://www.xiaohongshu.com/explore/新加坡摩天轮攻略,https://www.xiaohongshu.com/explore/摩天轮夜景', '现代建筑', 4.5, 9500, true);

-- 滨海艺术中心
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('滨海艺术中心', '新加坡', '新加坡', 'Singapore', '市中心', '滨海湾', 1.2864, 103.8545, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Esplanade_2019.jpg/800px-Esplanade_2019.jpg', '新加坡表演艺术中心，榴莲壳建筑闻名', 0.00, '外部免费，演出另收费', '优点：建筑独特，夜景美丽，滨海湾景；缺点：内部参观受限，演出票价高', 'https://www.xiaohongshu.com/explore/滨海艺术中心攻略,https://www.xiaohongshu.com/explore/榴莲壳建筑', '现代建筑', 4.4, 7800, true);

-- ============ 泰国曼谷 (Bangkok, Thailand) ============

-- 大皇宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大皇宫', '泰国', '曼谷', 'Bangkok', '帕那空', '那瑞司宛路', 13.4500, 100.4913, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Grand_Palace_Bangkok_2019.jpg/800px-Grand_Palace_Bangkok_2019.jpg', '泰国王宫，玉佛寺所在地，金碧辉煌的建筑群', 500.00, '成人500泰铢', '优点：建筑壮观，金碧辉煌，历史底蕴；缺点：人多拥挤，需着正装，周边骗子多', 'https://www.xiaohongshu.com/explore/大皇宫攻略,https://www.xiaohongshu.com/explore/玉佛寺', '历史古迹', 4.6, 14500, true);

-- 卧佛寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('卧佛寺', '泰国', '曼谷', 'Bangkok', '帕那空', '大皇宫旁', 13.4440, 100.4910, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Wat_Pho_2019.jpg/800px-Wat_Pho_2019.jpg', '曼谷最古老的寺庙，46米长的卧佛闻名', 200.00, '成人200泰铢', '优点：卧佛震撼，按摩学校正宗，历史底蕴；缺点：人多拥挤，需着正装', 'https://www.xiaohongshu.com/explore/卧佛寺攻略,https://www.xiaohongshu.com/explore/卧佛拍照', '宗教文化', 4.7, 12800, true);

-- 郑王庙
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('郑王庙', '泰国', '曼谷', 'Bangkok', '曼谷艾', '湄南河西岸', 13.4440, 100.4910, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Wat_Arun_2019.jpg/800px-Wat_Arun_2019.jpg', '湄南河畔的寺庙，白色佛塔闻名', 100.00, '成人100泰铢', '优点：建筑精美，湄南河景，日落最美；缺点：需渡河，周边商业少', 'https://www.xiaohongshu.com/explore/郑王庙攻略,https://www.xiaohongshu.com/explore/郑王庙日落', '宗教文化', 4.6, 11500, true);

-- 考山路
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('考山路', '泰国', '曼谷', 'Bangkok', '帕那空', '考山路', 13.7563, 100.4975, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Khao_San_Road_2019.jpg/800px-Khao_San_Road_2019.jpg', '背包客天堂，夜生活丰富', 0.00, '免费开放', '优点：夜生活丰富，美食便宜，氛围热闹；缺点：街道狭窄，人多拥挤，小偷多', 'https://www.xiaohongshu.com/explore/考山路攻略,https://www.xiaohongshu.com/explore/考山路夜生活', '文化街区', 4.4, 10200, true);

-- 暹罗广场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('暹罗广场', '泰国', '曼谷', 'Bangkok', '巴吞旺', '拉玛一世路', 13.7463, 100.5347, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Siam_Square_2019.jpg/800px-Siam_Square_2019.jpg', '曼谷购物中心，年轻人聚集地', 0.00, '免费开放', '优点：购物方便，美食丰富，交通便利；缺点：人多拥挤，消费水平高', 'https://www.xiaohongshu.com/explore/暹罗广场攻略,https://www.xiaohongshu.com/explore/暹罗广场购物', '文化街区', 4.3, 9500, true);

-- 恰图恰周末市场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('恰图恰周末市场', '泰国', '曼谷', 'Bangkok', '恰图恰', '甘烹碧路', 13.7997, 100.5510, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Chatuchak_Market_2019.jpg/800px-Chatuchak_Market_2019.jpg', '世界最大的周末市场，超过15000个摊位', 0.00, '免费开放', '优点：商品丰富，价格便宜，美食地道；缺点：仅周末开放，人多拥挤，天气热', 'https://www.xiaohongshu.com/explore/恰图恰攻略,https://www.xiaohongshu.com/explore/恰图恰购物', '文化街区', 4.5, 8900, true);

-- 湄南河
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('湄南河', '泰国', '曼谷', 'Bangkok', '曼谷市区', '横穿曼谷', 13.7563, 100.5018, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Chao_Phraya_River_2019.jpg/800px-Chao_Phraya_River_2019.jpg', '曼谷的母亲河，游船欣赏两岸风光', 50.00, '游船50泰铢起', '优点：河景优美，寺庙众多，日落最美；缺点：游船时间固定，水质一般', 'https://www.xiaohongshu.com/explore/湄南河攻略,https://www.xiaohongshu.com/explore/湄南河游船', '自然风景', 4.6, 11200, true);

-- 金佛寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('金佛寺', '泰国', '曼谷', 'Bangkok', '三攀他旺', '特拉密特路', 13.7413, 100.5130, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Wat_Traimit_2019.jpg/800px-Wat_Traimit_2019.jpg', '5.5吨重的纯金佛像闻名', 40.00, '成人40泰铢', '优点：金佛震撼，历史底蕴，位置便利；缺点：面积较小，周边商业少', 'https://www.xiaohongshu.com/explore/金佛寺攻略,https://www.xiaohongshu.com/explore/金佛拍照', '宗教文化', 4.5, 7600, true);

-- 皇家田广场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('皇家田广场', '泰国', '曼谷', 'Bangkok', '帕那空', '大皇宫前', 13.7500, 100.4930, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Sanam_Luang_2019.jpg/800px-Sanam_Luang_2019.jpg', '曼谷市中心广场，皇家仪式举办地', 0.00, '免费开放', '优点：历史意义，大皇宫旁，环境开阔；缺点：周边商业少，天气热', 'https://www.xiaohongshu.com/explore/皇家田广场攻略,https://www.xiaohongshu.com/explore/皇家仪式', '文化街区', 4.3, 6800, true);

-- 曼谷海洋世界
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('曼谷海洋世界', '泰国', '曼谷', 'Bangkok', '巴吞旺', '暹罗百丽宫地下', 13.7463, 100.5347, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Sea_Life_Bangkok_2019.jpg/800px-Sea_Life_Bangkok_2019.jpg', '东南亚最大水族馆，海洋生物丰富', 990.00, '成人990泰铢', '优点：海洋生物多，海底隧道震撼，适合亲子；缺点：门票贵，位置在商场内', 'https://www.xiaohongshu.com/explore/曼谷海洋世界攻略,https://www.xiaohongshu.com/explore/海底隧道', '亲子游乐', 4.5, 8500, true);

-- 曼谷艺术文化中心
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('曼谷艺术文化中心', '泰国', '曼谷', 'Bangkok', '巴吞旺', '拉玛一世路', 13.7463, 100.5347, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/BACC_2019.jpg/800px-BACC_2019.jpg', '曼谷当代艺术中心，展览和活动丰富', 0.00, '免费开放', '优点：艺术氛围浓厚，展览前卫，位置便利；缺点：部分展览难懂，周一闭馆', 'https://www.xiaohongshu.com/explore/BACC攻略,https://www.xiaohongshu.com/explore/当代艺术', '博物馆', 4.4, 7200, true);

-- ============ 韩国首尔 (Seoul, South Korea) ============

-- 景福宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('景福宫', '韩国', '首尔特别市', 'Seoul', '钟路区', '世宗大路1-91', 37.5796, 126.9770, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Gyeongbokgung_2019.jpg/800px-Gyeongbokgung_2019.jpg', '朝鲜王朝正宫，首尔最大的古建筑', 3000.00, '成人3000韩元，韩服免费', '优点：历史底蕴深厚，韩服体验佳，守门将换岗；缺点：人多拥挤，部分区域关闭', 'https://www.xiaohongshu.com/explore/景福宫攻略,https://www.xiaohongshu.com/explore/景福宫韩服', '历史古迹', 4.7, 14200, true);

-- 明洞
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('明洞', '韩国', '首尔特别市', 'Seoul', '中区', '明洞街', 37.5636, 126.9860, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Myeongdong_2019.jpg/800px-Myeongdong_2019.jpg', '首尔购物天堂，化妆品和时尚品牌聚集', 0.00, '免费开放', '优点：购物方便，化妆品齐全，美食丰富；缺点：人多拥挤，消费水平高', 'https://www.xiaohongshu.com/explore/明洞攻略,https://www.xiaohongshu.com/explore/明洞购物', '文化街区', 4.5, 13500, true);

-- 南山塔
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南山塔', '韩国', '首尔特别市', 'Seoul', '龙山区', '南山公园路105', 37.5512, 126.9882, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/N_Seoul_Tower_2019.jpg/800px-N_Seoul_Tower_2019.jpg', '首尔地标，高236米的通信塔，夜景浪漫', 16000.00, '成人16000韩元', '优点：首尔全景，夜景浪漫，爱情锁墙；缺点：排队时间长，门票贵', 'https://www.xiaohongshu.com/explore/南山塔攻略,https://www.xiaohongshu.com/explore/南山塔夜景', '现代建筑', 4.6, 12800, true);

-- 北村韩屋村
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('北村韩屋村', '韩国', '首尔特别市', 'Seoul', '钟路区', '嘉会洞', 37.5826, 126.9833, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Bukchon_Hanok_Village_2019.jpg/800px-Bukchon_Hanok_Village_2019.jpg', '传统韩屋聚集地，首尔传统文化体验', 0.00, '免费开放', '优点：韩屋建筑美，传统文化浓厚，拍照出片；缺点：居民区需安静，坡度较陡', 'https://www.xiaohongshu.com/explore/北村攻略,https://www.xiaohongshu.com/explore/韩屋拍照', '文化街区', 4.6, 11500, true);

-- 仁寺洞
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('仁寺洞', '韩国', '首尔特别市', 'Seoul', '钟路区', '仁寺洞街', 37.5746, 126.9857, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Insadong_2019.jpg/800px-Insadong_2019.jpg', '传统文化街区，古董店和茶馆聚集', 0.00, '免费开放', '优点：传统文化浓厚，古董店有趣，美食地道；缺点：街道狭窄，游客众多', 'https://www.xiaohongshu.com/explore/仁寺洞攻略,https://www.xiaohongshu.com/explore/仁寺洞茶馆', '文化街区', 4.5, 9800, true);

-- 东大门
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('东大门', '韩国', '首尔特别市', 'Seoul', '钟路区', '东大门', 37.5713, 127.0098, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Dongdaemun_2019.jpg/800px-Dongdaemun_2019.jpg', '首尔购物区，批发市场和时尚店铺聚集', 0.00, '免费开放', '优点：购物便宜，款式新颖，夜营业；缺点：人多拥挤，质量参差不齐', 'https://www.xiaohongshu.com/explore/东大门攻略,https://www.xiaohongshu.com/explore/东大门购物', '文化街区', 4.4, 10500, true);

-- 乐天世界
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('乐天世界', '韩国', '首尔特别市', 'Seoul', '松坡区', '奥林匹克路240', 37.5111, 127.0980, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Lotte_World_ice_rink.jpg/800px-Lotte_World_ice_rink.jpg', '韩国最大主题乐园，过山车和水上乐园闻名', 56000.00, '成人56000韩元', '优点：游乐设施丰富，适合亲子，表演精彩；缺点：门票贵，排队时间长', 'https://www.xiaohongshu.com/explore/乐天世界攻略,https://www.xiaohongshu.com/explore/过山车', '主题乐园', 4.6, 8900, true);

-- 梨花女子大学
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('梨花女子大学', '韩国', '首尔特别市', 'Seoul', '西大门区', '梨花女大街', 37.5636, 126.9460, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Ewha_Womans_University_%28Seoul%2C_South_Korea%29.jpg/800px-Ewha_Womans_University_%28Seoul%2C_South_Korea%29.jpg', '首尔著名女大，校园和购物街闻名', 0.00, '免费开放', '优点：校园优美，购物街便宜，美食丰富；缺点：周末冷清，部分店铺关门', 'https://www.xiaohongshu.com/explore/梨大攻略,https://www.xiaohongshu.com/explore/梨大购物', '文化街区', 4.4, 8500, true);

-- 弘大
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('弘大', '韩国', '首尔特别市', 'Seoul', '麻浦区', '弘大街', 37.5563, 126.9237, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Hongdae_2019.jpg/800px-Hongdae_2019.jpg', '年轻人聚集地，独立音乐和街头表演闻名', 0.00, '免费开放', '优点：艺术氛围浓厚，街头表演精彩，夜生活丰富；缺点：人多拥挤，噪音较大', 'https://www.xiaohongshu.com/explore/弘大攻略,https://www.xiaohongshu.com/explore/弘大街头表演', '文化街区', 4.5, 11200, true);

-- 清溪川
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('清溪川', '韩国', '首尔特别市', 'Seoul', '中区', '清溪川路', 37.5693, 126.9783, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Cheonggyecheon_2019.jpg/800px-Cheonggyecheon_2019.jpg', '首尔市中心河流，夜景和灯光秀闻名', 0.00, '免费开放', '优点：城市绿洲，夜景美丽，散步舒适；缺点：冬季较冷，部分区域人多', 'https://www.xiaohongshu.com/explore/清溪川攻略,https://www.xiaohongshu.com/explore/清溪川夜景', '自然风景', 4.5, 9500, true);

-- COEX购物中心
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('COEX购物中心', '韩国', '首尔特别市', 'Seoul', '江南区', '永东大路513', 37.5106, 127.0590, 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d9/Seoul_COEX_Mall.jpg/800px-Seoul_COEX_Mall.jpg', '首尔最大地下购物中心，星空图书馆闻名', 0.00, '免费开放', '优点：购物方便，星空图书馆打卡，美食丰富；缺点：面积大易迷路，周末人多', 'https://www.xiaohongshu.com/explore/COEX攻略,https://www.xiaohongshu.com/explore/星空图书馆', '文化街区', 4.4, 8200, true);

-- 昌德宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('昌德宫', '韩国', '首尔特别市', 'Seoul', '钟路区', '栗谷路99', 37.5794, 126.9913, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Changdeokgung_2019.jpg/800px-Changdeokgung_2019.jpg', '朝鲜王朝离宫，后苑秘苑闻名', 5000.00, '成人5000韩元，后苑另付', '优点：历史底蕴，后苑秋色美，建筑精美；缺点：需预约后苑，部分区域关闭', 'https://www.xiaohongshu.com/explore/昌德宫攻略,https://www.xiaohongshu.com/explore/后苑秋色', '历史古迹', 4.6, 7800, true);

-- ============ 阿联酋迪拜 (Dubai, UAE) ============

-- 哈利法塔
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('哈利法塔', '阿联酋', '迪拜', 'Dubai', '市中心', '谢赫穆罕默德·本·拉希德大道', 25.1972, 55.2744, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Burj_Khalifa_2019.jpg/800px-Burj_Khalifa_2019.jpg', '世界最高建筑，高828米，观景台闻名', 169.00, '成人169迪拉姆，124层', '优点：迪拜地标，全景壮观，夜景美丽；缺点：门票贵，排队时间长', 'https://www.xiaohongshu.com/explore/哈利法塔攻略,https://www.xiaohongshu.com/explore/哈利法塔夜景', '现代建筑', 4.7, 14500, true);

-- 帆船酒店
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('帆船酒店', '阿联酋', '迪拜', 'Dubai', '朱美拉', '朱美拉海滩路', 25.1414, 55.1856, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Burj_Al_Arab_2019.jpg/800px-Burj_Al_Arab_2019.jpg', '世界最豪华酒店，帆船造型闻名', 0.00, '外部免费参观，入住需预约', '优点：建筑独特，豪华气派，海滩优美；缺点：入住昂贵，外部参观受限', 'https://www.xiaohongshu.com/explore/帆船酒店攻略,https://www.xiaohongshu.com/explore/帆船酒店拍照', '现代建筑', 4.6, 12800, true);

-- 棕榈岛
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('棕榈岛', '阿联酋', '迪拜', 'Dubai', '棕榈岛', '朱美拉棕榈岛', 25.1124, 55.1390, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Palm_Jumeirah_2019.jpg/800px-Palm_Jumeirah_2019.jpg', '人工岛，棕榈树造型，亚特兰蒂斯酒店闻名', 0.00, '免费开放', '优点：建筑奇迹，海滩优美，酒店豪华；缺点：位置较远，交通不便', 'https://www.xiaohongshu.com/explore/棕榈岛攻略,https://www.xiaohongshu.com/explore/亚特兰蒂斯', '现代建筑', 4.5, 11500, true);

-- 迪拜购物中心
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('迪拜购物中心', '阿联酋', '迪拜', 'Dubai', '市中心', '哈利法塔旁', 25.1985, 55.2796, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Dubai_Mall_2019.jpg/800px-Dubai_Mall_2019.jpg', '世界最大购物中心，水族馆和喷泉闻名', 0.00, '免费开放', '优点：购物天堂，水族馆震撼，喷泉精彩；缺点：面积大易迷路，周末人多', 'https://www.xiaohongshu.com/explore/迪拜购物中心攻略,https://www.xiaohongshu.com/explore/水族馆', '文化街区', 4.6, 13200, true);

-- 迪拜喷泉
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('迪拜喷泉', '阿联酋', '迪拜', 'Dubai', '市中心', '哈利法塔湖', 25.1985, 55.2796, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Dubai_Fountain_2019.jpg/800px-Dubai_Fountain_2019.jpg', '世界最大音乐喷泉，高150米', 0.00, '免费观看', '优点：喷泉壮观，夜景美丽，音乐精彩；缺点：人多拥挤，需提前占位', 'https://www.xiaohongshu.com/explore/迪拜喷泉攻略,https://www.xiaohongshu.com/explore/喷泉夜景', '现代建筑', 4.7, 14200, true);

-- 黄金市场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('黄金市场', '阿联酋', '迪拜', 'Dubai', '德拉', '黄金市场路', 25.2687, 55.2969, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Gold_Souk_2019.jpg/800px-Gold_Souk_2019.jpg', '传统黄金市场，黄金饰品丰富', 0.00, '免费开放', '优点：黄金便宜，款式多样，传统氛围；缺点：可议价，需辨别真假', 'https://www.xiaohongshu.com/explore/黄金市场攻略,https://www.xiaohongshu.com/explore/黄金购物', '文化街区', 4.4, 9800, true);

-- 香料市场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('香料市场', '阿联酋', '迪拜', 'Dubai', '德拉', '香料市场路', 25.2687, 55.2969, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Spice_Souk_2019.jpg/800px-Spice_Souk_2019.jpg', '传统香料市场，香料和干果丰富', 0.00, '免费开放', '优点：香料丰富，传统氛围，可议价；缺点：气味较重，需辨别真假', 'https://www.xiaohongshu.com/explore/香料市场攻略,https://www.xiaohongshu.com/explore/香料购物', '文化街区', 4.3, 8500, true);

-- 迪拜博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('迪拜博物馆', '阿联酋', '迪拜', 'Dubai', '阿尔法希迪', '阿尔法希迪堡', 25.2637, 55.2969, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Dubai_Museum_2019.jpg/800px-Dubai_Museum_2019.jpg', '迪拜历史博物馆，展示传统生活', 3.00, '成人3迪拉姆', '优点：历史底蕴，传统建筑，展品丰富；缺点：面积较小，部分区域关闭', 'https://www.xiaohongshu.com/explore/迪拜博物馆攻略,https://www.xiaohongshu.com/explore/传统生活', '博物馆', 4.4, 7600, true);

-- 朱美拉海滩
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('朱美拉海滩', '阿联酋', '迪拜', 'Dubai', '朱美拉', '朱美拉海滩路', 25.2048, 55.2328, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Jumeirah_Beach_2019.jpg/800px-Jumeirah_Beach_2019.jpg', '迪拜最美丽的海滩，帆船酒店景观', 0.00, '免费开放', '优点：海滩优美，帆船酒店景，适合拍照；缺点：夏季炎热，部分区域收费', 'https://www.xiaohongshu.com/explore/朱美拉海滩攻略,https://www.xiaohongshu.com/explore/帆船酒店景', '自然风景', 4.5, 10500, true);

-- 沙漠冲沙
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('沙漠冲沙', '阿联酋', '迪拜', 'Dubai', '沙漠保护区', '迪拜沙漠', 25.0000, 55.5000, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Desert_Safari_2019.jpg/800px-Desert_Safari_2019.jpg', '沙漠探险活动，冲沙和骆驼骑行', 200.00, '成人200迪拉姆起', '优点：沙漠体验独特，冲沙刺激，日落美丽；缺点：需提前预约，部分人晕车', 'https://www.xiaohongshu.com/explore/沙漠冲沙攻略,https://www.xiaohongshu.com/explore/沙漠日落', '自然风景', 4.6, 9200, true);

-- 迪拜奇迹花园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('迪拜奇迹花园', '阿联酋', '迪拜', 'Dubai', '迪拜乐园', '阿尔瓦尔桑路', 25.0833, 55.1500, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Dubai_Miracle_Garden_2019.jpg/800px-Dubai_Miracle_Garden_2019.jpg', '世界最大的自然花园，花卉造型丰富', 75.00, '成人75迪拉姆', '优点：花卉丰富，造型独特，拍照出片；缺点：仅冬季开放，位置较远', 'https://www.xiaohongshu.com/explore/奇迹花园攻略,https://www.xiaohongshu.com/explore/花卉造型', '自然风景', 4.5, 8200, true);

-- ============ 澳大利亚悉尼 (Sydney, Australia) ============

-- 悉尼歌剧院
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('悉尼歌剧院', '澳大利亚', '新南威尔士州', 'Sydney', '悉尼港', '本尼朗角', -33.8568, 151.2153, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Sydney_Opera_House_2019.jpg/800px-Sydney_Opera_House_2019.jpg', '悉尼地标，世界文化遗产，帆造型闻名', 43.00, '成人43澳元，导览游', '优点：建筑独特，海港景观，演出精彩；缺点：门票贵，内部参观受限', 'https://www.xiaohongshu.com/explore/悉尼歌剧院攻略,https://www.xiaohongshu.com/explore/歌剧院夜景', '现代建筑', 4.7, 14500, true);

-- 海港大桥
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('海港大桥', '澳大利亚', '新南威尔士州', 'Sydney', '悉尼港', '悉尼港', -33.8523, 151.2108, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Sydney_Harbour_Bridge_2019.jpg/800px-Sydney_Harbour_Bridge_2019.jpg', '悉尼地标，世界最大的钢拱桥', 174.00, '成人174澳元，攀桥', '优点：悉尼全景，攀桥刺激，夜景美丽；缺点：门票贵，需提前预约', 'https://www.xiaohongshu.com/explore/海港大桥攻略,https://www.xiaohongshu.com/explore/攀桥', '现代建筑', 4.6, 12800, true);

-- 邦迪海滩
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('邦迪海滩', '澳大利亚', '新南威尔士州', 'Sydney', '邦迪', '邦迪海滩路', -33.8915, 151.2767, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Bondi_Beach_2019.jpg/800px-Bondi_Beach_2019.jpg', '悉尼最美丽的海滩，冲浪和日光浴胜地', 0.00, '免费开放', '优点：海滩优美，冲浪胜地，氛围轻松；缺点：夏季人多，部分区域不安全', 'https://www.xiaohongshu.com/explore/邦迪海滩攻略,https://www.xiaohongshu.com/explore/冲浪', '自然风景', 4.6, 11500, true);

-- 达令港
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('达令港', '澳大利亚', '新南威尔士州', 'Sydney', '达令港', '达令港路', -33.8733, 151.1963, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Darling_Harbour_2019.jpg/800px-Darling_Harbour_2019.jpg', '悉尼娱乐中心，水族馆和博物馆聚集', 0.00, '免费开放', '优点：夜景美丽，娱乐设施丰富，美食众多；缺点：周末人多，部分设施收费', 'https://www.xiaohongshu.com/explore/达令港攻略,https://www.xiaohongshu.com/explore/达令港夜景', '文化街区', 4.5, 10800, true);

-- 皇家植物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('皇家植物园', '澳大利亚', '新南威尔士州', 'Sydney', '悉尼港', '植物园林路', -33.8642, 151.2166, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Royal_Botanic_Garden_2019.jpg/800px-Royal_Botanic_Garden_2019.jpg', '悉尼市中心植物园，歌剧院景观最佳', 0.00, '免费开放', '优点：植物丰富，歌剧院景，适合散步；缺点：面积大需体力，部分区域关闭', 'https://www.xiaohongshu.com/explore/皇家植物园攻略,https://www.xiaohongshu.com/explore/歌剧院景', '自然风景', 4.6, 9500, true);

-- 悉尼塔
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('悉尼塔', '澳大利亚', '新南威尔士州', 'Sydney', '市中心', '市场街', -33.8713, 151.2083, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Sydney_Tower_2019.jpg/800px-Sydney_Tower_2019.jpg', '悉尼最高点，360度全景', 32.00, '成人32澳元', '优点：悉尼全景，夜景美丽，玻璃地板刺激；缺点：门票贵，排队时间长', 'https://www.xiaohongshu.com/explore/悉尼塔攻略,https://www.xiaohongshu.com/explore/悉尼全景', '现代建筑', 4.4, 8200, true);

-- 悉尼水族馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('悉尼水族馆', '澳大利亚', '新南威尔士州', 'Sydney', '达令港', '达令港路', -33.8733, 151.1963, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Sydney_Aquarium_2019.jpg/800px-Sydney_Aquarium_2019.jpg', '悉尼最大水族馆，海底隧道闻名', 49.99, '成人49.99澳元', '优点：海洋生物多，海底隧道震撼，适合亲子；缺点：门票贵，位置在商场内', 'https://www.xiaohongshu.com/explore/悉尼水族馆攻略,https://www.xiaohongshu.com/explore/海底隧道', '亲子游乐', 4.5, 8900, true);

-- 曼利海滩
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('曼利海滩', '澳大利亚', '新南威尔士州', 'Sydney', '曼利', '曼利海滩路', -33.7967, 151.2833, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Manly_Beach_2019.jpg/800px-Manly_Beach_2019.jpg', '悉尼北部海滩，渡轮体验佳', 0.00, '免费开放', '优点：海滩优美，渡轮体验佳，氛围轻松；缺点：位置较远，交通时间长', 'https://www.xiaohongshu.com/explore/曼利海滩攻略,https://www.xiaohongshu.com/explore/渡轮', '自然风景', 4.5, 7600, true);

-- 蓝山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('蓝山', '澳大利亚', '新南威尔士州', 'Sydney', '蓝山', '蓝山国家公园', -33.7150, 150.3110, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Blue_Mountains_2019.jpg/800px-Blue_Mountains_2019.jpg', '悉尼世界自然遗产，三姐妹峰闻名', 0.00, '免费开放，缆车另收费', '优点：自然景观美，空气清新，徒步佳；缺点：位置较远，需一整天', 'https://www.xiaohongshu.com/explore/蓝山攻略,https://www.xiaohongshu.com/explore/三姐妹峰', '自然风景', 4.7, 10500, true);

-- 悉尼大学
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('悉尼大学', '澳大利亚', '新南威尔士州', 'Sydney', '卡姆珀当', '帕拉马塔路', -33.8885, 151.1873, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/University_of_Sydney_2019.jpg/800px-University_of_Sydney_2019.jpg', '澳大利亚最古老大学，哈利波特楼闻名', 0.00, '免费开放', '优点：校园优美，历史建筑，学术氛围；缺点：周末冷清，部分区域关闭', 'https://www.xiaohongshu.com/explore/悉尼大学攻略,https://www.xiaohongshu.com/explore/哈利波特楼', '文化街区', 4.5, 8200, true);

-- 塔龙加动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('塔龙加动物园', '澳大利亚', '新南威尔士州', 'Sydney', '莫斯曼', '布拉德利角大道', -33.8437, 151.2419, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Taronga_Zoo_2019.jpg/800px-Taronga_Zoo_2019.jpg', '悉尼动物园，渡轮体验佳，考拉和袋鼠', 51.00, '成人51澳元，含渡轮', '优点：动物种类多，渡轮体验佳，歌剧院景；缺点：门票贵，需一整天', 'https://www.xiaohongshu.com/explore/塔龙加动物园攻略,https://www.xiaohongshu.com/explore/考拉', '亲子游乐', 4.6, 9500, true);

-- ============ 美国洛杉矶 (Los Angeles, USA) ============

-- 好莱坞
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('好莱坞', '美国', '加利福尼亚州', 'Los Angeles', '好莱坞', '好莱坞大道', 34.0922, -118.3347, 'https://upload.wikimedia.org/wikipedia/commons/4/44/6th_and_Windsor_view_of_Hollywood_sign.jpg', '世界电影中心，好莱坞标志闻名', 0.00, '免费开放', '优点：电影地标，明星氛围，拍照打卡；缺点：周边较乱，小偷较多', 'https://www.xiaohongshu.com/explore/好莱坞攻略,https://www.xiaohongshu.com/explore/好莱坞标志', '文化街区', 4.4, 13500, true);

-- 星光大道
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('星光大道', '美国', '加利福尼亚州', 'Los Angeles', '好莱坞', '好莱坞大道', 34.1016, -118.3267, 'https://upload.wikimedia.org/wikipedia/commons/3/32/1993_walk_of_fame_michael_jackson.jpg', '好莱坞明星手印大道，2000多颗星', 0.00, '免费开放', '优点：明星手印，电影地标，拍照打卡；缺点：周边较乱，小偷较多', 'https://www.xiaohongshu.com/explore/星光大道攻略,https://www.xiaohongshu.com/explore/明星手印', '文化街区', 4.3, 12800, true);

-- 环球影城
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('环球影城', '美国', '加利福尼亚州', 'Los Angeles', '环球城', '环球城广场', 34.1367, -118.3533, 'https://upload.wikimedia.org/wikipedia/commons/5/52/Universal_Studios_Gate_3_Lankershim_2015-04-19.jpg', '好莱坞电影主题乐园，影城之旅闻名', 109.00, '成人109美元起', '优点：电影主题精彩，影城之旅震撼，适合亲子；缺点：门票贵，排队时间长', 'https://www.xiaohongshu.com/explore/环球影城攻略,https://www.xiaohongshu.com/explore/影城之旅', '主题乐园', 4.7, 14200, true);

-- 比弗利山庄
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('比弗利山庄', '美国', '加利福尼亚州', 'Los Angeles', '比弗利山庄', '罗迪欧大道', 34.0736, -118.4004, 'https://upload.wikimedia.org/wikipedia/commons/6/6d/170619_Rodeo_Drive.jpg', '富人区，奢侈品购物和明星豪宅', 0.00, '免费开放', '优点：富人区氛围，奢侈品齐全，明星豪宅；缺点：消费水平高，周边商业少', 'https://www.xiaohongshu.com/explore/比弗利山庄攻略,https://www.xiaohongshu.com/explore/明星豪宅', '文化街区', 4.4, 9800, true);

-- 圣莫尼卡海滩
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('圣莫尼卡海滩', '美国', '加利福尼亚州', 'Los Angeles', '圣莫尼卡', '圣莫尼卡码头', 34.0094, -118.4973, 'https://upload.wikimedia.org/wikipedia/commons/0/04/Santa_Monica_Pier%2C_Santa_Monica%2C_California_%286%29_%283124893927%29.jpg', '洛杉矶最美丽的海滩，码头游乐园', 0.00, '免费开放', '优点：海滩优美，码头游乐园，日落最美；缺点：夏季人多，周边停车难', 'https://www.xiaohongshu.com/explore/圣莫尼卡攻略,https://www.xiaohongshu.com/explore/码头日落', '自然风景', 4.6, 11500, true);

-- 格里菲斯天文台
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('格里菲斯天文台', '美国', '加利福尼亚州', 'Los Angeles', '格里菲斯公园', '山顶路2800号', 34.1184, -118.3004, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Griffith_Observatory_2019.jpg/800px-Griffith_Observatory_2019.jpg', '洛杉矶地标，好莱坞标志和夜景最佳', 0.00, '免费开放，天文馆另收费', '优点：洛杉矶全景，夜景壮观，好莱坞标志；缺点：停车难，周末人多', 'https://www.xiaohongshu.com/explore/格里菲斯天文台攻略,https://www.xiaohongshu.com/explore/洛杉矶夜景', '现代建筑', 4.7, 10800, true);

-- 迪士尼乐园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('迪士尼乐园', '美国', '加利福尼亚州', 'Los Angeles', '阿纳海姆', '迪士尼乐园大道1313号', 33.8121, -117.9190, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Disneyland_2019.jpg/800px-Disneyland_2019.jpg', '世界第一座迪士尼乐园，童话世界', 104.00, '成人104美元起', '优点：童话氛围浓厚，项目精彩，烟花秀；缺点：门票贵，排队时间长', 'https://www.xiaohongshu.com/explore/迪士尼乐园攻略,https://www.xiaohongshu.com/explore/烟花秀', '主题乐园', 4.8, 14500, true);

-- 斯台普斯中心
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('斯台普斯中心', '美国', '加利福尼亚州', 'Los Angeles', '市中心', '芝加哥大道1111号', 34.0430, -118.2670, 'https://upload.wikimedia.org/wikipedia/commons/2/28/Crypto.com_Arena_Star_Plaza_entrance.jpg', '湖人队主场，NBA球迷朝圣地', 0.00, '外部免费，比赛票另购', '优点：NBA地标，湖人队主场，氛围热烈；缺点：比赛票贵，周边停车难', 'https://www.xiaohongshu.com/explore/斯台普斯攻略,https://www.xiaohongshu.com/explore/湖人比赛', '现代建筑', 4.5, 8500, true);

-- 盖蒂中心
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('盖蒂中心', '美国', '加利福尼亚州', 'Los Angeles', '布伦特伍德', '盖蒂中心大道1200号', 34.0780, -118.4741, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Getty_Center_2019.jpg/800px-Getty_Center_2019.jpg', '世界最富有的艺术博物馆，建筑精美', 0.00, '免费开放，停车15美元', '优点：艺术品珍贵，建筑精美，花园优美；缺点：位置较远，停车贵', 'https://www.xiaohongshu.com/explore/盖蒂中心攻略,https://www.xiaohongshu.com/explore/艺术展览', '博物馆', 4.7, 9200, true);

-- 洛杉矶县艺术博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('洛杉矶县艺术博物馆', '美国', '加利福尼亚州', 'Los Angeles', '威尔希尔', '威尔希尔大道5905号', 34.0616, -118.3551, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/LACMA_2019.jpg/800px-LACMA_2019.jpg', '美国西部最大艺术博物馆，路灯装置艺术', 25.00, '成人25美元', '优点：艺术品丰富，路灯装置打卡，建筑现代；缺点：部分展览难懂，周一闭馆', 'https://www.xiaohongshu.com/explore/LACMA攻略,https://www.xiaohongshu.com/explore/路灯装置', '博物馆', 4.5, 7800, true);

-- 自然历史博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('自然历史博物馆', '美国', '加利福尼亚州', 'Los Angeles', '世博会公园', '博览会公园大道900号', 34.0140, -118.2880, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Natural_History_Museum_LA_2019.jpg/800px-Natural_History_Museum_LA_2019.jpg', '洛杉矶自然历史博物馆，恐龙化石闻名', 25.00, '成人25美元', '优点：展品丰富，恐龙化石震撼，适合亲子；缺点：面积大需体力，周一闭馆', 'https://www.xiaohongshu.com/explore/自然历史博物馆攻略,https://www.xiaohongshu.com/explore/恐龙化石', '博物馆', 4.6, 8200, true);

-- ============ 意大利罗马 (Rome, Italy) ============

-- 斗兽场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('斗兽场', '意大利', '拉齐奥大区', 'Rome', '罗马市中心', '斗兽场广场1号', 41.8902, 12.4922, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Colosseum_2019.jpg/800px-Colosseum_2019.jpg', '罗马地标，世界最大的古代圆形剧场', 16.00, '成人16欧元，含罗马广场', '优点：历史底蕴深厚，建筑壮观，拍照出片；缺点：人多拥挤，排队时间长', 'https://www.xiaohongshu.com/explore/斗兽场攻略,https://www.xiaohongshu.com/explore/斗兽场夜景', '历史古迹', 4.7, 14800, true);

-- 梵蒂冈
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('梵蒂冈', '意大利', '拉齐奥大区', 'Rome', '梵蒂冈城', '圣彼得广场', 41.9029, 12.4534, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Vatican_City_2019.jpg/800px-Vatican_City_2019.jpg', '世界最小国家，天主教中心，圣彼得大教堂', 0.00, '免费开放，博物馆另收费', '优点：宗教圣地，建筑壮观，博物馆丰富；缺点：人多拥挤，需着正装', 'https://www.xiaohongshu.com/explore/梵蒂冈攻略,https://www.xiaohongshu.com/explore/圣彼得大教堂', '宗教文化', 4.8, 14500, true);

-- 圣彼得大教堂
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('圣彼得大教堂', '意大利', '拉齐奥大区', 'Rome', '梵蒂冈城', '圣彼得广场', 41.9022, 12.4539, 'https://upload.wikimedia.org/wikipedia/commons/2/25/Bas%C3%ADlica_de_San_Pedro%2C_Ciudad_del_Vaticano%2C_2022-09-14%2C_DD_07-09_HDR.jpg', '世界最大的教堂，米开朗基罗的圆顶', 0.00, '免费开放，登圆顶8欧元', '优点：建筑壮观，宗教圣地，米开朗基罗作品；缺点：人多拥挤，需着正装', 'https://www.xiaohongshu.com/explore/圣彼得大教堂攻略,https://www.xiaohongshu.com/explore/圆顶全景', '宗教文化', 4.8, 14200, true);

-- 特莱维喷泉
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('特莱维喷泉', '意大利', '拉齐奥大区', 'Rome', '罗马市中心', '特莱维广场', 41.9009, 12.4833, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Trevi_Fountain_2019.jpg/800px-Trevi_Fountain_2019.jpg', '罗马最大喷泉，许愿池闻名', 0.00, '免费开放', '优点：建筑精美，许愿池浪漫，夜景美丽；缺点：人多拥挤，小偷较多', 'https://www.xiaohongshu.com/explore/特莱维喷泉攻略,https://www.xiaohongshu.com/explore/许愿池', '历史古迹', 4.6, 13500, true);

-- 西班牙广场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('西班牙广场', '意大利', '拉齐奥大区', 'Rome', '罗马市中心', '西班牙广场', 41.9059, 12.4823, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Spanish_Steps_2019.jpg/800px-Spanish_Steps_2019.jpg', '罗马著名广场，西班牙阶梯闻名', 0.00, '免费开放', '优点：建筑精美，阶梯壮观，购物方便；缺点：人多拥挤，禁止坐阶梯', 'https://www.xiaohongshu.com/explore/西班牙广场攻略,https://www.xiaohongshu.com/explore/西班牙阶梯', '历史古迹', 4.5, 12800, true);

-- 万神殿
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('万神殿', '意大利', '拉齐奥大区', 'Rome', '罗马市中心', '罗通达广场', 41.8986, 12.4769, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Pantheon_Rome_2019.jpg/800px-Pantheon_Rome_2019.jpg', '古罗马神庙，圆顶建筑典范', 0.00, '免费开放', '优点：历史底蕴深厚，圆顶壮观，免费参观；缺点：人多拥挤，周边商业少', 'https://www.xiaohongshu.com/explore/万神殿攻略,https://www.xiaohongshu.com/explore/圆顶', '历史古迹', 4.7, 11500, true);

-- 罗马广场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('罗马广场', '意大利', '拉齐奥大区', 'Rome', '罗马市中心', '斗兽场旁', 41.8902, 12.4892, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Roman_Forum_2019.jpg/800px-Roman_Forum_2019.jpg', '古罗马中心，神庙和凯旋门遗迹', 16.00, '含斗兽场联票', '优点：历史底蕴深厚，遗迹壮观，拍照出片；缺点：人多拥挤，需导游讲解', 'https://www.xiaohongshu.com/explore/罗马广场攻略,https://www.xiaohongshu.com/explore/遗迹', '历史古迹', 4.6, 10800, true);

-- 西斯廷教堂
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('西斯廷教堂', '意大利', '拉齐奥大区', 'Rome', '梵蒂冈城', '梵蒂冈博物馆内', 41.9029, 12.4534, 'https://upload.wikimedia.org/wikipedia/commons/d/db/Lightmatter_Sistine_Chapel_ceiling.jpg', '米开朗基罗的《创世纪》和《最后的审判》', 17.00, '含梵蒂冈博物馆联票', '优点：艺术品珍贵，天顶画震撼，宗教圣地；缺点：人多拥挤，禁止拍照', 'https://www.xiaohongshu.com/explore/西斯廷教堂攻略,https://www.xiaohongshu.com/explore/创世纪', '博物馆', 4.8, 11200, true);

-- 纳沃纳广场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('纳沃纳广场', '意大利', '拉齐奥大区', 'Rome', '罗马市中心', '纳沃纳广场', 41.8992, 12.4731, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Piazza_Navona_2019.jpg/800px-Piazza_Navona_2019.jpg', '罗马最美丽的广场，四河喷泉闻名', 0.00, '免费开放', '优点：建筑精美，喷泉壮观，咖啡馆氛围好；缺点：人多拥挤，周边商业多', 'https://www.xiaohongshu.com/explore/纳沃纳广场攻略,https://www.xiaohongshu.com/explore/四河喷泉', '文化街区', 4.6, 9800, true);

-- 博尔盖塞美术馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('博尔盖塞美术馆', '意大利', '拉齐奥大区', 'Rome', '罗马市中心', '博尔盖塞美术馆广场5号', 41.9142, 12.4913, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Borghese_Gallery_2019.jpg/800px-Borghese_Gallery_2019.jpg', '贝尼尼雕塑和卡拉瓦乔画作收藏', 13.00, '成人13欧元，需预约', '优点：艺术品珍贵，贝尼尼雕塑震撼，花园优美；缺点：需提前预约，参观限时', 'https://www.xiaohongshu.com/explore/博尔盖塞攻略,https://www.xiaohongshu.com/explore/贝尼尼雕塑', '博物馆', 4.7, 8500, true);

-- 真理之口
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('真理之口', '意大利', '拉齐奥大区', 'Rome', '罗马市中心', '科斯梅丁圣母教堂', 41.8889, 12.4813, 'https://upload.wikimedia.org/wikipedia/commons/f/fc/Mouth_of_Truth.png', '古罗马大理石面具，罗马假日取景地', 0.00, '免费参观', '优点：历史意义，电影取景地，拍照打卡；缺点：排队时间长，周边商业少', 'https://www.xiaohongshu.com/explore/真理之口攻略,https://www.xiaohongshu.com/explore/罗马假日', '历史古迹', 4.4, 7600, true);

-- ============ 西班牙巴塞罗那 (Barcelona, Spain) ============

-- 圣家堂
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('圣家堂', '西班牙', '加泰罗尼亚', 'Barcelona', '扩展区', '马略卡街401号', 41.4036, 2.1744, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Sagrada_Familia_2019.jpg/800px-Sagrada_Familia_2019.jpg', '高迪的未完成杰作，世界文化遗产', 26.00, '成人26欧元，含登塔', '优点：建筑壮观，高迪作品，光影美丽；缺点：门票贵，排队时间长，未完工', 'https://www.xiaohongshu.com/explore/圣家堂攻略,https://www.xiaohongshu.com/explore/高迪建筑', '宗教文化', 4.8, 14500, true);

-- 桂尔公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('桂尔公园', '西班牙', '加泰罗尼亚', 'Barcelona', '格拉西亚', '奥洛特路', 41.4145, 2.1527, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Park_Guell_2019.jpg/800px-Park_Guell_2019.jpg', '高迪的童话公园，马赛克艺术闻名', 10.00, '成人10欧元', '优点：建筑独特，马赛克精美，巴塞罗那全景；缺点：门票贵，位置较远', 'https://www.xiaohongshu.com/explore/桂尔公园攻略,https://www.xiaohongshu.com/explore/马赛克', '自然风景', 4.7, 12800, true);

-- 米拉之家
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('米拉之家', '西班牙', '加泰罗尼亚', 'Barcelona', '扩展区', '普罗旺斯街261-265号', 41.3953, 2.1642, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Casa_Mila_2019.jpg/800px-Casa_Mila_2019.jpg', '高迪的公寓建筑，波浪形外观', 25.00, '成人25欧元', '优点：建筑独特，屋顶露台美，高迪作品；缺点：门票贵，内部参观受限', 'https://www.xiaohongshu.com/explore/米拉之家攻略,https://www.xiaohongshu.com/explore/屋顶露台', '现代建筑', 4.6, 11500, true);

-- 巴特罗之家
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('巴特罗之家', '西班牙', '加泰罗尼亚', 'Barcelona', '扩展区', '格拉西亚大道43号', 41.3916, 2.1650, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Casa_Batllo_2019.jpg/800px-Casa_Batllo_2019.jpg', '高迪的童话公寓，龙背屋顶闻名', 35.00, '成人35欧元', '优点：建筑奇幻，色彩丰富，高迪作品；缺点：门票贵，参观时间短', 'https://www.xiaohongshu.com/explore/巴特罗之家攻略,https://www.xiaohongshu.com/explore/龙背屋顶', '现代建筑', 4.7, 10800, true);

-- 兰布拉大道
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('兰布拉大道', '西班牙', '加泰罗尼亚', 'Barcelona', '老城区', '兰布拉大道', 41.3815, 2.1719, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/La_Rambla_2019.jpg/800px-La_Rambla_2019.jpg', '巴塞罗那最著名的步行街，波盖利亚市场', 0.00, '免费开放', '优点：氛围热闹，街头表演，美食丰富；缺点：人多拥挤，小偷较多', 'https://www.xiaohongshu.com/explore/兰布拉大道攻略,https://www.xiaohongshu.com/explore/波盖利亚市场', '文化街区', 4.5, 13200, true);

-- 哥特区
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('哥特区', '西班牙', '加泰罗尼亚', 'Barcelona', '老城区', '哥特区', 41.3833, 2.1761, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Gothic_Quarter_2019.jpg/800px-Gothic_Quarter_2019.jpg', '巴塞罗那最古老的街区，中世纪建筑', 0.00, '免费开放', '优点：历史底蕴深厚，小巷有趣，教堂精美；缺点：街道狭窄，小偷较多', 'https://www.xiaohongshu.com/explore/哥特区攻略,https://www.xiaohongshu.com/explore/中世纪建筑', '文化街区', 4.6, 11500, true);

-- 蒙锥克山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('蒙锥克山', '西班牙', '加泰罗尼亚', 'Barcelona', '蒙锥克', '蒙锥克山', 41.3633, 2.1579, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Montjuic_2019.jpg/800px-Montjuic_2019.jpg', '巴塞罗那山丘，魔法喷泉和奥林匹克体育场', 0.00, '免费开放', '优点：巴塞罗那全景，魔法喷泉夜景，博物馆多；缺点：需缆车或步行，部分区域关闭', 'https://www.xiaohongshu.com/explore/蒙锥克山攻略,https://www.xiaohongshu.com/explore/魔法喷泉', '自然风景', 4.5, 9800, true);

-- 巴塞罗那海滩
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('巴塞罗那海滩', '西班牙', '加泰罗尼亚', 'Barcelona', '海滩区', '巴塞罗内塔', 41.3784, 2.1925, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Barcelona_Beach_2019.jpg/800px-Barcelona_Beach_2019.jpg', '地中海海滩，阳光和沙滩', 0.00, '免费开放', '优点：海滩优美，地中海风光，氛围轻松；缺点：夏季人多，小偷较多', 'https://www.xiaohongshu.com/explore/巴塞罗那海滩攻略,https://www.xiaohongshu.com/explore/地中海', '自然风景', 4.4, 10500, true);

-- 诺坎普球场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('诺坎普球场', '西班牙', '加泰罗尼亚', 'Barcelona', '莱斯科特', '阿里斯蒂德·马约尔街', 41.3809, 2.1228, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Camp_Nou_2019.jpg/800px-Camp_Nou_2019.jpg', '巴塞罗那主场，欧洲最大足球场', 26.00, '成人26欧元，参观游', '优点：足球圣地，博物馆丰富，氛围热烈；缺点：比赛日门票贵，参观受限', 'https://www.xiaohongshu.com/explore/诺坎普攻略,https://www.xiaohongshu.com/explore/巴萨比赛', '现代建筑', 4.6, 8900, true);

-- 毕加索博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('毕加索博物馆', '西班牙', '加泰罗尼亚', 'Barcelona', '老城区', '蒙卡达街15-23号', 41.3851, 2.1810, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Picasso_Museum_2019.jpg/800px-Picasso_Museum_2019.jpg', '毕加索早期作品收藏，中世纪宫殿', 12.00, '成人12欧元', '优点：艺术品珍贵，建筑精美，毕加索早期作品；缺点：部分展览难懂，周一闭馆', 'https://www.xiaohongshu.com/explore/毕加索博物馆攻略,https://www.xiaohongshu.com/explore/毕加索作品', '博物馆', 4.5, 7800, true);

-- 加泰罗尼亚音乐宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('加泰罗尼亚音乐宫', '西班牙', '加泰罗尼亚', 'Barcelona', '老城区', '帕劳街', 41.3879, 2.1731, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Palau_de_la_Musica_2019.jpg/800px-Palau_de_la_Musica_2019.jpg', '现代主义建筑典范，音乐厅精美', 20.00, '成人20欧元，导览游', '优点：建筑壮观，彩色玻璃美，音乐氛围；缺点：参观时间短，演出票贵', 'https://www.xiaohongshu.com/explore/音乐宫攻略,https://www.xiaohongshu.com/explore/彩色玻璃', '现代建筑', 4.6, 8200, true);

-- ============ 土耳其伊斯坦布尔 (Istanbul, Turkey) ============

-- 圣索菲亚大教堂
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('圣索菲亚大教堂', '土耳其', '伊斯坦布尔', 'Istanbul', '法提赫', '苏丹艾哈迈德广场', 41.0086, 28.9802, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Hagia_Sophia_2019.jpg/800px-Hagia_Sophia_2019.jpg', '拜占庭建筑杰作，世界文化遗产', 0.00, '免费参观，需排队', '优点：历史底蕴深厚，建筑壮观，马赛克精美；缺点：人多拥挤，需着正装', 'https://www.xiaohongshu.com/explore/圣索菲亚攻略,https://www.xiaohongshu.com/explore/拜占庭建筑', '宗教文化', 4.8, 14800, true);

-- 蓝色清真寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('蓝色清真寺', '土耳其', '伊斯坦布尔', 'Istanbul', '法提赫', '阿特梅丹路', 41.0054, 28.9768, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/77/Blue_Mosque_Courtyard_Dusk_Wikimedia_Commons.jpg/800px-Blue_Mosque_Courtyard_Dusk_Wikimedia_Commons.jpg', '奥斯曼建筑杰作，蓝色瓷砖闻名', 0.00, '免费参观，礼拜时间关闭', '优点：建筑精美，蓝色瓷砖美，宗教氛围；缺点：需着正装，礼拜时间关闭', 'https://www.xiaohongshu.com/explore/蓝色清真寺攻略,https://www.xiaohongshu.com/explore/蓝色瓷砖', '宗教文化', 4.7, 13500, true);

-- 托普卡帕宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('托普卡帕宫', '土耳其', '伊斯坦布尔', 'Istanbul', '法提赫', '坎库尔塔兰路', 41.0115, 28.9833, 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/36/Istanbul_asv2020-02_img25_Topkap%C4%B1_Palace.jpg/800px-Istanbul_asv2020-02_img25_Topkap%C4%B1_Palace.jpg', '奥斯曼帝国皇宫，珍宝和后宫闻名', 100.00, '成人100里拉，后宫另付', '优点：历史底蕴深厚，珍宝丰富，博斯普鲁斯景；缺点：面积大需体力，后宫另付费', 'https://www.xiaohongshu.com/explore/托普卡帕宫攻略,https://www.xiaohongshu.com/explore/后宫', '历史古迹', 4.7, 12800, true);

-- 大巴扎
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大巴扎', '土耳其', '伊斯坦布尔', 'Istanbul', '法提赫', '大巴扎街', 41.0105, 28.9681, 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d7/Turkey-03307_-_Grand_Bazaar_Entrance_%2811313016555%29.jpg/800px-Turkey-03307_-_Grand_Bazaar_Entrance_%2811313016555%29.jpg', '世界最大室内市场，4000多家店铺', 0.00, '免费开放', '优点：商品丰富，传统氛围，可议价；缺点：人多拥挤，需辨别真假', 'https://www.xiaohongshu.com/explore/大巴扎攻略,https://www.xiaohongshu.com/explore/购物', '文化街区', 4.5, 14200, true);

-- 博斯普鲁斯海峡
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('博斯普鲁斯海峡', '土耳其', '伊斯坦布尔', 'Istanbul', '伊斯坦布尔', '海峡游船', 41.0902, 29.0200, 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c8/Bosporus_Strait_and_Istanbul%2C_Turkey.jpeg/800px-Bosporus_Strait_and_Istanbul%2C_Turkey.jpeg', '连接欧亚的海峡，游船欣赏两岸风光', 25.00, '游船25里拉起', '优点：欧亚风光，海景优美，日落最美；缺点：游船时间固定，冬季较冷', 'https://www.xiaohongshu.com/explore/博斯普鲁斯攻略,https://www.xiaohongshu.com/explore/海峡游船', '自然风景', 4.7, 11500, true);

-- 地下水宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('地下水宫', '土耳其', '伊斯坦布尔', 'Istanbul', '法提赫', '耶雷巴坦路1/3', 41.0083, 28.9783, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/82/Basilica_Cistern%2C_Constantinople.jpg/800px-Basilica_Cistern%2C_Constantinople.jpg', '拜占庭时期地下蓄水池，美杜莎头像', 30.00, '成人30里拉', '优点：建筑独特，氛围神秘，美杜莎头像；缺点：光线较暗，人多拥挤', 'https://www.xiaohongshu.com/explore/地下水宫攻略,https://www.xiaohongshu.com/explore/美杜莎', '历史古迹', 4.6, 10800, true);

-- 独立大街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('独立大街', '土耳其', '伊斯坦布尔', 'Istanbul', '贝伊奥卢', '独立大街', 41.0369, 28.9792, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/78/%C4%B0stiklal_Caddesi.JPG/800px-%C4%B0stiklal_Caddesi.JPG', '伊斯坦布尔的香榭丽舍，购物和餐饮', 0.00, '免费开放', '优点：购物方便，美食丰富，氛围热闹；缺点：人多拥挤，小偷较多', 'https://www.xiaohongshu.com/explore/独立大街攻略,https://www.xiaohongshu.com/explore/购物', '文化街区', 4.4, 12500, true);

-- 加拉太塔
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('加拉太塔', '土耳其', '伊斯坦布尔', 'Istanbul', '贝伊奥卢', '加拉太塔街', 41.0256, 28.9742, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1f/Istanbul_Galata_Tower_IMG_8211_1920.jpg/800px-Istanbul_Galata_Tower_IMG_8211_1920.jpg', '中世纪石塔，伊斯坦布尔全景', 25.00, '成人25里拉', '优点：伊斯坦布尔全景，夜景美丽，历史建筑；缺点：排队时间长，顶部空间小', 'https://www.xiaohongshu.com/explore/加拉太塔攻略,https://www.xiaohongshu.com/explore/全景', '历史古迹', 4.5, 9800, true);

-- 多尔玛巴赫切宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('多尔玛巴赫切宫', '土耳其', '伊斯坦布尔', 'Istanbul', '贝西克塔斯', '多尔玛巴赫切路', 41.0394, 29.0019, 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/fa/Dolmabahce_Palace_Istanbul.jpg/800px-Dolmabahce_Palace_Istanbul.jpg', '奥斯曼晚期皇宫，欧洲风格建筑', 60.00, '成人60里拉，萨拉姆勒克另付', '优点：建筑豪华，博斯普鲁斯景，水晶吊灯；缺点：门票贵，需导游讲解', 'https://www.xiaohongshu.com/explore/多尔玛巴赫切宫攻略,https://www.xiaohongshu.com/explore/水晶吊灯', '历史古迹', 4.6, 8500, true);

-- 苏丹艾哈迈德区
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('苏丹艾哈迈德区', '土耳其', '伊斯坦布尔', 'Istanbul', '法提赫', '苏丹艾哈迈德', 41.0082, 28.9785, 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d4/Sultanahmet_Square_%28Hippodrome%29%2C_Istanbul.jpg/800px-Sultanahmet_Square_%28Hippodrome%29%2C_Istanbul.jpg', '伊斯坦布尔老城区，历史建筑集中', 0.00, '免费开放', '优点：历史底蕴深厚，建筑集中，拍照出片；缺点：人多拥挤，周边商业多', 'https://www.xiaohongshu.com/explore/苏丹艾哈迈德攻略,https://www.xiaohongshu.com/explore/老城区', '文化街区', 4.6, 11200, true);

-- ============ 俄罗斯莫斯科 (Moscow, Russia) ============

-- 红场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('红场', '俄罗斯', '莫斯科', 'Moscow', '中央区', '红场', 55.7539, 37.6208, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/85/Saint_Basil%27s_Cathedral_and_the_Red_Square.jpg/800px-Saint_Basil%27s_Cathedral_and_the_Red_Square.jpg', '莫斯科中心广场，克里姆林宫和圣瓦西里大教堂', 0.00, '免费开放', '优点：历史地标，建筑壮观，夜景美丽；缺点：人多拥挤，冬季寒冷', 'https://www.xiaohongshu.com/explore/红场攻略,https://www.xiaohongshu.com/explore/红场夜景', '文化街区', 4.7, 14500, true);

-- 克里姆林宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('克里姆林宫', '俄罗斯', '莫斯科', 'Moscow', '中央区', '克里姆林宫', 55.7520, 37.6175, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Kremlin_2019.jpg/800px-Kremlin_2019.jpg', '俄罗斯总统府，武器库和钻石基金', 700.00, '成人700卢布，武器库另付', '优点：历史底蕴深厚，建筑壮观，珍宝丰富；缺点：门票贵，需导游讲解', 'https://www.xiaohongshu.com/explore/克里姆林宫攻略,https://www.xiaohongshu.com/explore/武器库', '历史古迹', 4.8, 13800, true);

-- 圣瓦西里大教堂
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('圣瓦西里大教堂', '俄罗斯', '莫斯科', 'Moscow', '中央区', '红场', 55.7525, 37.6231, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Saint_Basils_Cathedral_2019.jpg/800px-Saint_Basils_Cathedral_2019.jpg', '红场标志性建筑，洋葱头圆顶', 350.00, '成人350卢布', '优点：建筑独特，色彩丰富，红场地标；缺点：内部空间小，排队时间长', 'https://www.xiaohongshu.com/explore/圣瓦西里攻略,https://www.xiaohongshu.com/explore/洋葱头圆顶', '宗教文化', 4.7, 12500, true);

-- 特列季亚科夫画廊
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('特列季亚科夫画廊', '俄罗斯', '莫斯科', 'Moscow', '中央区', '拉夫鲁申斯基巷10号', 55.7415, 37.6208, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Tretyakov_Gallery_2019.jpg/800px-Tretyakov_Gallery_2019.jpg', '俄罗斯艺术博物馆，巡回展览画派', 500.00, '成人500卢布', '优点：艺术品珍贵，俄罗斯画派丰富，建筑精美；缺点：周一闭馆，部分展览难懂', 'https://www.xiaohongshu.com/explore/特列季亚科夫攻略,https://www.xiaohongshu.com/explore/俄罗斯画派', '博物馆', 4.7, 9800, true);

-- 莫斯科大剧院
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('莫斯科大剧院', '俄罗斯', '莫斯科', 'Moscow', '中央区', '剧院广场1号', 55.7601, 37.6186, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Bolshoi_Theatre_2019.jpg/800px-Bolshoi_Theatre_2019.jpg', '世界最著名的芭蕾舞剧院', 1500.00, '票价1500-10000卢布', '优点：芭蕾舞精彩，建筑豪华，历史底蕴；缺点：票价贵，需提前订票', 'https://www.xiaohongshu.com/explore/大剧院攻略,https://www.xiaohongshu.com/explore/芭蕾舞', '文化艺术', 4.8, 8500, true);

-- 麻雀山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('麻雀山', '俄罗斯', '莫斯科', 'Moscow', '中央区', '麻雀山', 55.7107, 37.5445, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/41/Vorobyovy_Gory_%28Sparrow_Hills%29._Moscow%2C_Russia.jpg/800px-Vorobyovy_Gory_%28Sparrow_Hills%29._Moscow%2C_Russia.jpg', '莫斯科最高点，莫斯科大学和观景台', 0.00, '免费开放', '优点：莫斯科全景，莫斯科大学建筑，夜景美丽；缺点：位置较远，冬季寒冷', 'https://www.xiaohongshu.com/explore/麻雀山攻略,https://www.xiaohongshu.com/explore/莫斯科全景', '自然风景', 4.5, 10500, true);

-- 阿尔巴特街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('阿尔巴特街', '俄罗斯', '莫斯科', 'Moscow', '中央区', '阿尔巴特街', 55.7520, 37.5931, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/98/Arbat_Street_in_MSK.jpg/800px-Arbat_Street_in_MSK.jpg', '莫斯科最著名的步行街，艺术家和街头表演', 0.00, '免费开放', '优点：艺术氛围浓厚，街头表演，纪念品丰富；缺点：商业化严重，游客众多', 'https://www.xiaohongshu.com/explore/阿尔巴特街攻略,https://www.xiaohongshu.com/explore/街头表演', '文化街区', 4.4, 11200, true);

-- 莫斯科地铁
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('莫斯科地铁', '俄罗斯', '莫斯科', 'Moscow', '莫斯科市区', '地铁各站', 55.7558, 37.6173, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Moscow_Metro_2019.jpg/800px-Moscow_Metro_2019.jpg', '世界最美丽的地铁，宫殿式车站', 57.00, '单次57卢布', '优点：车站精美，壁画和吊灯，交通便利；缺点：高峰期拥挤，部分站点深', 'https://www.xiaohongshu.com/explore/莫斯科地铁攻略,https://www.xiaohongshu.com/explore/最美车站', '现代建筑', 4.6, 9500, true);

-- 基督救世主大教堂
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('基督救世主大教堂', '俄罗斯', '莫斯科', 'Moscow', '中央区', '沃尔洪卡街15号', 55.7446, 37.6056, 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/28/Moscow_-_Cathedral_of_Christ_the_Saviour.jpg/800px-Moscow_-_Cathedral_of_Christ_the_Saviour.jpg', '莫斯科主教座堂，金色圆顶', 0.00, '免费参观', '优点：建筑壮观，金色圆顶，宗教氛围；缺点：内部参观受限，需着正装', 'https://www.xiaohongshu.com/explore/救世主大教堂攻略,https://www.xiaohongshu.com/explore/金色圆顶', '宗教文化', 4.6, 8200, true);

-- 高尔基公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('高尔基公园', '俄罗斯', '莫斯科', 'Moscow', '中央区', '克里姆斯基瓦尔路9号', 55.7312, 37.6019, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Gorky_Park_2019.jpg/800px-Gorky_Park_2019.jpg', '莫斯科市中心公园，休闲和娱乐', 0.00, '免费开放', '优点：城市绿洲，休闲设施，夏季活动；缺点：冬季较冷，部分区域关闭', 'https://www.xiaohongshu.com/explore/高尔基公园攻略,https://www.xiaohongshu.com/explore/夏季活动', '自然风景', 4.4, 7600, true);

-- ============ 德国柏林 (Berlin, Germany) ============

-- 勃兰登堡门
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('勃兰登堡门', '德国', '柏林', 'Berlin', '米特区', '巴黎广场', 52.5163, 13.3777, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Brandenburg_Gate_2019.jpg/800px-Brandenburg_Gate_2019.jpg', '柏林地标，德国统一的象征', 0.00, '免费开放', '优点：历史地标，建筑壮观，夜景美丽；缺点：人多拥挤，周边商业多', 'https://www.xiaohongshu.com/explore/勃兰登堡门攻略,https://www.xiaohongshu.com/explore/勃兰登堡门夜景', '历史古迹', 4.7, 14200, true);

-- 柏林墙
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('柏林墙', '德国', '柏林', 'Berlin', '米特区', ' Bernauer Straße', 52.5352, 13.3901, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/96/Bundesarchiv_B_145_Bild-F088809-0033%2C_Berlin%2C_East_Side_Gallery.jpg/800px-Bundesarchiv_B_145_Bild-F088809-0033%2C_Berlin%2C_East_Side_Gallery.jpg', '冷战象征，东边画廊和纪念中心', 0.00, '免费开放', '优点：历史意义深远，涂鸦艺术，纪念中心；缺点：部分区域较远，需步行', 'https://www.xiaohongshu.com/explore/柏林墙攻略,https://www.xiaohongshu.com/explore/东边画廊', '历史古迹', 4.6, 12800, true);

-- 博物馆岛
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('博物馆岛', '德国', '柏林', 'Berlin', '米特区', '博物馆岛', 52.5193, 13.3996, 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3a/Museumsinsel_Berlin.jpg/800px-Museumsinsel_Berlin.jpg', '世界文化遗产，五座博物馆聚集', 19.00, '成人19欧元，联票', '优点：博物馆丰富，艺术品珍贵，建筑精美；缺点：面积大需体力，周一闭馆', 'https://www.xiaohongshu.com/explore/博物馆岛攻略,https://www.xiaohongshu.com/explore/博物馆联票', '博物馆', 4.7, 11500, true);

-- 夏洛滕堡宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('夏洛滕堡宫', '德国', '柏林', 'Berlin', '夏洛滕堡', '夏洛滕堡宫路1号', 52.5206, 13.2941, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Charlottenburg_Palace_2019.jpg/800px-Charlottenburg_Palace_2019.jpg', '柏林最大的霍亨索伦宫殿，巴洛克风格', 18.00, '成人18欧元，花园另付', '优点：建筑豪华，花园优美，历史底蕴；缺点：位置较远，门票贵', 'https://www.xiaohongshu.com/explore/夏洛滕堡宫攻略,https://www.xiaohongshu.com/explore/花园', '历史古迹', 4.6, 9800, true);

-- 菩提树下大街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('菩提树下大街', '德国', '柏林', 'Berlin', '米特区', '菩提树下大街', 52.5169, 13.3889, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Unter_den_Linden_2019.jpg/800px-Unter_den_Linden_2019.jpg', '柏林最著名的林荫大道，历史建筑', 0.00, '免费开放', '优点：历史建筑集中，散步舒适，文化氛围；缺点：部分区域施工，游客众多', 'https://www.xiaohongshu.com/explore/菩提树下大街攻略,https://www.xiaohongshu.com/explore/历史建筑', '文化街区', 4.5, 10500, true);

-- 波茨坦广场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('波茨坦广场', '德国', '柏林', 'Berlin', '米特区', '波茨坦广场', 52.5096, 13.3761, 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/02/Potsdamer_Platz%2C_Berlin%2C_151024%2C_ako.jpg/800px-Potsdamer_Platz%2C_Berlin%2C_151024%2C_ako.jpg', '柏林现代中心，索尼中心和购物中心', 0.00, '免费开放', '优点：现代建筑，购物方便，夜景美丽；缺点：商业化严重，游客众多', 'https://www.xiaohongshu.com/explore/波茨坦广场攻略,https://www.xiaohongshu.com/explore/索尼中心', '现代建筑', 4.4, 11200, true);

-- 柏林大教堂
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('柏林大教堂', '德国', '柏林', 'Berlin', '米特区', '教堂广场', 52.5193, 13.4015, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/54/Berlin_Cathedral_altar_area.JPG/800px-Berlin_Cathedral_altar_area.JPG', '柏林主教座堂，圆顶建筑', 9.00, '成人9欧元', '优点：建筑壮观，圆顶精美，博物馆岛景；缺点：内部参观受限，登顶较累', 'https://www.xiaohongshu.com/explore/柏林大教堂攻略,https://www.xiaohongshu.com/explore/圆顶', '宗教文化', 4.5, 8500, true);

-- 佩加蒙博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('佩加蒙博物馆', '德国', '柏林', 'Berlin', '米特区', '博物馆岛', 52.5213, 13.3974, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Pergamon_Museum_2019.jpg/800px-Pergamon_Museum_2019.jpg', '古代建筑收藏，巴比伦门和佩加蒙祭坛', 19.00, '成人19欧元，含博物馆岛联票', '优点：古代建筑震撼，展品珍贵，建筑精美；缺点：部分区域关闭，周一闭馆', 'https://www.xiaohongshu.com/explore/佩加蒙攻略,https://www.xiaohongshu.com/explore/巴比伦门', '博物馆', 4.7, 9200, true);

-- 库达姆大街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('库达姆大街', '德国', '柏林', 'Berlin', '夏洛滕堡', '库达姆大街', 52.5045, 13.3319, 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/07/U-Bahn_Berlin_Kurf%C3%BCrstendamm_U1.jpg/800px-U-Bahn_Berlin_Kurf%C3%BCrstendamm_U1.jpg', '西柏林购物街，百货公司和品牌店', 0.00, '免费开放', '优点：购物方便，品牌齐全，咖啡馆多；缺点：消费水平高，周末人多', 'https://www.xiaohongshu.com/explore/库达姆大街攻略,https://www.xiaohongshu.com/explore/购物', '文化街区', 4.3, 10800, true);

-- 蒂尔加滕公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('蒂尔加滕公园', '德国', '柏林', 'Berlin', '米特区', '蒂尔加滕', 52.5145, 13.3503, 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/21/Siegessaeule_Aussicht_10-13_img3_Potsdamer_Platz.jpg/800px-Siegessaeule_Aussicht_10-13_img3_Potsdamer_Platz.jpg', '柏林最大的公园，胜利柱和动物园', 0.00, '免费开放', '优点：城市绿洲，胜利柱景观，适合散步；缺点：面积大易迷路，部分区域不安全', 'https://www.xiaohongshu.com/explore/蒂尔加滕攻略,https://www.xiaohongshu.com/explore/胜利柱', '自然风景', 4.5, 9500, true);