-- 上海景点初始数据
-- 包含18个上海热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 外滩
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('外滩', '中国', '上海市', '上海', '黄浦区', '上海市黄浦区中山东一路', 31.2304, 121.4737, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4b/Shanghai_Bund_2009.jpg/800px-Shanghai_Bund_2009.jpg', '上海标志性景观，全长1.5公里，东侧为黄浦江，西侧为万国建筑博览群', 0.00, '免费开放', '优点：夜景绝美，万国建筑群壮观，黄浦江景尽收眼底；缺点：节假日人极多，拍照需排队', 'https://www.xiaohongshu.com/explore/外滩攻略,https://www.xiaohongshu.com/explore/外滩夜景', '历史古迹', 4.8, 15680, true);

-- 东方明珠
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('东方明珠', '中国', '上海市', '上海', '浦东新区', '上海市浦东新区世纪大道1号', 31.2397, 121.4998, 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f9/Oriental_Pearl_Tower_2009.jpg/800px-Oriental_Pearl_Tower_2009.jpg', '上海地标性建筑，高468米，集观光、餐饮、购物于一体', 199.00, '上球体+下球体+陈列馆199元，太空舱另付', '优点：上海地标，俯瞰全城，玻璃栈道刺激；缺点：门票较贵，排队时间长，节假日拥挤', 'https://www.xiaohongshu.com/explore/东方明珠攻略,https://www.xiaohongshu.com/explore/东方明珠拍照', '现代建筑', 4.5, 12450, true);

-- 豫园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('豫园', '中国', '上海市', '上海', '黄浦区', '上海市黄浦区安仁街137号', 31.2272, 121.4921, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/90/Yu_Garden_2018.jpg/800px-Yu_Garden_2018.jpg', '明代古典园林，江南园林艺术的瑰宝，有"城市山林"之誉', 40.00, '旺季40元/淡季30元', '优点：江南园林典范，九曲桥、大假山精美，文化底蕴深厚；缺点：面积较小，旺季人多，周边商业化严重', 'https://www.xiaohongshu.com/explore/豫园攻略,https://www.xiaohongshu.com/explore/豫园拍照', '历史古迹', 4.6, 8920, true);

-- 上海迪士尼乐园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('上海迪士尼乐园', '中国', '上海市', '上海', '浦东新区', '上海市浦东新区申迪西路', 31.1436, 121.6580, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/69/Shanghai_Disneyland_2017.jpg/800px-Shanghai_Disneyland_2017.jpg', '中国大陆首个迪士尼主题乐园，拥有全球最高的奇幻童话城堡', 475.00, '常规日475元，特别常规日599元，高峰日719元', '优点：城堡壮观，项目丰富，烟花秀震撼，适合亲子；缺点：门票贵，排队时间长，节假日人极多', 'https://www.xiaohongshu.com/explore/迪士尼攻略,https://www.xiaohongshu.com/explore/迪士尼拍照', '主题乐园', 4.7, 14230, true);

-- 上海博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('上海博物馆', '中国', '上海市', '上海', '黄浦区', '上海市黄浦区人民大道201号', 31.2297, 121.4738, 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3d/Shanghai_Museum_2018.jpg/800px-Shanghai_Museum_2018.jpg', '中国四大博物馆之一，馆藏文物近百万件，以青铜器、陶瓷器、历代书画闻名', 0.00, '免费，需提前预约', '优点：馆藏丰富，展览质量高，免费参观；缺点：需提前抢票，周一闭馆，节假日人多', 'https://www.xiaohongshu.com/explore/上博攻略,https://www.xiaohongshu.com/explore/上博展览', '博物馆', 4.8, 7650, true);

-- 南京路步行街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南京路步行街', '中国', '上海市', '上海', '黄浦区', '上海市黄浦区南京东路', 31.2353, 121.4802, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Nanjing_Road_2009.jpg/800px-Nanjing_Road_2009.jpg', '上海最繁华的商业街，"中华商业第一街"，全长1033米', 0.00, '免费开放', '优点：商业氛围浓厚，老字号众多，夜景璀璨；缺点：节假日拥挤，部分商品价格偏高', 'https://www.xiaohongshu.com/explore/南京路攻略,https://www.xiaohongshu.com/explore/南京路美食', '文化街区', 4.4, 11230, true);

-- 田子坊
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('田子坊', '中国', '上海市', '上海', '黄浦区', '上海市黄浦区泰康路210弄', 31.2105, 121.4688, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Tianzifang_2018.jpg/800px-Tianzifang_2018.jpg', '上海最具特色的石库门里弄，文艺创意聚集地', 0.00, '免费开放', '优点：文艺气息浓厚，特色小店多，拍照出片；缺点：巷子狭窄，节假日拥挤，部分店铺价格虚高', 'https://www.xiaohongshu.com/explore/田子坊攻略,https://www.xiaohongshu.com/explore/田子坊拍照', '文化街区', 4.3, 6780, true);

-- 朱家角古镇
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('朱家角古镇', '中国', '上海市', '上海', '青浦区', '上海市青浦区朱家角镇', 31.1068, 121.0558, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Zhujiajiao_Water_Town_2018.jpg/800px-Zhujiajiao_Water_Town_2018.jpg', '上海保存最完整的江南水乡古镇，有"上海威尼斯"之称', 0.00, '古镇免费，部分景点联票60元', '优点：水乡风情浓郁，放生桥、北大街值得一游；缺点：位置较远，商业化严重，旺季人多', 'https://www.xiaohongshu.com/explore/朱家角攻略,https://www.xiaohongshu.com/explore/朱家角美食', '历史古迹', 4.5, 5430, true);

-- 上海科技馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('上海科技馆', '中国', '上海市', '上海', '浦东新区', '上海市浦东新区世纪大道2000号', 31.2188, 121.5268, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Shanghai_Science_and_Technology_Museum_2018.jpg/800px-Shanghai_Science_and_Technology_Museum_2018.jpg', '上海最大的科普教育基地，集科技展示、互动体验于一体', 45.00, '成人45元，学生23元', '优点：互动展项多，适合亲子，IMAX影院震撼；缺点：周一闭馆，节假日人多，部分项目需另付费', 'https://www.xiaohongshu.com/explore/科技馆攻略,https://www.xiaohongshu.com/explore/科技馆亲子', '博物馆', 4.6, 6230, true);

-- 城隍庙
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('城隍庙', '中国', '上海市', '上海', '黄浦区', '上海市黄浦区方浜中路249号', 31.2278, 121.4908, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/City_God_Temple_of_Shanghai_2018.jpg/800px-City_God_Temple_of_Shanghai_2018.jpg', '上海著名的道教宫观，始建于明代，周边为繁华的城隍庙旅游区', 10.00, '统一10元/人', '优点：香火旺盛，建筑精美，周边小吃丰富；缺点：商业化严重，旺季人多，部分商品价格高', 'https://www.xiaohongshu.com/explore/城隍庙攻略,https://www.xiaohongshu.com/explore/城隍庙美食', '宗教文化', 4.4, 7890, true);

-- 陆家嘴
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('陆家嘴', '中国', '上海市', '上海', '浦东新区', '上海市浦东新区陆家嘴环路', 31.2398, 121.4998, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4d/Lujiazui_2009.jpg/800px-Lujiazui_2009.jpg', '上海金融中心，东方明珠、金茂大厦、上海中心等地标建筑群所在地', 0.00, '免费开放', '优点：现代都市景观震撼，夜景璀璨，拍照出片；缺点：周边消费较高，节假日人多', 'https://www.xiaohongshu.com/explore/陆家嘴攻略,https://www.xiaohongshu.com/explore/陆家嘴夜景', '现代建筑', 4.7, 9870, true);

-- 上海中心大厦
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('上海中心大厦', '中国', '上海市', '上海', '浦东新区', '上海市浦东新区银城中路501号', 31.2358, 121.5018, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Shanghai_Tower_2018.jpg/800px-Shanghai_Tower_2018.jpg', '中国第一高楼，世界第二高楼，高632米，设有"上海之巅"观光厅', 180.00, '上海之巅观光厅180元', '优点：俯瞰全城，玻璃栈道刺激，118层观光厅视野开阔；缺点：门票较贵，排队时间长，天气影响体验', 'https://www.xiaohongshu.com/explore/上海中心攻略,https://www.xiaohongshu.com/explore/上海中心拍照', '现代建筑', 4.6, 8230, true);

-- 新天地
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('新天地', '中国', '上海市', '上海', '黄浦区', '上海市黄浦区太仓路181弄', 31.2208, 121.4738, 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e5/%E4%B8%8A%E6%B5%B7%E6%96%B0%E5%A4%A9%E5%9C%B0%EF%BC%8CNew_World%2CShanghai_-_panoramio_%281%29.jpg/800px-%E4%B8%8A%E6%B5%B7%E6%96%B0%E5%A4%A9%E5%9C%B0%EF%BC%8CNew_World%2CShanghai_-_panoramio_%281%29.jpg', '上海最具特色的石库门建筑群落改造的时尚休闲区', 0.00, '免费开放', '优点：中西合璧，氛围优雅，餐饮购物丰富；缺点：消费较高，节假日人多，面积较小', 'https://www.xiaohongshu.com/explore/新天地攻略,https://www.xiaohongshu.com/explore/新天地拍照', '文化街区', 4.5, 6540, true);

-- 上海野生动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('上海野生动物园', '中国', '上海市', '上海', '浦东新区', '上海市浦东新区南六公路178号', 31.0888, 121.6888, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5d/%E4%B8%8A%E6%B5%B7%E9%87%8E%E7%94%9F%E5%8A%A8%E7%89%A9%E5%9B%AD%E8%BF%9B%E5%8F%A3%E5%A4%84%E4%B8%AA%E5%9C%B0%E7%90%83.jpg/800px-%E4%B8%8A%E6%B5%B7%E9%87%8E%E7%94%9F%E5%8A%A8%E7%89%A9%E5%9B%AD%E8%BF%9B%E5%8F%A3%E5%A4%84%E4%B8%AA%E5%9C%B0%E7%90%83.jpg', '中国首座国家级野生动物园，汇集世界各地珍稀动物', 130.00, '成人130元，儿童65元', '优点：动物种类丰富，车入区体验独特，适合亲子；缺点：面积大需体力，夏季炎热，部分场馆需另付费', 'https://www.xiaohongshu.com/explore/野生动物园攻略,https://www.xiaohongshu.com/explore/野生动物园亲子', '亲子游乐', 4.5, 7650, true);

-- 上海海洋水族馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('上海海洋水族馆', '中国', '上海市', '上海', '浦东新区', '上海市浦东新区陆家嘴环路1388号', 31.2398, 121.4968, 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ec/Shark_SHA_1.jpg/800px-Shark_SHA_1.jpg', '亚洲最大的海洋水族馆之一，拥有世界最长的海底隧道', 160.00, '成人160元，儿童110元', '优点：海底隧道震撼，海洋生物丰富，适合亲子；缺点：门票较贵，面积较小，节假日人多', 'https://www.xiaohongshu.com/explore/海洋水族馆攻略,https://www.xiaohongshu.com/explore/海洋水族馆拍照', '亲子游乐', 4.4, 5430, true);

-- 世博园区
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('世博园区', '中国', '上海市', '上海', '浦东新区', '上海市浦东新区世博大道', 31.1788, 121.4888, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a5/Chinese_pavilion_Axis.jpg/800px-Chinese_pavilion_Axis.jpg', '2010年世博会举办地，现为中国馆、中华艺术宫等文化场馆聚集区', 0.00, '免费开放，部分场馆收费', '优点：建筑独特，中国馆壮观，适合拍照；缺点：部分场馆需另购票，周边商业配套少', 'https://www.xiaohongshu.com/explore/世博园区攻略,https://www.xiaohongshu.com/explore/世博园区拍照', '现代建筑', 4.3, 4560, true);

-- 上海环球金融中心
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('上海环球金融中心', '中国', '上海市', '上海', '浦东新区', '上海市浦东新区世纪大道100号', 31.2338, 121.5008, 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/bd/Shanghai_World_Financial_Center_-_JinMao_Tower_-_Shanghai_Tower_--_2013.03.02.jpg/800px-Shanghai_World_Financial_Center_-_JinMao_Tower_-_Shanghai_Tower_--_2013.03.02.jpg', '上海地标性建筑，高492米，100层设有观光天阁', 180.00, '94层110元，100层180元', '优点：俯瞰全城，玻璃栈道刺激，夜景美；缺点：门票较贵，排队时间长，天气影响体验', 'https://www.xiaohongshu.com/explore/环球金融中心攻略,https://www.xiaohongshu.com/explore/环球金融中心拍照', '现代建筑', 4.5, 5890, true);

-- 上海欢乐谷
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('上海欢乐谷', '中国', '上海市', '上海', '松江区', '上海市松江区林湖路888号', 31.0888, 121.1888, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5d/Happy_Valley_Shanghai1.jpg/800px-Happy_Valley_Shanghai1.jpg', '上海大型主题乐园，拥有众多刺激的游乐设施', 230.00, '全日票230元，夜场票120元', '优点：项目刺激，适合年轻人，夜场氛围好；缺点：位置较远，排队时间长，夏季炎热', 'https://www.xiaohongshu.com/explore/欢乐谷攻略,https://www.xiaohongshu.com/explore/欢乐谷拍照', '主题乐园', 4.4, 6780, true);
