-- 武汉景点初始数据
-- 包含18个武汉热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 黄鹤楼
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('黄鹤楼', '中国', '湖北省', '武汉', '武昌区', '湖北省武汉市武昌区蛇山西山坡特1号', 30.544395, 114.302392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/86/Yellow_Crane_Tower%2C_Wuhan_%2810160154615%29.jpg/800px-Yellow_Crane_Tower%2C_Wuhan_%2810160154615%29.jpg', '江南三大名楼之一，始建于三国时期，因崔颢诗"昔人已乘黄鹤去"闻名天下', 70.00, '全价票70元/人，学生半价', '优点：武汉地标，历史底蕴深厚，登顶可览长江美景；缺点：门票较贵，节假日人多，重建建筑非原物', 'https://www.xiaohongshu.com/explore/黄鹤楼攻略,https://www.xiaohongshu.com/explore/黄鹤楼拍照', '历史古迹', 4.6, 12450, true);

-- 东湖
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('东湖', '中国', '湖北省', '武汉', '武昌区', '湖北省武汉市武昌区沿湖大道168号', 30.562395, 114.352392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Wuhan_-_Houhu_-_Wuguang_Gaotie_-_P1520196.JPG/800px-Wuhan_-_Houhu_-_Wuguang_Gaotie_-_P1520196.JPG', '中国最大的城中湖，水域面积33平方公里，由听涛、磨山、落雁、吹笛四个景区组成', 0.00, '免费开放，部分景点收费', '优点：面积广阔，风景优美，适合骑行散步；缺点：面积太大容易累，部分区域商业化', 'https://www.xiaohongshu.com/explore/东湖攻略,https://www.xiaohongshu.com/explore/东湖骑行', '自然风景', 4.7, 10230, true);

-- 武汉大学
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('武汉大学', '中国', '湖北省', '武汉', '武昌区', '湖北省武汉市武昌区八一路299号', 30.539395, 114.363392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/ca/Wuhan_University_Sakura_Castle.jpg/800px-Wuhan_University_Sakura_Castle.jpg', '中国最美大学之一，民国建筑古朴典雅，春季樱花闻名', 0.00, '免费开放，樱花季需预约', '优点：民国建筑精美，樱花季绝美，学术氛围浓厚；缺点：樱花季人极多，需提前预约', 'https://www.xiaohongshu.com/explore/武大攻略,https://www.xiaohongshu.com/explore/武大樱花', '文化街区', 4.8, 8920, true);

-- 户部巷
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('户部巷', '中国', '湖北省', '武汉', '武昌区', '湖北省武汉市武昌区自由路', 30.545395, 114.303392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Hubu_Lane_Wuhan_2019.jpg/800px-Hubu_Lane_Wuhan_2019.jpg', '武汉著名的小吃街，有"汉味小吃第一巷"之称', 0.00, '免费开放', '优点：小吃种类丰富，热干面、豆皮等武汉特色；缺点：商业化严重，节假日拥挤，部分店铺价格虚高', 'https://www.xiaohongshu.com/explore/户部巷攻略,https://www.xiaohongshu.com/explore/户部巷美食', '文化街区', 4.3, 9870, true);

-- 江汉路步行街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('江汉路步行街', '中国', '湖北省', '武汉', '江汉区', '湖北省武汉市江汉区江汉路', 30.583395, 114.289392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Jianghan_Road_Wuhan_2019.jpg/800px-Jianghan_Road_Wuhan_2019.jpg', '武汉最著名的商业街，有"武汉近代建筑博物馆"之称', 0.00, '免费开放', '优点：历史建筑众多，购物便利，夜景美；缺点：商业化严重，节假日拥挤', 'https://www.xiaohongshu.com/explore/江汉路攻略,https://www.xiaohongshu.com/explore/江汉路夜景', '文化街区', 4.5, 7650, true);

-- 武汉长江大桥
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('武汉长江大桥', '中国', '湖北省', '武汉', '汉阳区', '湖北省武汉市汉阳区滨江大道', 30.549395, 114.285392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/10/Wuhan_Yangtze_River_Bridge.jpg/800px-Wuhan_Yangtze_River_Bridge.jpg', '新中国成立后在长江上修建的第一座公铁两用桥，被誉为"万里长江第一桥"', 0.00, '免费开放', '优点：历史意义深远，夜景壮观，可步行过江；缺点：桥上风大，拍照角度受限', 'https://www.xiaohongshu.com/explore/长江大桥攻略,https://www.xiaohongshu.com/explore/长江大桥夜景', '历史古迹', 4.6, 6540, true);

-- 归元寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('归元寺', '中国', '湖北省', '武汉', '汉阳区', '湖北省武汉市汉阳区归元寺路20号', 30.553395, 114.267392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2e/Guiyuan_temple_Wuhan1.jpg/800px-Guiyuan_temple_Wuhan1.jpg', '武汉四大佛教丛林之一，始建于清顺治年间，以罗汉堂闻名', 20.00, '统一20元/人', '优点：香火旺盛，数罗汉有趣，建筑精美；缺点：旺季人多，部分区域商业化', 'https://www.xiaohongshu.com/explore/归元寺攻略,https://www.xiaohongshu.com/explore/归元寺罗汉', '宗教文化', 4.7, 5890, true);

-- 湖北省博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('湖北省博物馆', '中国', '湖北省', '武汉', '武昌区', '湖北省武汉市武昌区东湖路160号', 30.562395, 114.362392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3b/Bianzhong_of_Marquis_Yi_of_Zeng.jpg/800px-Bianzhong_of_Marquis_Yi_of_Zeng.jpg', '国家一级博物馆，馆藏曾侯乙编钟、越王勾践剑等国宝级文物', 0.00, '免费，需提前预约', '优点：馆藏丰富，编钟表演精彩，免费参观；缺点：需提前抢票，周一闭馆，安检严格', 'https://www.xiaohongshu.com/explore/省博攻略,https://www.xiaohongshu.com/explore/省博编钟', '博物馆', 4.8, 6780, true);

-- 武汉欢乐谷
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('武汉欢乐谷', '中国', '湖北省', '武汉', '洪山区', '湖北省武汉市洪山区欢乐大道196号', 30.592395, 114.432392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b5/Wuhan_Happy_Valley_2019.jpg/800px-Wuhan_Happy_Valley_2019.jpg', '华中地区首个大型主题乐园，拥有众多刺激的游乐设施', 200.00, '全价票200元/人，夜场100元', '优点：游乐设施丰富，适合亲子和年轻人；缺点：门票较贵，节假日排队时间长', 'https://www.xiaohongshu.com/explore/欢乐谷攻略,https://www.xiaohongshu.com/explore/欢乐谷拍照', '主题乐园', 4.4, 8920, true);

-- 武汉植物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('武汉植物园', '中国', '湖北省', '武汉', '武昌区', '湖北省武汉市武昌区鲁磨路特1号', 30.522395, 114.392392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cd/Wuhan_Botanical_Garden_2019.jpg/800px-Wuhan_Botanical_Garden_2019.jpg', '中国中部最大的植物园，收集植物种类丰富，春季赏花胜地', 35.00, '统一35元/人', '优点：植物种类丰富，春季花海美，空气清新；缺点：位置较偏，淡季景色一般', 'https://www.xiaohongshu.com/explore/植物园攻略,https://www.xiaohongshu.com/explore/植物园赏花', '自然风景', 4.5, 4560, true);

-- 木兰天池
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('木兰天池', '中国', '湖北省', '武汉', '黄陂区', '湖北省武汉市黄陂区长轩岭镇', 31.232395, 114.282392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/de/Mulan_Tianchi_2019.jpg/800px-Mulan_Tianchi_2019.jpg', '木兰文化生态旅游区的重要组成部分，素有"武汉后花园"之称', 80.00, '统一80元/人', '优点：山水风光优美，空气清新，适合避暑；缺点：位置较远，交通不便', 'https://www.xiaohongshu.com/explore/木兰天池攻略,https://www.xiaohongshu.com/explore/木兰天池风景', '自然风景', 4.6, 3890, true);

-- 木兰草原
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('木兰草原', '中国', '湖北省', '武汉', '黄陂区', '湖北省武汉市黄陂区王家河街道', 31.182395, 114.322392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ef/Mulan_Grassland_2019.jpg/800px-Mulan_Grassland_2019.jpg', '华中地区唯一的5A级草原景区，可体验骑马、滑草等项目', 80.00, '统一80元/人，项目另付', '优点：草原风光独特，项目丰富，适合亲子；缺点：位置较远，夏季较热', 'https://www.xiaohongshu.com/explore/木兰草原攻略,https://www.xiaohongshu.com/explore/木兰草原骑马', '自然风景', 4.5, 4230, true);

-- 锦里沟
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('锦里沟', '中国', '湖北省', '武汉', '黄陂区', '湖北省武汉市黄陂区蔡店街道', 31.332395, 114.182392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f5/Jinligou_2019.jpg/800px-Jinligou_2019.jpg', '武汉市唯一的少数民族生态旅游区，土家风情浓郁', 80.00, '统一80元/人', '优点：少数民族风情独特，自然风光优美；缺点：位置较远，交通不便', 'https://www.xiaohongshu.com/explore/锦里沟攻略,https://www.xiaohongshu.com/explore/锦里沟风情', '自然风景', 4.4, 3450, true);

-- 武汉动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('武汉动物园', '中国', '湖北省', '武汉', '汉阳区', '湖北省武汉市汉阳区动物园路60号', 30.552395, 114.252392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/Wuhan_Zoo_2019.jpg/800px-Wuhan_Zoo_2019.jpg', '华中地区最大的动物园，大熊猫、金丝猴等珍稀动物众多', 20.00, '统一20元/人', '优点：动物种类多，适合亲子，门票便宜；缺点：部分场馆较旧，旺季人多', 'https://www.xiaohongshu.com/explore/动物园攻略,https://www.xiaohongshu.com/explore/动物园熊猫', '亲子游乐', 4.3, 5230, true);

-- 汉口江滩
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('汉口江滩', '中国', '湖北省', '武汉', '江岸区', '湖北省武汉市江岸区沿江大道', 30.588395, 114.298392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d1/Skyline_of_Wuhan.jpg/800px-Skyline_of_Wuhan.jpg', '亚洲最大的城市内陆江滩公园，长江两岸夜景壮观', 0.00, '免费开放', '优点：夜景壮观，适合散步跑步，江风习习；缺点：夏季较热，部分区域商业化', 'https://www.xiaohongshu.com/explore/江滩攻略,https://www.xiaohongshu.com/explore/江滩夜景', '自然风景', 4.6, 6780, true);

-- 古琴台
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('古琴台', '中国', '湖北省', '武汉', '汉阳区', '湖北省武汉市汉阳区古琴台路', 30.558395, 114.262392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9a/Lute_Platform.jpg/800px-Lute_Platform.jpg', '中国音乐文化古迹，伯牙子期高山流水遇知音的故事发生地', 15.00, '统一15元/人', '优点：历史底蕴深厚，建筑精美，文化意义深远；缺点：面积较小，旺季人多', 'https://www.xiaohongshu.com/explore/古琴台攻略,https://www.xiaohongshu.com/explore/古琴台历史', '历史古迹', 4.5, 3890, true);

-- 晴川阁
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('晴川阁', '中国', '湖北省', '武汉', '汉阳区', '湖北省武汉市汉阳区洗马长街', 30.550395, 114.288392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d5/Qingchuan_Pavilion_2019.jpg/800px-Qingchuan_Pavilion_2019.jpg', '武汉三大名胜之一，与黄鹤楼隔江相望，得名于崔颢诗"晴川历历汉阳树"', 0.00, '免费开放', '优点：免费参观，江景优美，人少清静；缺点：面积较小，知名度不如黄鹤楼', 'https://www.xiaohongshu.com/explore/晴川阁攻略,https://www.xiaohongshu.com/explore/晴川阁江景', '历史古迹', 4.4, 3450, true);

-- 长春观
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('长春观', '中国', '湖北省', '武汉', '武昌区', '湖北省武汉市武昌区武珞路269号', 30.538395, 114.328392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/74/Changchun-Temple-TaiQingDian-DaoDeJing-0315.jpg/800px-Changchun-Temple-TaiQingDian-DaoDeJing-0315.jpg', '中国著名的道教宫观，始建于元代，为道教全真丛林', 10.00, '统一10元/人', '优点：道教文化深厚，建筑精美，香火旺盛；缺点：面积较小，知名度不高', 'https://www.xiaohongshu.com/explore/长春观攻略,https://www.xiaohongshu.com/explore/长春观道教', '宗教文化', 4.5, 3230, true);
