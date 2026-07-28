-- 西安景点初始数据
-- 包含18个西安热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 兵马俑
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('兵马俑', '中国', '陕西省', '西安', '临潼区', '陕西省西安市临潼区秦陵北路', 34.384395, 109.278392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/49/Terracotta_Army_2019.jpg/800px-Terracotta_Army_2019.jpg', '世界第八大奇迹，秦始皇陵兵马俑博物馆，展示秦代军事阵容', 120.00, '旺季120元/人，淡季60元', '优点：历史震撼，规模宏大，世界文化遗产；缺点：门票较贵，节假日人极多，位置较远', 'https://www.xiaohongshu.com/explore/兵马俑攻略,https://www.xiaohongshu.com/explore/兵马俑历史', '历史古迹', 4.8, 14500, true);

-- 华清宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('华清宫', '中国', '陕西省', '西安', '临潼区', '陕西省西安市临潼区华清路38号', 34.365395, 109.212392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Huaqing_Palace_2019.jpg/800px-Huaqing_Palace_2019.jpg', '唐代皇家园林，杨贵妃沐浴之地，长恨歌故事发生地', 120.00, '旺季120元/人，含长恨歌演出另付', '优点：历史底蕴深厚，温泉遗址，长恨歌演出精彩；缺点：门票较贵，部分区域重建', 'https://www.xiaohongshu.com/explore/华清宫攻略,https://www.xiaohongshu.com/explore/华清宫长恨歌', '历史古迹', 4.6, 8920, true);

-- 大雁塔
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大雁塔', '中国', '陕西省', '西安', '雁塔区', '陕西省西安市雁塔区慈恩路1号', 34.218395, 108.959392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Giant_Wild_Goose_Pagoda_2019.jpg/800px-Giant_Wild_Goose_Pagoda_2019.jpg', '唐代佛教建筑，玄奘法师译经之地，西安标志性建筑', 40.00, '大慈恩寺40元，登塔另付30元', '优点：历史意义深远，建筑精美，北广场音乐喷泉美；缺点：登塔需另付费，旺季人多', 'https://www.xiaohongshu.com/explore/大雁塔攻略,https://www.xiaohongshu.com/explore/大雁塔喷泉', '历史古迹', 4.7, 10230, true);

-- 西安城墙
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('西安城墙', '中国', '陕西省', '西安', '碑林区', '陕西省西安市碑林区南大街2号', 34.258395, 108.942392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8f/Xi%27an_City_Wall_2019.jpg/800px-Xi%27an_City_Wall_2019.jpg', '中国现存规模最大、保存最完整的古代城垣，明代建筑', 54.00, '全价票54元/人，学生半价', '优点：历史厚重，可骑行环城，夜景壮观；缺点：门票较贵，骑行较累', 'https://www.xiaohongshu.com/explore/城墙攻略,https://www.xiaohongshu.com/explore/城墙骑行', '历史古迹', 4.8, 12450, true);

-- 回民街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('回民街', '中国', '陕西省', '西安', '莲湖区', '陕西省西安市莲湖区北院门', 34.265395, 108.943392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9a/Muslim_Quarter_Xi%27an_2019.jpg/800px-Muslim_Quarter_Xi%27an_2019.jpg', '西安著名的美食文化街区，回族聚居区，小吃众多', 0.00, '免费开放', '优点：美食丰富，肉夹馍、羊肉泡馍等特色美食；缺点：商业化严重，节假日拥挤，部分店铺价格虚高', 'https://www.xiaohongshu.com/explore/回民街攻略,https://www.xiaohongshu.com/explore/回民街美食', '文化街区', 4.3, 11230, true);

-- 钟鼓楼
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('钟鼓楼', '中国', '陕西省', '西安', '莲湖区', '陕西省西安市莲湖区东西南北四条大街交汇处', 34.260395, 108.943392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/Bell_and_Drum_Towers_Xi%27an_2019.jpg/800px-Bell_and_Drum_Towers_Xi%27an_2019.jpg', '西安标志性建筑，明代钟楼和鼓楼，夜景壮观', 50.00, '钟楼35元，鼓楼35元，联票50元', '优点：地标建筑，夜景美，历史底蕴深厚；缺点：登楼需购票，内部展览一般', 'https://www.xiaohongshu.com/explore/钟鼓楼攻略,https://www.xiaohongshu.com/explore/钟鼓楼夜景', '历史古迹', 4.6, 8920, true);

-- 陕西历史博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('陕西历史博物馆', '中国', '陕西省', '西安', '雁塔区', '陕西省西安市雁塔区小寨东路91号', 34.225395, 108.938392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b5/Shaanxi_History_Museum_2019.jpg/800px-Shaanxi_History_Museum_2019.jpg', '中国第一座大型现代化国家级博物馆，馆藏文物丰富，被誉为"古都明珠"', 0.00, '免费，需提前预约，珍宝馆另付30元', '优点：馆藏丰富，免费参观，展览质量高；缺点：需提前抢票，周一闭馆，安检严格', 'https://www.xiaohongshu.com/explore/陕历博攻略,https://www.xiaohongshu.com/explore/陕历博展览', '博物馆', 4.8, 9870, true);

-- 大唐芙蓉园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大唐芙蓉园', '中国', '陕西省', '西安', '雁塔区', '陕西省西安市雁塔区芙蓉西路99号', 34.218395, 108.968392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cd/Datang_Furong_Garden_2019.jpg/800px-Datang_Furong_Garden_2019.jpg', '唐代皇家园林遗址，再现大唐盛世风貌的大型文化主题公园', 120.00, '全价票120元/人，含演出', '优点：夜景壮观，演出精彩，唐文化体验好；缺点：门票较贵，部分区域商业化', 'https://www.xiaohongshu.com/explore/芙蓉园攻略,https://www.xiaohongshu.com/explore/芙蓉园夜景', '主题乐园', 4.5, 7650, true);

-- 大唐不夜城
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大唐不夜城', '中国', '陕西省', '西安', '雁塔区', '陕西省西安市雁塔区慈恩路', 34.218395, 108.958392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d5/Datang_Bright_Night_City_2019.jpg/800px-Datang_Bright_Night_City_2019.jpg', '以盛唐文化为背景的步行街，夜景灯光秀闻名', 0.00, '免费开放', '优点：夜景壮观，唐文化浓厚，拍照出片；缺点：节假日人极多，商业化严重', 'https://www.xiaohongshu.com/explore/不夜城攻略,https://www.xiaohongshu.com/explore/不夜城夜景', '文化街区', 4.7, 10230, true);

-- 西安碑林博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('西安碑林博物馆', '中国', '陕西省', '西安', '碑林区', '陕西省西安市碑林区三学街15号', 34.253395, 108.945392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ef/Forest_of_Stone_Steles_Museum_2019.jpg/800px-Forest_of_Stone_Steles_Museum_2019.jpg', '中国最大的石碑博物馆，收藏历代碑石、墓志，书法艺术宝库', 65.00, '全价票65元/人，学生半价', '优点：书法艺术珍贵，历史底蕴深厚；缺点：门票较贵，需一定文化基础欣赏', 'https://www.xiaohongshu.com/explore/碑林攻略,https://www.xiaohongshu.com/explore/碑林书法', '博物馆', 4.6, 5890, true);

-- 永兴坊
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('永兴坊', '中国', '陕西省', '西安', '新城区', '陕西省西安市新城区东新街与中山门交叉口', 34.263395, 108.953392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f5/Yongxing_Fang_2019.jpg/800px-Yongxing_Fang_2019.jpg', '唐代长安城108坊之一，现为陕西非遗美食文化街区', 0.00, '免费开放', '优点：美食丰富，摔碗酒有趣，非遗文化展示；缺点：商业化严重，节假日拥挤', 'https://www.xiaohongshu.com/explore/永兴坊攻略,https://www.xiaohongshu.com/explore/永兴坊摔碗酒', '文化街区', 4.4, 6780, true);

-- 曲江海洋极地公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('曲江海洋极地公园', '中国', '陕西省', '西安', '雁塔区', '陕西省西安市雁塔区曲江大道1号', 34.208395, 108.978392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/Qujiang_Ocean_Park_2019.jpg/800px-Qujiang_Ocean_Park_2019.jpg', '西北地区最大的海洋主题公园，展示极地海洋生物', 180.00, '全价票180元/人，学生半价', '优点：海洋生物丰富，表演精彩，适合亲子；缺点：门票较贵，部分场馆较小', 'https://www.xiaohongshu.com/explore/海洋公园攻略,https://www.xiaohongshu.com/explore/海洋公园表演', '亲子游乐', 4.3, 4560, true);

-- 西安欢乐谷
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('西安欢乐谷', '中国', '陕西省', '西安', '西咸新区', '陕西省西安市西咸新区沣东新城', 34.282395, 108.822392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b5/Xi%27an_Happy_Valley_2019.jpg/800px-Xi%27an_Happy_Valley_2019.jpg', '西北地区大型主题乐园，拥有众多刺激的游乐设施', 230.00, '全价票230元/人，夜场100元', '优点：游乐设施丰富，适合年轻人和亲子；缺点：门票较贵，节假日排队时间长', 'https://www.xiaohongshu.com/explore/欢乐谷攻略,https://www.xiaohongshu.com/explore/欢乐谷拍照', '主题乐园', 4.5, 6230, true);

-- 法门寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('法门寺', '中国', '陕西省', '宝鸡', '扶风县', '陕西省宝鸡市扶风县法门镇', 34.382395, 107.882392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cd/Famen_Temple_2019.jpg/800px-Famen_Temple_2019.jpg', '佛教圣地，供奉释迦牟尼佛指骨舍利，唐代皇家寺院', 100.00, '统一100元/人', '优点：佛教文化深厚，舍利珍贵，建筑宏伟；缺点：位置较远，门票较贵', 'https://www.xiaohongshu.com/explore/法门寺攻略,https://www.xiaohongshu.com/explore/法门寺舍利', '宗教文化', 4.7, 5670, true);

-- 华山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('华山', '中国', '陕西省', '渭南', '华阴市', '陕西省渭南市华阴市玉泉路', 34.582395, 110.082392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d5/Mount_Huashan_2019.jpg/800px-Mount_Huashan_2019.jpg', '五岳之一，以险峻著称，"奇险天下第一山"', 160.00, '旺季160元/人，淡季100元，索道另付', '优点：景色壮观，险峻刺激，日出云海美；缺点：攀爬较累，索道贵，节假日人多', 'https://www.xiaohongshu.com/explore/华山攻略,https://www.xiaohongshu.com/explore/华山日出', '自然风景', 4.8, 8920, true);

-- 骊山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('骊山', '中国', '陕西省', '西安', '临潼区', '陕西省西安市临潼区骊山', 34.372395, 109.222392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ef/Mount_Li_2019.jpg/800px-Mount_Li_2019.jpg', '秦岭支脉，风景秀丽，有"关中八景"之一的"骊山晚照"', 70.00, '统一70元/人，含华清宫联票', '优点：自然风光优美，历史遗迹众多；缺点：需一定体力，部分区域与华清宫重叠', 'https://www.xiaohongshu.com/explore/骊山攻略,https://www.xiaohongshu.com/explore/骊山风景', '自然风景', 4.5, 4230, true);

-- 半坡博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('半坡博物馆', '中国', '陕西省', '西安', '灞桥区', '陕西省西安市灞桥区半坡路155号', 34.268395, 109.058392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f5/Banpo_Museum_2019.jpg/800px-Banpo_Museum_2019.jpg', '中国第一座史前聚落遗址博物馆，展示6000年前新石器时代文化', 45.00, '全价票45元/人，学生半价', '优点：历史价值高，了解史前文明；缺点：知名度不高，展览较旧', 'https://www.xiaohongshu.com/explore/半坡攻略,https://www.xiaohongshu.com/explore/半坡遗址', '博物馆', 4.4, 3450, true);

-- 西安博物院
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('西安博物院', '中国', '陕西省', '西安', '碑林区', '陕西省西安市碑林区友谊西路72号', 34.253395, 108.933392, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/Xi%27an_Museum_2019.jpg/800px-Xi%27an_Museum_2019.jpg', '集博物馆、名胜古迹、城市园林为一体的博物馆', 0.00, '免费，需提前预约', '优点：馆藏丰富，免费参观，小雁塔园内；缺点：需提前预约，周一闭馆', 'https://www.xiaohongshu.com/explore/西安博物院攻略,https://www.xiaohongshu.com/explore/西安博物院展览', '博物馆', 4.6, 5230, true);
