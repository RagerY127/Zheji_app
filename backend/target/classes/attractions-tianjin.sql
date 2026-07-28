-- 天津景点初始数据
-- 包含18个天津热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 天津之眼
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('天津之眼', '中国', '天津市', '天津', '河北区', '天津市河北区三岔河口永乐桥上', 39.145234, 117.178759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Tianjin_Eye_2019.08.18_10-15-22.jpg/800px-Tianjin_Eye_2019.08.18_10-15-22.jpg', '世界上唯一建在桥上的摩天轮，天津地标性建筑', 50.00, '统一50元/人', '优点：天津地标，夜景美，俯瞰海河风光；缺点：节假日排队久，时间较短', 'https://www.xiaohongshu.com/explore/天津之眼攻略,https://www.xiaohongshu.com/explore/天津之眼夜景', '现代建筑', 4.6, 12450, true);

-- 五大道
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('五大道', '中国', '天津市', '天津', '和平区', '天津市和平区五大道地区', 39.118234, 117.208759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Wudadao_2019.08.18_08-45-22.jpg/800px-Wudadao_2019.08.18_08-45-22.jpg', '天津小洋楼聚集地，万国建筑博览苑', 0.00, '免费开放，马车80元', '优点：欧式建筑精美，适合拍照，文化底蕴深；缺点：面积大需步行，马车较贵', 'https://www.xiaohongshu.com/explore/五大道攻略,https://www.xiaohongshu.com/explore/五大道拍照', '历史古迹', 4.7, 10230, true);

-- 意式风情区
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('意式风情区', '中国', '天津市', '天津', '河北区', '天津市河北区意式风情区', 39.138234, 117.188759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Italian_Style_Quarter_2019.08.18_14-15-22.jpg/800px-Italian_Style_Quarter_2019.08.18_14-15-22.jpg', '意大利境外保存最完整的意大利风格建筑群', 0.00, '免费开放', '优点：欧式风情浓郁，拍照出片，餐厅酒吧多；缺点：商业化严重，部分店铺价格高', 'https://www.xiaohongshu.com/explore/意式风情区攻略,https://www.xiaohongshu.com/explore/意式风情区拍照', '文化街区', 4.5, 8920, true);

-- 古文化街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('古文化街', '中国', '天津市', '天津', '南开区', '天津市南开区通北路', 39.138234, 117.178759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Ancient_Culture_Street_2019.08.18_09-35-22.jpg/800px-Ancient_Culture_Street_2019.08.18_09-35-22.jpg', '天津老字号店民间手工艺品得集中地，津门十景之一', 0.00, '免费开放', '优点：津味浓厚，老字号众多，泥人张、杨柳青年画；缺点：商业化严重，节假日拥挤', 'https://www.xiaohongshu.com/explore/古文化街攻略,https://www.xiaohongshu.com/explore/古文化街美食', '文化街区', 4.6, 9870, true);

-- 瓷房子
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('瓷房子', '中国', '天津市', '天津', '和平区', '天津市和平区赤峰道72号', 39.120234, 117.205759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Porcelain_House_2019.08.19_15-45-22.jpg/800px-Porcelain_House_2019.08.19_15-45-22.jpg', '用古瓷片装饰的法国建筑，独特的艺术风格', 50.00, '统一50元/人', '优点：建筑独特，拍照出片，艺术价值高；缺点：面积小，性价比一般', 'https://www.xiaohongshu.com/explore/瓷房子攻略,https://www.xiaohongshu.com/explore/瓷房子拍照', '现代建筑', 4.4, 6540, true);

-- 黄崖关长城
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('黄崖关长城', '中国', '天津市', '天津', '蓟州区', '天津市蓟州区黄崖关', 40.185234, 117.395759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/93/Huangyaguan_Great_Wall_2019.08.19_13-45-22.jpg/800px-Huangyaguan_Great_Wall_2019.08.19_13-45-22.jpg', '津门十景之一，明代长城重要关隘', 65.00, '统一65元/人', '优点：长城壮观，游客较少，秋季红叶美；缺点：位置较远，需自驾，爬升较累', 'https://www.xiaohongshu.com/explore/黄崖关攻略,https://www.xiaohongshu.com/explore/黄崖关长城', '历史古迹', 4.7, 4230, true);

-- 盘山风景区
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('盘山风景区', '中国', '天津市', '天津', '蓟州区', '天津市蓟州区官庄镇盘山风景区', 40.085234, 117.295759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/Panshan_Mountain_2019.08.19_14-45-22.jpg/800px-Panshan_Mountain_2019.08.19_14-45-22.jpg', '乾隆皇帝曾32次登临，"早知有盘山，何必下江南"', 78.00, '统一78元/人', '优点：自然风光优美，历史底蕴深，秋季红叶美；缺点：位置较远，需一整天，门票较贵', 'https://www.xiaohongshu.com/explore/盘山攻略,https://www.xiaohongshu.com/explore/盘山红叶', '自然风景', 4.6, 5890, true);

-- 天津欢乐谷
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('天津欢乐谷', '中国', '天津市', '天津', '东丽区', '天津市东丽区东丽湖旅游度假区', 39.085234, 117.395759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1a/Tianjin_Happy_Valley_2019.08.20_09-15-22.jpg/800px-Tianjin_Happy_Valley_2019.08.20_09-15-22.jpg', '大型主题乐园，集游乐、休闲、度假于一体', 230.00, '全价票230元/人', '优点：游乐项目多，适合亲子，夜场精彩；缺点：门票贵，位置较偏，节假日排队', 'https://www.xiaohongshu.com/explore/欢乐谷攻略,https://www.xiaohongshu.com/explore/欢乐谷夜场', '主题乐园', 4.5, 7650, true);

-- 天津海昌极地海洋世界
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('天津海昌极地海洋世界', '中国', '天津市', '天津', '滨海新区', '天津市滨海新区响螺湾商务区', 39.025234, 117.655759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2c/Tianjin_Haichang_Polar_Ocean_World_2019.08.20_10-15-22.jpg/800px-Tianjin_Haichang_Polar_Ocean_World_2019.08.20_10-15-22.jpg', '集极地动物、海洋生物展示于一体的海洋主题公园', 200.00, '全价票200元/人', '优点：极地动物丰富，白鲸海豚表演精彩；缺点：门票贵，位置较偏', 'https://www.xiaohongshu.com/explore/海昌极地攻略,https://www.xiaohongshu.com/explore/海昌极地白鲸', '主题乐园', 4.4, 5230, true);

-- 天津博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('天津博物馆', '中国', '天津市', '天津', '河西区', '天津市河西区平江道62号', 39.085234, 117.215759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3d/Tianjin_Museum_2019.08.20_11-45-22.jpg/800px-Tianjin_Museum_2019.08.20_11-45-22.jpg', '展示天津历史文化的综合性博物馆', 0.00, '免费，需预约', '优点：馆藏丰富，展览质量高，免费参观；缺点：需提前预约，周一闭馆', 'https://www.xiaohongshu.com/explore/天津博物馆攻略,https://www.xiaohongshu.com/explore/天津博物馆展览', '博物馆', 4.7, 4560, true);

-- 天津自然博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('天津自然博物馆', '中国', '天津市', '天津', '河西区', '天津市河西区平江道62号', 39.086234, 117.216759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Tianjin_Natural_History_Museum_2019.08.20_12-15-22.jpg/800px-Tianjin_Natural_History_Museum_2019.08.20_12-15-22.jpg', '展示自然历史的博物馆，与天津博物馆相邻', 0.00, '免费，需预约', '优点：展品丰富，恐龙化石震撼，适合亲子；缺点：需提前预约，周一闭馆', 'https://www.xiaohongshu.com/explore/自然博物馆攻略,https://www.xiaohongshu.com/explore/自然博物馆恐龙', '博物馆', 4.6, 3890, true);

-- 天津滨海图书馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('天津滨海图书馆', '中国', '天津市', '天津', '滨海新区', '天津市滨海新区文化商务区', 39.025234, 117.725759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Binhai_Library_2019.08.21_08-45-22.jpg/800px-Binhai_Library_2019.08.21_08-45-22.jpg', '网红图书馆，"滨海之眼"设计独特', 0.00, '免费开放', '优点：建筑设计震撼，拍照出片，免费参观；缺点：位置较偏，周边商业少', 'https://www.xiaohongshu.com/explore/滨海图书馆攻略,https://www.xiaohongshu.com/explore/滨海图书馆拍照', '现代建筑', 4.8, 6780, true);

-- 南市食品街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南市食品街', '中国', '天津市', '天津', '南开区', '天津市南开区南市食品街', 39.125234, 117.178759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Nanshi_Food_Street_2019.08.21_09-15-22.jpg/800px-Nanshi_Food_Street_2019.08.21_09-15-22.jpg', '天津美食聚集地，品尝天津小吃的最佳去处', 0.00, '免费开放', '优点：天津小吃齐全，狗不理包子、耳朵眼炸糕；缺点：商业化严重，部分店铺价格高', 'https://www.xiaohongshu.com/explore/南市食品街攻略,https://www.xiaohongshu.com/explore/南市食品街美食', '文化街区', 4.3, 8230, true);

-- 杨柳青古镇
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('杨柳青古镇', '中国', '天津市', '天津', '西青区', '天津市西青区杨柳青镇', 39.145234, 117.008759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Yangliuqing_Ancient_Town_2019.08.21_10-15-22.jpg/800px-Yangliuqing_Ancient_Town_2019.08.21_10-15-22.jpg', '千年古镇，杨柳青年画发源地，石家大院闻名', 20.00, '石家大院20元/人', '优点：年画文化独特，石家大院精美，古镇风貌好；缺点：位置较偏，部分景点需另付费', 'https://www.xiaohongshu.com/explore/杨柳青攻略,https://www.xiaohongshu.com/explore/杨柳青年画', '文化街区', 4.5, 4560, true);

-- 独乐寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('独乐寺', '中国', '天津市', '天津', '蓟州区', '天津市蓟州区武定街41号', 40.045234, 117.408759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Dule_Temple_2019.08.21_11-45-22.jpg/800px-Dule_Temple_2019.08.21_11-45-22.jpg', '中国现存著名的辽代佛教寺院，观音阁闻名', 40.00, '统一40元/人', '优点：历史悠久，辽代建筑珍贵，观音阁震撼；缺点：位置较远，需自驾', 'https://www.xiaohongshu.com/explore/独乐寺攻略,https://www.xiaohongshu.com/explore/独乐寺观音阁', '宗教文化', 4.7, 3890, true);

-- 大悲禅院
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大悲禅院', '中国', '天津市', '天津', '河北区', '天津市河北区天纬路26号', 39.148234, 117.188759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/93/Dabei_Temple_2019.08.21_12-15-22.jpg/800px-Dabei_Temple_2019.08.21_12-15-22.jpg', '天津最大的佛教寺院，香火旺盛', 5.00, '统一5元/人', '优点：香火旺盛，建筑精美，位置便利；缺点：面积不大，旺季人多', 'https://www.xiaohongshu.com/explore/大悲禅院攻略,https://www.xiaohongshu.com/explore/大悲禅院祈福', '宗教文化', 4.5, 4230, true);

-- 天津动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('天津动物园', '中国', '天津市', '天津', '南开区', '天津市南开区水上公园南路', 39.085234, 117.155759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/Tianjin_Zoo_2019.08.21_13-45-22.jpg/800px-Tianjin_Zoo_2019.08.21_13-45-22.jpg', '天津市最大的动物园，大熊猫馆闻名', 20.00, '统一20元/人', '优点：动物种类多，大熊猫必看，适合亲子；缺点：旺季人多，部分场馆需另付费', 'https://www.xiaohongshu.com/explore/天津动物园攻略,https://www.xiaohongshu.com/explore/天津动物园熊猫', '亲子游乐', 4.4, 5230, true);

-- 天津水上公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('天津水上公园', '中国', '天津市', '天津', '南开区', '天津市南开区水上公园南路', 39.086234, 117.156759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1a/Tianjin_Water_Park_2019.08.21_14-15-22.jpg/800px-Tianjin_Water_Park_2019.08.21_14-15-22.jpg', '天津市最大的综合性公园，湖光山色优美', 0.00, '免费开放', '优点：湖面开阔，适合散步泛舟，免费参观；缺点：旺季人多，部分游乐设施需另付费', 'https://www.xiaohongshu.com/explore/水上公园攻略,https://www.xiaohongshu.com/explore/水上公园泛舟', '自然风景', 4.5, 6780, true);
