-- 厦门景点初始数据
-- 包含18个厦门热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 鼓浪屿
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('鼓浪屿', '中国', '福建省', '厦门', '思明区', '福建省厦门市思明区鼓浪屿', 24.4484, 118.0648, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Gulangyu_Island_2019.jpg/800px-Gulangyu_Island_2019.jpg', '世界文化遗产，万国建筑博览，钢琴之岛，厦门必游景点', 35.00, '船票35元，含往返', '优点：万国建筑博览，文艺小清新，钢琴博物馆，适合漫步拍照；缺点：节假日人多，需提前预约船票，岛上消费较高', 'https://www.xiaohongshu.com/explore/鼓浪屿攻略,https://www.xiaohongshu.com/explore/鼓浪屿拍照', '文化街区', 4.7, 14580, true);

-- 厦门大学
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('厦门大学', '中国', '福建省', '厦门', '思明区', '福建省厦门市思明区思明南路422号', 24.4364, 118.0894, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/Xiamen_University_2019.jpg/800px-Xiamen_University_2019.jpg', '中国最美大学之一，依山傍海，中西结合的建筑风格', 0.00, '免费开放，需预约', '优点：校园环境优美，芙蓉湖打卡，中西建筑结合，适合拍照；缺点：需提前预约，限流参观，教学区保持安静', 'https://www.xiaohongshu.com/explore/厦大攻略,https://www.xiaohongshu.com/explore/厦大拍照', '文化街区', 4.6, 12340, true);

-- 南普陀寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南普陀寺', '中国', '福建省', '厦门', '思明区', '福建省厦门市思明区思明南路515号', 24.4424, 118.0844, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Nanputuo_Temple_2019.jpg/800px-Nanputuo_Temple_2019.jpg', '闽南佛教胜地，千年古刹，香火鼎盛，背山面海', 0.00, '免费开放', '优点：香火旺盛，建筑精美，可登高望远，素斋好吃；缺点：旺季人多，需保持安静，部分区域限流', 'https://www.xiaohongshu.com/explore/南普陀攻略,https://www.xiaohongshu.com/explore/南普陀祈福', '历史古迹', 4.7, 11230, true);

-- 曾厝垵
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('曾厝垵', '中国', '福建省', '厦门', '思明区', '福建省厦门市思明区曾厝垵', 24.4344, 118.0894, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Zengcuoan_2019.jpg/800px-Zengcuoan_2019.jpg', '中国最文艺渔村，文艺小店聚集，美食天堂', 0.00, '免费开放', '优点：文艺小店众多，美食丰富，民宿特色，适合闲逛；缺点：商业化严重，节假日拥挤，部分店铺价格虚高', 'https://www.xiaohongshu.com/explore/曾厝垵攻略,https://www.xiaohongshu.com/explore/曾厝垵美食', '文化街区', 4.4, 13450, true);

-- 环岛路
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('环岛路', '中国', '福建省', '厦门', '思明区', '福建省厦门市思明区环岛路', 24.4364, 118.0994, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Huandao_Road_2019.jpg/800px-Huandao_Road_2019.jpg', '厦门最美海岸线，骑行胜地，海景风光无限', 0.00, '免费开放', '优点：海景优美，适合骑行散步，拍照出片，空气清新；缺点：节假日人多，部分路段较晒，需防晒', 'https://www.xiaohongshu.com/explore/环岛路攻略,https://www.xiaohongshu.com/explore/环岛路骑行', '自然风景', 4.8, 10890, true);

-- 集美学村
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('集美学村', '中国', '福建省', '厦门', '集美区', '福建省厦门市集美区集美学村', 24.5744, 118.0944, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Jimei_School_Village_2019.jpg/800px-Jimei_School_Village_2019.jpg', '陈嘉庚先生创办，中西合璧的建筑群，文化底蕴深厚', 0.00, '免费开放', '优点：建筑独特，文化底蕴深，龙舟池美，适合拍照；缺点：位置较偏，交通不便，部分区域需预约', 'https://www.xiaohongshu.com/explore/集美学村攻略,https://www.xiaohongshu.com/explore/集美学村拍照', '文化街区', 4.5, 7650, true);

-- 厦门园林植物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('厦门园林植物园', '中国', '福建省', '厦门', '思明区', '福建省厦门市思明区虎园路25号', 24.4544, 118.0844, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Xiamen_Botanical_Garden_2019.jpg/800px-Xiamen_Botanical_Garden_2019.jpg', '万石植物园，热带雨林植物丰富，网红打卡地', 30.00, '统一30元/人', '优点：植物种类丰富，雨林世界梦幻，拍照出片，空气清新；缺点：面积大需体力，旺季人多，部分区域较晒', 'https://www.xiaohongshu.com/explore/植物园攻略,https://www.xiaohongshu.com/explore/植物园拍照', '自然风景', 4.6, 9230, true);

-- 胡里山炮台
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('胡里山炮台', '中国', '福建省', '厦门', '思明区', '福建省厦门市思明区虎头山1号', 24.4344, 118.0794, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Hulishan_Fort_2019.jpg/800px-Hulishan_Fort_2019.jpg', '清代海防要塞，世界最大的古海岸炮，历史遗迹', 25.00, '统一25元/人', '优点：历史遗迹，克虏伯大炮震撼，海景优美，教育意义；缺点：面积较小，旺季人多，部分展示较旧', 'https://www.xiaohongshu.com/explore/胡里山攻略,https://www.xiaohongshu.com/explore/胡里山炮台', '历史古迹', 4.5, 6780, true);

-- 中山路步行街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('中山路步行街', '中国', '福建省', '厦门', '思明区', '福建省厦门市思明区中山路', 24.4524, 118.0844, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Zhongshan_Road_2019.jpg/800px-Zhongshan_Road_2019.jpg', '厦门最繁华的商业街，骑楼建筑，购物美食天堂', 0.00, '免费开放', '优点：骑楼建筑美，购物方便，美食众多，夜景好；缺点：节假日拥挤，商业化严重，部分店铺价格高', 'https://www.xiaohongshu.com/explore/中山路攻略,https://www.xiaohongshu.com/explore/中山路美食', '文化街区', 4.3, 11560, true);

-- 厦门方特梦幻王国
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('厦门方特梦幻王国', '中国', '福建省', '厦门', '同安区', '福建省厦门市同安区石浔中路1111号', 24.6244, 118.1544, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Fantawild_Dreamland_2019.jpg/800px-Fantawild_Dreamland_2019.jpg', '大型主题乐园，高科技游乐项目，适合亲子游玩', 280.00, '标准票280元，儿童票180元', '优点：项目丰富，高科技体验，适合亲子，表演精彩；缺点：门票贵，节假日排队久，部分项目刺激', 'https://www.xiaohongshu.com/explore/方特攻略,https://www.xiaohongshu.com/explore/方特拍照', '主题乐园', 4.5, 8230, true);

-- 厦门海底世界
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('厦门海底世界', '中国', '福建省', '厦门', '思明区', '福建省厦门市思明区鼓浪屿', 24.4484, 118.0648, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Xiamen_Undersea_World_2019.jpg/800px-Xiamen_Undersea_World_2019.jpg', '海洋主题馆，海底隧道，海豚表演，亲子好去处', 90.00, '成人票90元，儿童票60元', '优点：海洋生物丰富，海底隧道梦幻，海豚表演精彩；缺点：面积较小，旺季人多，需提前购票', 'https://www.xiaohongshu.com/explore/海底世界攻略,https://www.xiaohongshu.com/explore/海底世界拍照', '主题乐园', 4.4, 5670, true);

-- 观音山梦幻海岸
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('观音山梦幻海岸', '中国', '福建省', '厦门', '思明区', '福建省厦门市思明区观音山', 24.4644, 118.1094, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Guanyinshan_Dream_Coast_2019.jpg/800px-Guanyinshan_Dream_Coast_2019.jpg', '海滨游乐区，沙滩乐园，梦幻主题，适合亲子', 0.00, '免费开放，部分项目收费', '优点：沙滩优美，海景开阔，游乐项目多，适合亲子；缺点：部分项目收费，旺季人多，设施较新', 'https://www.xiaohongshu.com/explore/观音山攻略,https://www.xiaohongshu.com/explore/观音山拍照', '自然风景', 4.5, 6890, true);

-- 五缘湾湿地公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('五缘湾湿地公园', '中国', '福建省', '厦门', '湖里区', '福建省厦门市湖里区五缘湾', 24.4944, 118.1294, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Wuyuanwan_Wetland_Park_2019.jpg/800px-Wuyuanwan_Wetland_Park_2019.jpg', '城市湿地公园，生态保护区，观鸟胜地，休闲好去处', 0.00, '免费开放', '优点：生态环境好，观鸟胜地，适合散步骑行，空气清新；缺点：位置较偏，周边商业少，淡季景色一般', 'https://www.xiaohongshu.com/explore/五缘湾攻略,https://www.xiaohongshu.com/explore/五缘湾观鸟', '自然风景', 4.6, 4560, true);

-- 同安影视城
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('同安影视城', '中国', '福建省', '厦门', '同安区', '福建省厦门市同安区五显镇', 24.6544, 118.1244, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Tongan_Film_City_2019.jpg/800px-Tongan_Film_City_2019.jpg', '仿古建筑群，影视拍摄基地，穿越体验，拍照圣地', 40.00, '统一40元/人', '优点：仿古建筑美，拍照出片，影视体验，适合打卡；缺点：位置较远，面积较小，部分设施较旧', 'https://www.xiaohongshu.com/explore/影视城攻略,https://www.xiaohongshu.com/explore/影视城拍照', '文化街区', 4.3, 3890, true);

-- 日光岩
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('日光岩', '中国', '福建省', '厦门', '思明区', '福建省厦门市思明区鼓浪屿', 24.4484, 118.0648, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Riguangyan_2019.jpg/800px-Riguangyan_2019.jpg', '鼓浪屿最高点，登顶俯瞰全岛，厦门最佳观景点', 50.00, '含在鼓浪屿联票中', '优点：鼓浪屿全景，拍照绝佳，视野开阔，必打卡；缺点：需爬台阶，旺季排队久，空间较小', 'https://www.xiaohongshu.com/explore/日光岩攻略,https://www.xiaohongshu.com/explore/日光岩拍照', '自然风景', 4.7, 9230, true);

-- 菽庄花园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('菽庄花园', '中国', '福建省', '厦门', '思明区', '福建省厦门市思明区鼓浪屿', 24.4484, 118.0648, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Shuzhuang_Garden_2019.jpg/800px-Shuzhuang_Garden_2019.jpg', '鼓浪屿名园，依海建园，藏海于园，精致典雅', 25.00, '含在鼓浪屿联票中', '优点：园林精美，海景融入，钢琴博物馆，适合拍照；缺点：面积较小，旺季人多，需联票参观', 'https://www.xiaohongshu.com/explore/菽庄花园攻略,https://www.xiaohongshu.com/explore/菽庄花园拍照', '皇家园林', 4.6, 7650, true);

-- 皓月园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('皓月园', '中国', '福建省', '厦门', '思明区', '福建省厦门市思明区鼓浪屿', 24.4484, 118.0648, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Haoyue_Garden_2019.jpg/800px-Haoyue_Garden_2019.jpg', '鼓浪屿纪念园，郑成功雕像，海景优美，文化景点', 15.00, '含在鼓浪屿联票中', '优点：郑成功雕像，海景优美，文化底蕴，适合拍照；缺点：面积较小，旺季人多，部分区域较晒', 'https://www.xiaohongshu.com/explore/皓月园攻略,https://www.xiaohongshu.com/explore/皓月园拍照', '历史古迹', 4.5, 5230, true);

-- 厦门科技馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('厦门科技馆', '中国', '福建省', '厦门', '思明区', '福建省厦门市思明区体育路95号', 24.4644, 118.0894, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Xiamen_Science_Museum_2019.jpg/800px-Xiamen_Science_Museum_2019.jpg', '科普教育基地，互动展览，亲子乐园，科技体验', 40.00, '成人票40元，儿童票20元', '优点：互动展览多，亲子体验好，科普教育，适合雨天；缺点：面积较小，旺季人多，部分项目需排队', 'https://www.xiaohongshu.com/explore/科技馆攻略,https://www.xiaohongshu.com/explore/科技馆拍照', '博物馆', 4.4, 4890, true);
