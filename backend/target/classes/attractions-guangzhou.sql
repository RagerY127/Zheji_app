-- 广州景点初始数据
-- 包含18个广州热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 广州塔
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('广州塔', '中国', '广东省', '广州', '海珠区', '广州市海珠区阅江西路222号', 23.1066, 113.3245, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Canton_Tower_2018.jpg/800px-Canton_Tower_2018.jpg', '广州地标建筑，高600米，昵称"小蛮腰"，集观光、餐饮、娱乐于一体', 150.00, '450米观景台150元，488米观景台228元', '优点：广州地标，俯瞰全城，摩天轮刺激；缺点：门票较贵，排队时间长，节假日拥挤', 'https://www.xiaohongshu.com/explore/广州塔攻略,https://www.xiaohongshu.com/explore/广州塔拍照', '现代建筑', 4.6, 14230, true);

-- 白云山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('白云山', '中国', '广东省', '广州', '白云区', '广州市白云区广园中路白云山景区', 23.1686, 113.2735, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Baiyun_Mountain_Guangzhou_2018.jpg/800px-Baiyun_Mountain_Guangzhou_2018.jpg', '广州最高峰，南粤名山之一，素有"羊城第一秀"之称', 5.00, '门票5元，索道另付', '优点：自然风光优美，空气清新，适合登山；缺点：节假日人多，部分区域需另付费', 'https://www.xiaohongshu.com/explore/白云山攻略,https://www.xiaohongshu.com/explore/白云山登山', '自然风景', 4.7, 12450, true);

-- 长隆野生动物世界
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('长隆野生动物世界', '中国', '广东省', '广州', '番禺区', '广州市番禺区汉溪大道长隆旅游度假区', 23.0016, 113.3245, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Chimelong_Safari_Park_2018.jpg/800px-Chimelong_Safari_Park_2018.jpg', '亚洲最大的野生动物主题公园，拥有500多种、2万多只珍稀动物', 300.00, '成人300元，儿童210元', '优点：动物种类丰富，自驾区体验独特，适合亲子；缺点：门票较贵，面积大需体力，节假日人多', 'https://www.xiaohongshu.com/explore/长隆野生动物世界攻略,https://www.xiaohongshu.com/explore/长隆亲子', '主题乐园', 4.8, 15680, true);

-- 陈家祠
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('陈家祠', '中国', '广东省', '广州', '荔湾区', '广州市荔湾区中山七路恩龙里34号', 23.1256, 113.2445, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Chen_Clan_Academy_Guangzhou_2018.jpg/800px-Chen_Clan_Academy_Guangzhou_2018.jpg', '广东现存规模最大、保存最完整的传统岭南宗祠建筑', 10.00, '统一10元/人', '优点：岭南建筑艺术精华，木雕、砖雕、石雕精美；缺点：面积较小，旺季人多，周一闭馆', 'https://www.xiaohongshu.com/explore/陈家祠攻略,https://www.xiaohongshu.com/explore/陈家祠拍照', '历史古迹', 4.7, 8920, true);

-- 越秀公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('越秀公园', '中国', '广东省', '广州', '越秀区', '广州市越秀区解放北路988号', 23.1356, 113.2645, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Yuexiu_Park_Guangzhou_2018.jpg/800px-Yuexiu_Park_Guangzhou_2018.jpg', '广州最大的综合性公园，五羊雕塑是广州城市标志', 0.00, '免费开放', '优点：五羊雕塑打卡，镇海楼、明代古城墙值得一游；缺点：节假日人多，部分设施较旧', 'https://www.xiaohongshu.com/explore/越秀公园攻略,https://www.xiaohongshu.com/explore/越秀公园五羊', '自然风景', 4.5, 10230, true);

-- 沙面
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('沙面', '中国', '广东省', '广州', '荔湾区', '广州市荔湾区沙面大街', 23.1056, 113.2345, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Shamian_Island_Guangzhou_2018.jpg/800px-Shamian_Island_Guangzhou_2018.jpg', '广州最具特色的欧陆风情岛，保存150多座殖民时期建筑', 0.00, '免费开放', '优点：欧陆建筑风情，拍照出片，适合漫步；缺点：面积较小，节假日人多，周边消费较高', 'https://www.xiaohongshu.com/explore/沙面攻略,https://www.xiaohongshu.com/explore/沙面拍照', '文化街区', 4.6, 7650, true);

-- 北京路步行街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('北京路步行街', '中国', '广东省', '广州', '越秀区', '广州市越秀区北京路', 23.1256, 113.2645, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Beijing_Road_Guangzhou_2018.jpg/800px-Beijing_Road_Guangzhou_2018.jpg', '广州最繁华的商业街，千年古道遗址，岭南文化中心', 0.00, '免费开放', '优点：商业氛围浓厚，老字号众多，古道遗址值得一看；缺点：节假日拥挤，部分商品价格偏高', 'https://www.xiaohongshu.com/explore/北京路攻略,https://www.xiaohongshu.com/explore/北京路美食', '文化街区', 4.5, 11230, true);

-- 广州海洋馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('广州海洋馆', '中国', '广东省', '广州', '越秀区', '广州市越秀区先烈中路100号', 23.1456, 113.2745, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Guangzhou_Ocean_Aquarium_2018.jpg/800px-Guangzhou_Ocean_Aquarium_2018.jpg', '广州最大的海洋馆，拥有海底隧道和海洋剧场', 120.00, '成人120元，儿童80元', '优点：海洋生物丰富，海豚表演精彩，适合亲子；缺点：门票较贵，面积较小，节假日人多', 'https://www.xiaohongshu.com/explore/广州海洋馆攻略,https://www.xiaohongshu.com/explore/广州海洋馆海豚', '亲子游乐', 4.3, 5430, true);

-- 中山纪念堂
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('中山纪念堂', '中国', '广东省', '广州', '越秀区', '广州市越秀区东风中路259号', 23.1356, 113.2645, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Sun_Yat-sen_Memorial_Hall_Guangzhou_2018.jpg/800px-Sun_Yat-sen_Memorial_Hall_Guangzhou_2018.jpg', '广州标志性建筑，为纪念孙中山先生而建，建筑宏伟', 10.00, '统一10元/人', '优点：建筑精美，历史意义重大，适合拍照；缺点：面积较小，旺季人多，周一闭馆', 'https://www.xiaohongshu.com/explore/中山纪念堂攻略,https://www.xiaohongshu.com/explore/中山纪念堂拍照', '历史古迹', 4.5, 6780, true);

-- 华南植物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('华南植物园', '中国', '广东省', '广州', '天河区', '广州市天河区兴科路723号', 23.1756, 113.3545, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/South_China_Botanical_Garden_Guangzhou_2018.jpg/800px-South_China_Botanical_Garden_Guangzhou_2018.jpg', '中国历史最久、种类最多的植物园之一，被誉为"中国绿色长城"', 20.00, '统一20元/人', '优点：植物种类丰富，环境优美，适合拍照；缺点：面积大需体力，夏季炎热，节假日人多', 'https://www.xiaohongshu.com/explore/华南植物园攻略,https://www.xiaohongshu.com/explore/华南植物园拍照', '自然风景', 4.6, 5430, true);

-- 百万葵园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('百万葵园', '中国', '广东省', '广州', '南沙区', '广州市南沙区新垦镇百万葵园', 22.6856, 113.5845, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Million_Sunflower_Garden_Guangzhou_2018.jpg/800px-Million_Sunflower_Garden_Guangzhou_2018.jpg', '以向日葵为主题的生态公园，四季花开不断', 150.00, '成人150元，儿童75元', '优点：花海壮观，拍照出片，适合亲子；缺点：门票较贵，位置较远，夏季炎热', 'https://www.xiaohongshu.com/explore/百万葵园攻略,https://www.xiaohongshu.com/explore/百万葵园拍照', '自然风景', 4.4, 4560, true);

-- 宝墨园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('宝墨园', '中国', '广东省', '广州', '番禺区', '广州市番禺区沙湾镇紫坭村', 22.9256, 113.3245, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Baomo_Garden_Guangzhou_2018.jpg/800px-Baomo_Garden_Guangzhou_2018.jpg', '岭南园林艺术的杰出代表，集清宫文化、岭南古建筑于一体', 54.00, '统一54元/人', '优点：岭南园林精华，建筑精美，文化底蕴深厚；缺点：位置较远，面积较大需体力', 'https://www.xiaohongshu.com/explore/宝墨园攻略,https://www.xiaohongshu.com/explore/宝墨园拍照', '历史古迹', 4.6, 5430, true);

-- 余荫山房
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('余荫山房', '中国', '广东省', '广州', '番禺区', '广州市番禺区南村镇北大街', 23.0056, 113.3845, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Yuyin_Shanshan_Garden_Guangzhou_2018.jpg/800px-Yuyin_Shanshan_Garden_Guangzhou_2018.jpg', '广东四大名园之一，岭南园林的代表作', 18.00, '统一18元/人', '优点：岭南园林典范，布局精巧，适合拍照；缺点：面积较小，位置较远，旺季人多', 'https://www.xiaohongshu.com/explore/余荫山房攻略,https://www.xiaohongshu.com/explore/余荫山房拍照', '历史古迹', 4.5, 4560, true);

-- 上下九步行街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('上下九步行街', '中国', '广东省', '广州', '荔湾区', '广州市荔湾区上下九步行街', 23.1156, 113.2445, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Shangxiajiu_Pedestrian_Street_Guangzhou_2018.jpg/800px-Shangxiajiu_Pedestrian_Street_Guangzhou_2018.jpg', '广州著名的商业步行街，骑楼建筑群，老字号聚集地', 0.00, '免费开放', '优点：骑楼建筑特色，老字号众多，美食丰富；缺点：节假日拥挤，部分商品价格偏高', 'https://www.xiaohongshu.com/explore/上下九攻略,https://www.xiaohongshu.com/explore/上下九美食', '文化街区', 4.4, 9870, true);

-- 珠江夜游
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('珠江夜游', '中国', '广东省', '广州', '越秀区', '广州市越秀区天字码头', 23.1156, 113.2545, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Pearl_River_Night_Cruise_Guangzhou_2018.jpg/800px-Pearl_River_Night_Cruise_Guangzhou_2018.jpg', '广州必游项目，乘船夜游珠江，欣赏两岸璀璨夜景', 78.00, '普通票78元，VIP票128元', '优点：夜景璀璨，广州塔、海心沙尽收眼底；缺点：节假日人多，需提前订票，天气影响体验', 'https://www.xiaohongshu.com/explore/珠江夜游攻略,https://www.xiaohongshu.com/explore/珠江夜游拍照', '现代建筑', 4.6, 8920, true);

-- 广州博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('广州博物馆', '中国', '广东省', '广州', '越秀区', '广州市越秀区解放北路988号越秀公园内', 23.1356, 113.2645, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Guangzhou_Museum_2018.jpg/800px-Guangzhou_Museum_2018.jpg', '展示广州历史文化的综合性博物馆，镇海楼是其标志性建筑', 10.00, '统一10元/人', '优点：展览丰富，了解广州历史，镇海楼值得一看；缺点：需购票，周一闭馆，节假日人多', 'https://www.xiaohongshu.com/explore/广州博物馆攻略,https://www.xiaohongshu.com/explore/广州博物馆镇海楼', '博物馆', 4.5, 5430, true);

-- 六榕寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('六榕寺', '中国', '广东省', '广州', '越秀区', '广州市越秀区六榕路87号', 23.1256, 113.2545, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Liurong_Temple_Guangzhou_2018.jpg/800px-Liurong_Temple_Guangzhou_2018.jpg', '广州著名佛教寺院，始建于南朝，六榕花塔是其标志性建筑', 5.00, '统一5元/人', '优点：历史悠久，花塔精美，香火旺盛；缺点：面积较小，旺季人多', 'https://www.xiaohongshu.com/explore/六榕寺攻略,https://www.xiaohongshu.com/explore/六榕寺花塔', '宗教文化', 4.4, 4560, true);

-- 光孝寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('光孝寺', '中国', '广东省', '广州', '越秀区', '广州市越秀区光孝路109号', 23.1256, 113.2545, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Guangxiao_Temple_Guangzhou_2018.jpg/800px-Guangxiao_Temple_Guangzhou_2018.jpg', '广州最古老的佛教寺院，有"未有羊城，先有光孝"之称', 5.00, '统一5元/人', '优点：历史悠久，建筑精美，香火旺盛；缺点：面积较小，旺季人多', 'https://www.xiaohongshu.com/explore/光孝寺攻略,https://www.xiaohongshu.com/explore/光孝寺祈福', '宗教文化', 4.5, 5430, true);
