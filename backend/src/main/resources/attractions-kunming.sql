-- 昆明景点初始数据
-- 包含18个昆明热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 石林
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('石林', '中国', '云南省', '昆明', '石林县', '云南省昆明市石林彝族自治县石林中路', 24.7934, 103.2734, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Stone_Forest_2019.jpg/800px-Stone_Forest_2019.jpg', '世界自然遗产，喀斯特地貌奇观，天下第一奇观', 130.00, '旺季130元/淡季100元，含景区电瓶车', '优点：喀斯特地貌震撼，阿诗玛传说，世界遗产，拍照出片；缺点：位置较远，需一整天，旺季人多，门票较贵', 'https://www.xiaohongshu.com/explore/石林攻略,https://www.xiaohongshu.com/explore/石林拍照', '自然风景', 4.7, 13450, true);

-- 滇池
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('滇池', '中国', '云南省', '昆明', '西山区', '云南省昆明市西山区滇池路', 24.9834, 102.6634, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Dianchi_Lake_2019.jpg/800px-Dianchi_Lake_2019.jpg', '云南最大淡水湖，高原明珠，海鸥越冬地', 0.00, '免费开放', '优点：湖光山色优美，冬季海鸥多，适合散步拍照，免费开放；缺点：面积大较分散，部分区域水质一般，需防晒', 'https://www.xiaohongshu.com/explore/滇池攻略,https://www.xiaohongshu.com/explore/滇池海鸥', '自然风景', 4.6, 12890, true);

-- 翠湖公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('翠湖公园', '中国', '云南省', '昆明', '五华区', '云南省昆明市五华区翠湖南路67号', 25.0434, 102.7034, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Cuihu_Park_2019.jpg/800px-Cuihu_Park_2019.jpg', '昆明市区最美公园，冬季海鸥聚集，休闲好去处', 0.00, '免费开放', '优点：市区核心，冬季海鸥多，环境优美，适合散步；缺点：面积较小，旺季人多，周边停车难', 'https://www.xiaohongshu.com/explore/翠湖攻略,https://www.xiaohongshu.com/explore/翠湖海鸥', '自然风景', 4.7, 11230, true);

-- 云南民族村
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('云南民族村', '中国', '云南省', '昆明', '西山区', '云南省昆明市西山区滇池路1310号', 24.9634, 102.6634, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Yunnan_Ethnic_Village_2019.jpg/800px-Yunnan_Ethnic_Village_2019.jpg', '云南少数民族文化展示，26个民族村寨，风情体验', 90.00, '统一90元/人', '优点：民族文化浓厚，建筑精美，表演精彩，适合拍照；缺点：门票较贵，面积大需体力，旺季人多', 'https://www.xiaohongshu.com/explore/民族村攻略,https://www.xiaohongshu.com/explore/民族村拍照', '文化街区', 4.5, 9870, true);

-- 西山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('西山', '中国', '云南省', '昆明', '西山区', '云南省昆明市西山区西山森林公园', 25.0234, 102.6334, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Xishan_Mountain_2019.jpg/800px-Xishan_Mountain_2019.jpg', '昆明西山，龙门石窟，登高望远，俯瞰滇池', 40.00, '门票40元，龙门另付30元', '优点：登高望远，龙门石窟震撼，俯瞰滇池，空气清新；缺点：需爬台阶，旺季人多，部分区域较险', 'https://www.xiaohongshu.com/explore/西山攻略,https://www.xiaohongshu.com/explore/西山拍照', '自然风景', 4.6, 8560, true);

-- 金殿
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('金殿', '中国', '云南省', '昆明', '盘龙区', '云南省昆明市盘龙区鸣凤山路', 25.0834, 102.7634, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Jindian_Temple_2019.jpg/800px-Jindian_Temple_2019.jpg', '中国四大铜殿之一，道教圣地，山茶花闻名', 30.00, '统一30元/人', '优点：铜殿精美，道教文化，山茶花美，适合拍照；缺点：面积较小，旺季人多，部分区域较旧', 'https://www.xiaohongshu.com/explore/金殿攻略,https://www.xiaohongshu.com/explore/金殿拍照', '历史古迹', 4.5, 6780, true);

-- 大观楼
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大观楼', '中国', '云南省', '昆明', '西山区', '云南省昆明市西山区大观路284号', 25.0334, 102.6734, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Daguanlou_2019.jpg/800px-Daguanlou_2019.jpg', '昆明标志性建筑，天下第一长联，滇池风光', 26.00, '统一26元/人', '优点：历史底蕴深，长联震撼，滇池风光，适合拍照；缺点：面积较小，旺季人多，部分区域较旧', 'https://www.xiaohongshu.com/explore/大观楼攻略,https://www.xiaohongshu.com/explore/大观楼拍照', '历史古迹', 4.6, 7230, true);

-- 昆明动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('昆明动物园', '中国', '云南省', '昆明', '五华区', '云南省昆明市五华区青年路', 25.0434, 102.7134, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Kunming_Zoo_2019.jpg/800px-Kunming_Zoo_2019.jpg', '昆明市区动物园，大熊猫馆，亲子游乐好去处', 20.00, '统一20元/人', '优点：动物种类多，大熊猫必看，适合亲子，位置便利；缺点：面积较小，旺季人多，部分设施较旧', 'https://www.xiaohongshu.com/explore/动物园攻略,https://www.xiaohongshu.com/explore/动物园拍照', '亲子游乐', 4.4, 5890, true);

-- 云南大学
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('云南大学', '中国', '云南省', '昆明', '五华区', '云南省昆明市五华区翠湖北路2号', 25.0534, 102.7034, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Yunnan_University_2019.jpg/800px-Yunnan_University_2019.jpg', '中国最美大学之一，银杏大道，历史建筑，文化底蕴', 0.00, '免费开放', '优点：校园环境优美，银杏大道美，历史建筑，适合拍照；缺点：需保持安静，教学区限流，旺季人多', 'https://www.xiaohongshu.com/explore/云大攻略,https://www.xiaohongshu.com/explore/云大拍照', '文化街区', 4.6, 6540, true);

-- 官渡古镇
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('官渡古镇', '中国', '云南省', '昆明', '官渡区', '云南省昆明市官渡区官渡街', 24.9934, 102.7534, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Guandu_Ancient_Town_2019.jpg/800px-Guandu_Ancient_Town_2019.jpg', '昆明历史文化名镇，古建筑群，美食街，休闲好去处', 0.00, '免费开放', '优点：古建筑美，美食众多，适合闲逛，免费开放；缺点：商业化较重，节假日拥挤，部分店铺价格高', 'https://www.xiaohongshu.com/explore/官渡古镇攻略,https://www.xiaohongshu.com/explore/官渡古镇美食', '文化街区', 4.5, 7890, true);

-- 昆明世博园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('昆明世博园', '中国', '云南省', '昆明', '盘龙区', '云南省昆明市盘龙区世博路10号', 25.0634, 102.7834, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Kunming_Expo_Garden_2019.jpg/800px-Kunming_Expo_Garden_2019.jpg', '99世界园艺博览会会址，国际园林，花卉展览', 70.00, '统一70元/人', '优点：园林精美，花卉丰富，适合拍照，了解园艺；缺点：门票较贵，面积大需体力，淡季景色一般', 'https://www.xiaohongshu.com/explore/世博园攻略,https://www.xiaohongshu.com/explore/世博园拍照', '自然风景', 4.5, 5670, true);

-- 九乡风景区
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('九乡风景区', '中国', '云南省', '昆明', '宜良县', '云南省昆明市宜良县九乡风景区', 24.9334, 103.1334, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Jiuxiang_Scenic_Area_2019.jpg/800px-Jiuxiang_Scenic_Area_2019.jpg', '溶洞奇观，地下峡谷，瀑布群，地质博物馆', 90.00, '门票90元含索道', '优点：溶洞震撼，地下峡谷奇观，瀑布群美，适合探险；缺点：位置较远，需一整天，旺季人多，门票较贵', 'https://www.xiaohongshu.com/explore/九乡攻略,https://www.xiaohongshu.com/explore/九乡拍照', '自然风景', 4.7, 6230, true);

-- 东川红土地
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('东川红土地', '中国', '云南省', '昆明', '东川区', '云南省昆明市东川区花石头村', 26.0834, 103.0834, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Dongchuan_Red_Land_2019.jpg/800px-Dongchuan_Red_Land_2019.jpg', '中国最美红土地，摄影胜地，色彩斑斓', 0.00, '免费开放', '优点：色彩震撼，摄影胜地，田园风光，适合拍照；缺点：位置较远，需自驾，季节性较强，路况较差', 'https://www.xiaohongshu.com/explore/红土地攻略,https://www.xiaohongshu.com/explore/红土地拍照', '自然风景', 4.8, 4890, true);

-- 轿子雪山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('轿子雪山', '中国', '云南省', '昆明', '禄劝县', '云南省昆明市禄劝县轿子雪山', 26.1334, 102.8834, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Jiaozi_Snow_Mountain_2019.jpg/800px-Jiaozi_Snow_Mountain_2019.jpg', '滇中第一高峰，雪山风光，杜鹃花海，登山胜地', 50.00, '统一50元/人', '优点：雪山风光美，杜鹃花海震撼，适合登山，空气清新；缺点：位置较远，需体力，冬季较冷，需提前准备', 'https://www.xiaohongshu.com/explore/轿子雪山攻略,https://www.xiaohongshu.com/explore/轿子雪山拍照', '自然风景', 4.6, 3890, true);

-- 昆明植物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('昆明植物园', '中国', '云南省', '昆明', '盘龙区', '云南省昆明市盘龙区蓝黑路132号', 25.0934, 102.7734, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Kunming_Botanical_Garden_2019.jpg/800px-Kunming_Botanical_Garden_2019.jpg', '云南植物研究所，植物种类丰富，赏花胜地', 10.00, '统一10元/人', '优点：植物种类多，赏花胜地，空气清新，适合散步；缺点：位置较偏，淡季景色一般，面积较小', 'https://www.xiaohongshu.com/explore/植物园攻略,https://www.xiaohongshu.com/explore/植物园拍照', '自然风景', 4.5, 4560, true);

-- 黑龙潭公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('黑龙潭公园', '中国', '云南省', '昆明', '盘龙区', '云南省昆明市盘龙区龙泉路', 25.1034, 102.7534, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Heilongtan_Park_2019.jpg/800px-Heilongtan_Park_2019.jpg', '昆明名胜，龙泉观，古建筑群，赏花胜地', 0.00, '免费开放', '优点：古建筑美，赏花胜地，适合散步，免费开放；缺点：面积较小，旺季人多，周边停车难', 'https://www.xiaohongshu.com/explore/黑龙潭攻略,https://www.xiaohongshu.com/explore/黑龙潭拍照', '历史古迹', 4.4, 3890, true);

-- 昆明金殿公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('昆明金殿公园', '中国', '云南省', '昆明', '盘龙区', '云南省昆明市盘龙区鸣凤山路', 25.0834, 102.7634, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Kunming_Jindian_Park_2019.jpg/800px-Kunming_Jindian_Park_2019.jpg', '金殿名胜区，道教文化，山茶花展，休闲好去处', 30.00, '统一30元/人', '优点：铜殿精美，道教文化，山茶花美，适合拍照；缺点：面积较小，旺季人多，部分区域较旧', 'https://www.xiaohongshu.com/explore/金殿公园攻略,https://www.xiaohongshu.com/explore/金殿公园拍照', '历史古迹', 4.5, 4230, true);

-- 云南野生动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('云南野生动物园', '中国', '云南省', '昆明', '盘龙区', '云南省昆明市盘龙区沣源路', 25.1134, 102.7834, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Yunnan_Wildlife_Zoo_2019.jpg/800px-Yunnan_Wildlife_Zoo_2019.jpg', '云南最大野生动物园，珍稀动物，亲子乐园', 100.00, '成人票100元，儿童票50元', '优点：动物种类多，珍稀动物，适合亲子，互动体验；缺点：门票较贵，面积大需体力，旺季人多', 'https://www.xiaohongshu.com/explore/野生动物园攻略,https://www.xiaohongshu.com/explore/野生动物园拍照', '亲子游乐', 4.6, 5230, true);
