-- 南京景点初始数据
-- 包含18个南京热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 中山陵
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('中山陵', '中国', '江苏省', '南京', '玄武区', '江苏省南京市玄武区石象路7号', 32.062395, 118.859392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Sun_Yat-sen_Mausoleum_2019.jpg/800px-Sun_Yat-sen_Mausoleum_2019.jpg', '中国近代伟大的革命家孙中山先生的陵寝，被誉为"中国近代建筑史上第一陵"', 0.00, '免费，需提前预约', '优点：历史意义深远，建筑宏伟，环境肃穆；缺点：需提前预约，节假日人多，台阶较多', 'https://www.xiaohongshu.com/explore/中山陵攻略,https://www.xiaohongshu.com/explore/中山陵历史', '历史古迹', 4.8, 12450, true);

-- 明孝陵
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('明孝陵', '中国', '江苏省', '南京', '玄武区', '江苏省南京市玄武区紫金山南麓', 32.052395, 118.849392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8f/Ming_Xiaoling_Mausoleum_2019.jpg/800px-Ming_Xiaoling_Mausoleum_2019.jpg', '明朝开国皇帝朱元璋和马皇后的陵墓，世界文化遗产', 70.00, '旺季70元/人，淡季60元', '优点：历史底蕴深厚，神道石像生出片，秋季银杏美；缺点：门票较贵，面积较大需体力', 'https://www.xiaohongshu.com/explore/明孝陵攻略,https://www.xiaohongshu.com/explore/明孝陵神道', '历史古迹', 4.7, 8920, true);

-- 夫子庙
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('夫子庙', '中国', '江苏省', '南京', '秦淮区', '江苏省南京市秦淮区贡院西街', 32.022395, 118.789392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9a/Confucius_Temple_Nanjing_2019.jpg/800px-Confucius_Temple_Nanjing_2019.jpg', '中国四大文庙之一，秦淮河畔的文化商业街区，夜景壮观', 0.00, '免费开放，部分景点收费', '优点：夜景壮观，秦淮河风光美，小吃丰富；缺点：商业化严重，节假日拥挤', 'https://www.xiaohongshu.com/explore/夫子庙攻略,https://www.xiaohongshu.com/explore/夫子庙夜景', '文化街区', 4.6, 11230, true);

-- 总统府
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('总统府', '中国', '江苏省', '南京', '玄武区', '江苏省南京市玄武区长江路292号', 32.045395, 118.787392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/Presidential_Palace_Nanjing_2019.jpg/800px-Presidential_Palace_Nanjing_2019.jpg', '中国近代史上多个重要历史事件的发生地，中西合璧的建筑群', 35.00, '统一35元/人，学生半价', '优点：历史底蕴深厚，建筑精美，园林优美；缺点：旺季人多，部分区域需排队', 'https://www.xiaohongshu.com/explore/总统府攻略,https://www.xiaohongshu.com/explore/总统府历史', '历史古迹', 4.7, 7650, true);

-- 玄武湖
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('玄武湖', '中国', '江苏省', '南京', '玄武区', '江苏省南京市玄武区玄武巷1号', 32.078395, 118.798392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b5/Xuanwu_Lake_2019.jpg/800px-Xuanwu_Lake_2019.jpg', '中国最大的皇家园林湖泊，与钟山风景区一起被誉为南京的"明珠"', 0.00, '免费开放', '优点：湖光山色优美，适合散步骑行，免费参观；缺点：部分区域商业化，旺季人多', 'https://www.xiaohongshu.com/explore/玄武湖攻略,https://www.xiaohongshu.com/explore/玄武湖骑行', '自然风景', 4.6, 9870, true);

-- 南京博物院
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南京博物院', '中国', '江苏省', '南京', '玄武区', '江苏省南京市玄武区中山东路321号', 32.042395, 118.828392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cd/Nanjing_Museum_2019.jpg/800px-Nanjing_Museum_2019.jpg', '中国三大博物馆之一，馆藏文物丰富，展示江苏历史文化', 0.00, '免费，需提前预约', '优点：馆藏丰富，免费参观，展览质量高；缺点：需提前抢票，周一闭馆，安检严格', 'https://www.xiaohongshu.com/explore/南博攻略,https://www.xiaohongshu.com/explore/南博展览', '博物馆', 4.8, 8920, true);

-- 侵华日军南京大屠杀遇难同胞纪念馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('侵华日军南京大屠杀遇难同胞纪念馆', '中国', '江苏省', '南京', '建邺区', '江苏省南京市建邺区水西门大街418号', 32.032395, 118.748392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d5/Nanjing_Massacre_Memorial_Hall_2019.jpg/800px-Nanjing_Massacre_Memorial_Hall_2019.jpg', '纪念南京大屠杀遇难同胞的纪念馆，重要的爱国主义教育基地', 0.00, '免费，需提前预约', '优点：历史教育意义深刻，展览震撼，免费参观；缺点：氛围沉重，需提前预约', 'https://www.xiaohongshu.com/explore/纪念馆攻略,https://www.xiaohongshu.com/explore/纪念馆历史', '博物馆', 4.9, 7650, true);

-- 南京城墙
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南京城墙', '中国', '江苏省', '南京', '玄武区', '江苏省南京市玄武区解放门8号', 32.058395, 118.798392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ef/Nanjing_City_Wall_2019.jpg/800px-Nanjing_City_Wall_2019.jpg', '中国现存规模最大的城墙，世界最长的古代城墙', 50.00, '台城段50元/人，其他段免费', '优点：历史厚重，可骑行或步行，夜景壮观；缺点：部分段需购票，旺季人多', 'https://www.xiaohongshu.com/explore/城墙攻略,https://www.xiaohongshu.com/explore/城墙骑行', '历史古迹', 4.7, 6540, true);

-- 鸡鸣寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('鸡鸣寺', '中国', '江苏省', '南京', '玄武区', '江苏省南京市玄武区鸡鸣寺路1号', 32.058395, 118.798392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f5/Jiming_Temple_2019.jpg/800px-Jiming_Temple_2019.jpg', '南京最古老的梵刹之一，"南朝四百八十寺"之首，春季樱花闻名', 10.00, '统一10元/人', '优点：历史底蕴深厚，樱花季绝美，香火旺盛；缺点：樱花季人极多，面积较小', 'https://www.xiaohongshu.com/explore/鸡鸣寺攻略,https://www.xiaohongshu.com/explore/鸡鸣寺樱花', '宗教文化', 4.7, 8920, true);

-- 栖霞山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('栖霞山', '中国', '江苏省', '南京', '栖霞区', '江苏省南京市栖霞区栖霞街88号', 32.138395, 118.918392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/Qixia_Mountain_2019.jpg/800px-Qixia_Mountain_2019.jpg', '中国四大赏枫胜地之一，秋季红叶闻名，有"六朝胜迹"之称', 40.00, '旺季40元/人，淡季25元', '优点：秋季红叶美，历史悠久，空气清新；缺点：红叶季人极多，位置较远', 'https://www.xiaohongshu.com/explore/栖霞山攻略,https://www.xiaohongshu.com/explore/栖霞山红叶', '自然风景', 4.6, 5670, true);

-- 牛首山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('牛首山', '中国', '江苏省', '南京', '江宁区', '江苏省南京市江宁区牛首山景区', 31.938395, 118.818392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b5/Niushou_Mountain_2019.jpg/800px-Niushou_Mountain_2019.jpg', '南京名胜之一，佛教文化深厚，佛顶宫建筑宏伟', 98.00, '统一98元/人', '优点：佛教文化深厚，佛顶宫壮观，环境清幽；缺点：门票较贵，位置较远', 'https://www.xiaohongshu.com/explore/牛首山攻略,https://www.xiaohongshu.com/explore/牛首山佛顶宫', '宗教文化', 4.6, 4560, true);

-- 南京欢乐谷
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南京欢乐谷', '中国', '江苏省', '南京', '栖霞区', '江苏省南京市栖霞区欢乐谷路8号', 32.128395, 118.898392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cd/Nanjing_Happy_Valley_2019.jpg/800px-Nanjing_Happy_Valley_2019.jpg', '南京市大型主题乐园，拥有众多刺激的游乐设施', 230.00, '全价票230元/人，夜场100元', '优点：游乐设施丰富，适合年轻人和亲子；缺点：门票较贵，节假日排队时间长', 'https://www.xiaohongshu.com/explore/欢乐谷攻略,https://www.xiaohongshu.com/explore/欢乐谷拍照', '主题乐园', 4.4, 6230, true);

-- 南京海底世界
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南京海底世界', '中国', '江苏省', '南京', '浦口区', '江苏省南京市浦口区珍珠街172号', 32.058395, 118.738392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d5/Nanjing_Underwater_World_2019.jpg/800px-Nanjing_Underwater_World_2019.jpg', '南京市大型海洋主题公园，展示海洋生物', 150.00, '全价票150元/人，学生半价', '优点：海洋生物丰富，表演精彩，适合亲子；缺点：门票较贵，部分场馆较小', 'https://www.xiaohongshu.com/explore/海底世界攻略,https://www.xiaohongshu.com/explore/海底世界表演', '亲子游乐', 4.3, 4230, true);

-- 莫愁湖
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('莫愁湖', '中国', '江苏省', '南京', '建邺区', '江苏省南京市建邺区水西门大街264号', 32.032395, 118.758392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ef/Mochou_Lake_2019.jpg/800px-Mochou_Lake_2019.jpg', '南京著名湖泊，有"金陵第一名胜"之称，莫愁女传说发源地', 35.00, '统一35元/人', '优点：湖光山色优美，历史传说动人，适合散步；缺点：面积较小，旺季人多', 'https://www.xiaohongshu.com/explore/莫愁湖攻略,https://www.xiaohongshu.com/explore/莫愁湖传说', '自然风景', 4.5, 3890, true);

-- 阅江楼
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('阅江楼', '中国', '江苏省', '南京', '鼓楼区', '江苏省南京市鼓楼区建宁路202号', 32.088395, 118.738392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f5/Yuejiang_Tower_2019.jpg/800px-Yuejiang_Tower_2019.jpg', '江南三大名楼之一，明代始建，可俯瞰长江美景', 40.00, '统一40元/人', '优点：江景壮观，建筑精美，历史底蕴深厚；缺点：门票较贵，知名度不如其他名楼', 'https://www.xiaohongshu.com/explore/阅江楼攻略,https://www.xiaohongshu.com/explore/阅江楼江景', '历史古迹', 4.5, 3450, true);

-- 雨花台
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('雨花台', '中国', '江苏省', '南京', '雨花台区', '江苏省南京市雨花台区雨花路215号', 32.008395, 118.778392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/Yuhua_Tai_2019.jpg/800px-Yuhua_Tai_2019.jpg', '革命烈士纪念地，新民主主义革命时期中国共产党牺牲人数最多的地方', 0.00, '免费开放', '优点：历史教育意义深刻，环境肃穆，免费参观；缺点：氛围沉重，部分展览较旧', 'https://www.xiaohongshu.com/explore/雨花台攻略,https://www.xiaohongshu.com/explore/雨花台历史', '博物馆', 4.6, 5230, true);

-- 南京长江大桥
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南京长江大桥', '中国', '江苏省', '南京', '鼓楼区', '江苏省南京市鼓楼区滨江大道', 32.098395, 118.728392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b5/Nanjing_Yangtze_River_Bridge_2019.jpg/800px-Nanjing_Yangtze_River_Bridge_2019.jpg', '中国第一座自主设计建造的长江大桥，南京标志性建筑', 0.00, '免费开放', '优点：历史意义深远，夜景壮观，可步行过江；缺点：桥上风大，拍照角度受限', 'https://www.xiaohongshu.com/explore/长江大桥攻略,https://www.xiaohongshu.com/explore/长江大桥夜景', '历史古迹', 4.5, 4560, true);

-- 南京科技馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南京科技馆', '中国', '江苏省', '南京', '雨花台区', '江苏省南京市雨花台区紫荆花路9号', 32.018395, 118.798392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cd/Nanjing_Science_and_Technology_Museum_2019.jpg/800px-Nanjing_Science_and_Technology_Museum_2019.jpg', '南京市大型科普教育基地，互动展览丰富', 0.00, '免费，需预约', '优点：互动展览丰富，适合亲子，免费参观；缺点：需提前预约，周一闭馆', 'https://www.xiaohongshu.com/explore/科技馆攻略,https://www.xiaohongshu.com/explore/科技馆亲子', '博物馆', 4.4, 3230, true);
