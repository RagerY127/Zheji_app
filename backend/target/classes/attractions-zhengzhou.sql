-- 郑州景点初始数据
-- 包含18个郑州热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 少林寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('少林寺', '中国', '河南省', '郑州', '登封市', '河南省登封市嵩山少林寺', 34.506342, 112.935678, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Shaolin_Temple_2019.jpg/800px-Shaolin_Temple_2019.jpg', '中国佛教禅宗祖庭，天下武功出少林，世界文化遗产', 80.00, '统一80元/人，含三皇寨', '优点：武术表演精彩，禅宗祖庭底蕴深厚，塔林壮观；缺点：商业化严重，节假日人多，景区交通车需另付费', 'https://www.xiaohongshu.com/explore/少林寺攻略,https://www.xiaohongshu.com/explore/少林寺武术', '历史古迹', 4.7, 12450, true);

-- 嵩山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('嵩山', '中国', '河南省', '郑州', '登封市', '河南省登封市嵩山风景区', 34.485234, 112.952759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Songshan_Mountain_2019.jpg/800px-Songshan_Mountain_2019.jpg', '五岳之中岳，道教圣地，世界地质公园', 80.00, '统一80元/人，含少林寺', '优点：山势雄伟，文化底蕴深厚，三皇寨险峻；缺点：爬山较累，需一整天，交通不便', 'https://www.xiaohongshu.com/explore/嵩山攻略,https://www.xiaohongshu.com/explore/嵩山三皇寨', '自然风景', 4.6, 8920, true);

-- 河南博物院
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('河南博物院', '中国', '河南省', '郑州', '金水区', '河南省郑州市金水区农业路8号', 34.792234, 113.656759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Henan_Museum_2019.jpg/800px-Henan_Museum_2019.jpg', '中国八大博物馆之一，馆藏文物17万余件', 0.00, '免费，需提前预约', '优点：馆藏丰富，贾湖骨笛、莲鹤方壶等国宝必看；缺点：需提前抢票，周一闭馆，人多', 'https://www.xiaohongshu.com/explore/河南博物院攻略,https://www.xiaohongshu.com/explore/河南博物院国宝', '博物馆', 4.8, 9870, true);

-- 郑州方特欢乐世界
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('郑州方特欢乐世界', '中国', '河南省', '郑州', '中牟县', '河南省郑州市中牟县郑开大道与人文路交叉口', 34.765234, 113.825759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6a/Fantawild_Adventure_2019.jpg/800px-Fantawild_Adventure_2019.jpg', '大型高科技主题乐园，有东方梦幻乐园之称', 280.00, '标准票280元，小童老人票199元', '优点：项目刺激，适合年轻人，夜景美；缺点：节假日排队时间长，部分项目身高限制', 'https://www.xiaohongshu.com/explore/郑州方特攻略,https://www.xiaohongshu.com/explore/方特欢乐世界', '主题乐园', 4.5, 7650, true);

-- 郑州方特梦幻王国
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('郑州方特梦幻王国', '中国', '河南省', '郑州', '中牟县', '河南省郑州市中牟县郑开大道', 34.763234, 113.823759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Fantawild_Dreamland_2019.jpg/800px-Fantawild_Dreamland_2019.jpg', '以中国神话为主题的大型主题乐园，适合亲子', 280.00, '标准票280元，小童老人票199元', '优点：适合亲子，中国风主题，表演精彩；缺点：节假日人多，部分项目刺激度一般', 'https://www.xiaohongshu.com/explore/方特梦幻王国攻略,https://www.xiaohongshu.com/explore/方特亲子', '主题乐园', 4.4, 6540, true);

-- 郑州海昌海洋公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('郑州海昌海洋公园', '中国', '河南省', '郑州', '中牟县', '河南省郑州市中牟县郑开大道', 34.761234, 113.821759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Haichang_Ocean_Park_2019.jpg/800px-Haichang_Ocean_Park_2019.jpg', '大型海洋主题公园，有海豚、企鹅等海洋生物', 280.00, '标准票280元，小童老人票199元', '优点：海洋动物丰富，表演精彩，适合亲子；缺点：门票较贵，节假日人多，部分场馆较小', 'https://www.xiaohongshu.com/explore/郑州海昌攻略,https://www.xiaohongshu.com/explore/海昌海洋公园', '主题乐园', 4.3, 5890, true);

-- 康百万庄园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('康百万庄园', '中国', '河南省', '郑州', '巩义市', '河南省巩义市康店镇庄园路59号', 34.785234, 112.985759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Kang_Million_Manor_2019.jpg/800px-Kang_Million_Manor_2019.jpg', '全国重点文物保护单位，豫商精神家园', 50.00, '统一50元/人', '优点：建筑精美，历史底蕴深厚，雕刻精美；缺点：位置较远，知名度不高，游客较少', 'https://www.xiaohongshu.com/explore/康百万庄园攻略,https://www.xiaohongshu.com/explore/康百万庄园建筑', '历史古迹', 4.5, 3450, true);

-- 黄帝故里
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('黄帝故里', '中国', '河南省', '郑州', '新郑市', '河南省新郑市轩辕路1号', 34.395234, 113.735759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6a/Yellow_Emperor_Hometown_2019.jpg/800px-Yellow_Emperor_Hometown_2019.jpg', '中华人文始祖轩辕黄帝出生创业建都之地', 0.00, '免费开放', '优点：文化底蕴深厚，拜祖圣地，建筑宏伟；缺点：商业化一般，周边配套设施少', 'https://www.xiaohongshu.com/explore/黄帝故里攻略,https://www.xiaohongshu.com/explore/黄帝故里拜祖', '历史古迹', 4.4, 4560, true);

-- 郑州黄河风景名胜区
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('郑州黄河风景名胜区', '中国', '河南省', '郑州', '惠济区', '河南省郑州市惠济区江山路', 34.915234, 113.625759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Yellow_River_Scenic_Area_2019.jpg/800px-Yellow_River_Scenic_Area_2019.jpg', '黄河中下游分界线，有炎黄二帝巨型塑像', 60.00, '统一60元/人', '优点：黄河壮观，炎黄二帝像震撼，气垫船好玩；缺点：景区较大需坐车，部分区域荒凉', 'https://www.xiaohongshu.com/explore/黄河风景区攻略,https://www.xiaohongshu.com/explore/黄河炎黄二帝', '自然风景', 4.5, 6780, true);

-- 二七纪念塔
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('二七纪念塔', '中国', '河南省', '郑州', '二七区', '河南省郑州市二七区二七广场', 34.748234, 113.656759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/February_Seventh_Tower_2019.jpg/800px-February_Seventh_Tower_2019.jpg', '为纪念二七大罢工而建，郑州地标建筑', 0.00, '免费开放', '优点：郑州地标，历史意义重大，夜景美；缺点：内部展览一般，周边商业嘈杂', 'https://www.xiaohongshu.com/explore/二七塔攻略,https://www.xiaohongshu.com/explore/二七塔夜景', '历史古迹', 4.3, 5230, true);

-- 紫荆山公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('紫荆山公园', '中国', '河南省', '郑州', '金水区', '河南省郑州市金水区紫荆山路', 34.765234, 113.665759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Zijingshan_Park_2019.jpg/800px-Zijingshan_Park_2019.jpg', '郑州市中心公园，紫荆花闻名', 0.00, '免费开放', '优点：位置便利，紫荆花美，适合休闲；缺点：面积较小，设施老旧', 'https://www.xiaohongshu.com/explore/紫荆山公园攻略,https://www.xiaohongshu.com/explore/紫荆山紫荆花', '自然风景', 4.2, 3890, true);

-- 郑州动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('郑州动物园', '中国', '河南省', '郑州', '金水区', '河南省郑州市金水区花园路102号', 34.785234, 113.675759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6a/Zhengzhou_Zoo_2019.jpg/800px-Zhengzhou_Zoo_2019.jpg', '河南省唯一的专业动物园，动物种类丰富', 30.00, '统一30元/人', '优点：动物种类多，适合亲子，位置便利；缺点：部分场馆老旧，面积较小', 'https://www.xiaohongshu.com/explore/郑州动物园攻略,https://www.xiaohongshu.com/explore/郑州动物园亲子', '亲子游乐', 4.3, 4560, true);

-- 郑州植物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('郑州植物园', '中国', '河南省', '郑州', '中原区', '河南省郑州市中原区西四环', 34.755234, 113.545759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Zhengzhou_Botanical_Garden_2019.jpg/800px-Zhengzhou_Botanical_Garden_2019.jpg', '河南省最大的植物园，赏花胜地', 10.00, '统一10元/人', '优点：植物种类丰富，春季花海美，空气清新；缺点：位置较偏，面积较大需步行', 'https://www.xiaohongshu.com/explore/郑州植物园攻略,https://www.xiaohongshu.com/explore/郑州植物园赏花', '自然风景', 4.4, 3450, true);

-- 郑州博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('郑州博物馆', '中国', '河南省', '郑州', '中原区', '河南省郑州市中原区雪松路', 34.775234, 113.565759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Zhengzhou_Museum_2019.jpg/800px-Zhengzhou_Museum_2019.jpg', '综合性地方历史博物馆，展示郑州历史', 0.00, '免费，需预约', '优点：馆藏丰富，免费参观，建筑现代；缺点：知名度不高，游客较少', 'https://www.xiaohongshu.com/explore/郑州博物馆攻略,https://www.xiaohongshu.com/explore/郑州博物馆展览', '博物馆', 4.5, 3230, true);

-- 郑州科技馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('郑州科技馆', '中国', '河南省', '郑州', '中原区', '河南省郑州市中原区雪松路', 34.773234, 113.563759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Zhengzhou_Science_Museum_2019.jpg/800px-Zhengzhou_Science_Museum_2019.jpg', '科普教育基地，互动体验项目丰富', 0.00, '免费，需预约', '优点：互动项目多，适合亲子，寓教于乐；缺点：周一闭馆，部分项目需排队', 'https://www.xiaohongshu.com/explore/郑州科技馆攻略,https://www.xiaohongshu.com/explore/郑州科技馆亲子', '博物馆', 4.3, 2890, true);

-- 建业华谊兄弟电影小镇
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('建业华谊兄弟电影小镇', '中国', '河南省', '郑州', '中牟县', '河南省郑州市中牟县郑开大道', 34.767234, 113.827759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6a/Movie_Town_2019.jpg/800px-Movie_Town_2019.jpg', '电影主题文旅小镇，沉浸式体验', 100.00, '门票100元起，含演出', '优点：拍照出片，演出精彩，沉浸式体验；缺点：商业化严重，部分项目需另付费', 'https://www.xiaohongshu.com/explore/电影小镇攻略,https://www.xiaohongshu.com/explore/电影小镇拍照', '文化街区', 4.4, 5670, true);

-- 只有河南·戏剧幻城
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('只有河南·戏剧幻城', '中国', '河南省', '郑州', '中牟县', '河南省郑州市中牟县郑开大道', 34.769234, 113.829759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Only_Henan_2019.jpg/800px-Only_Henan_2019.jpg', '中国首座全景式全沉浸戏剧主题公园', 290.00, '标准票290元起', '优点：演出震撼，沉浸式体验，河南文化浓厚；缺点：门票较贵，需一整天，位置较偏', 'https://www.xiaohongshu.com/explore/只有河南攻略,https://www.xiaohongshu.com/explore/只有河南演出', '主题乐园', 4.7, 7890, true);

-- 郑州银基动物王国
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('郑州银基动物王国', '中国', '河南省', '郑州', '新密市', '河南省郑州新密市银基国际旅游度假区', 34.525234, 113.455759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Yinji_Animal_Kingdom_2019.jpg/800px-Yinji_Animal_Kingdom_2019.jpg', '大型动物主题乐园，可近距离接触动物', 280.00, '标准票280元，小童老人票199元', '优点：动物互动体验好，适合亲子，设施新；缺点：门票较贵，位置较远，节假日人多', 'https://www.xiaohongshu.com/explore/银基动物王国攻略,https://www.xiaohongshu.com/explore/银基亲子', '主题乐园', 4.5, 6230, true);
