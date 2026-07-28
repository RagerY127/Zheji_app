-- 三亚景点初始数据
-- 包含18个三亚热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 亚龙湾
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('亚龙湾', '中国', '海南省', '三亚', '吉阳区', '海南省三亚市吉阳区亚龙湾', 18.1914, 109.6404, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Yalong_Bay_2019.jpg/800px-Yalong_Bay_2019.jpg', '天下第一湾，碧海蓝天，沙质细腻，三亚最美海湾', 0.00, '免费开放', '优点：海水清澈，沙滩细腻，高端酒店聚集，适合度假；缺点：消费较高，节假日人多，距离市区较远', 'https://www.xiaohongshu.com/explore/亚龙湾攻略,https://www.xiaohongshu.com/explore/亚龙湾拍照', '自然风景', 4.8, 14580, true);

-- 天涯海角
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('天涯海角', '中国', '海南省', '三亚', '天涯区', '海南省三亚市天涯区天涯镇', 18.2834, 109.4134, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Tianya_Haijiao_2019.jpg/800px-Tianya_Haijiao_2019.jpg', '海南标志性景点，天之涯海之角，浪漫打卡地', 68.00, '旺季68元/淡季60元', '优点：地标景点，拍照出片，寓意浪漫，海景优美；缺点：商业化严重，门票较贵，旺季人多', 'https://www.xiaohongshu.com/explore/天涯海角攻略,https://www.xiaohongshu.com/explore/天涯海角拍照', '自然风景', 4.5, 12340, true);

-- 南山寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南山寺', '中国', '海南省', '三亚', '崖州区', '海南省三亚市崖州区南山文化旅游区', 18.2934, 109.2134, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Nanshan_Temple_2019.jpg/800px-Nanshan_Temple_2019.jpg', '108米海上观音像，佛教文化圣地，祈福胜地', 108.00, '统一108元/人', '优点：观音像震撼，佛教文化浓厚，祈福灵验，海景优美；缺点：门票较贵，面积大需体力，旺季人多', 'https://www.xiaohongshu.com/explore/南山寺攻略,https://www.xiaohongshu.com/explore/南山寺祈福', '历史古迹', 4.7, 11230, true);

-- 蜈支洲岛
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('蜈支洲岛', '中国', '海南省', '三亚', '海棠区', '海南省三亚市海棠区蜈支洲岛', 18.3134, 109.7834, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Wuzhizhou_Island_2019.jpg/800px-Wuzhizhou_Island_2019.jpg', '中国马尔代夫，潜水胜地，海水清澈见底', 144.00, '门票144元含往返船票', '优点：海水清澈，潜水胜地，沙滩优美，适合度假；缺点：门票较贵，节假日人多，需提前预约', 'https://www.xiaohongshu.com/explore/蜈支洲岛攻略,https://www.xiaohongshu.com/explore/蜈支洲岛潜水', '自然风景', 4.8, 13450, true);

-- 大东海
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大东海', '中国', '海南省', '三亚', '吉阳区', '海南省三亚市吉阳区大东海', 18.2234, 109.5034, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Dadonghai_2019.jpg/800px-Dadonghai_2019.jpg', '三亚最早开发的海滩，交通便利，水上项目丰富', 0.00, '免费开放', '优点：交通便利，免费开放，水上项目多，夜生活丰富；缺点：水质一般，节假日人多，商业化严重', 'https://www.xiaohongshu.com/explore/大东海攻略,https://www.xiaohongshu.com/explore/大东海拍照', '自然风景', 4.4, 10890, true);

-- 三亚湾
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('三亚湾', '中国', '海南省', '三亚', '天涯区', '海南省三亚市天涯区三亚湾', 18.2534, 109.4534, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Sanya_Bay_2019.jpg/800px-Sanya_Bay_2019.jpg', '椰梦长廊，日落观赏地，滨海风光带', 0.00, '免费开放', '优点：日落绝美，椰梦长廊，适合散步拍照，免费开放；缺点：水质一般，节假日人多，部分区域较吵', 'https://www.xiaohongshu.com/explore/三亚湾攻略,https://www.xiaohongshu.com/explore/三亚湾日落', '自然风景', 4.6, 12670, true);

-- 呀诺达雨林文化旅游区
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('呀诺达雨林文化旅游区', '中国', '海南省', '三亚', '保亭县', '海南省保亭黎族苗族自治县呀诺达', 18.3834, 109.5834, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Yanoda_Rainforest_2019.jpg/800px-Yanoda_Rainforest_2019.jpg', '热带雨林秘境，天然氧吧，生态旅游区', 158.00, '门票158元含往返游览车', '优点：热带雨林景观，空气清新，踏瀑戏水好玩，生态好；缺点：门票较贵，位置较远，需一整天', 'https://www.xiaohongshu.com/explore/呀诺达攻略,https://www.xiaohongshu.com/explore/呀诺达拍照', '自然风景', 4.7, 8230, true);

-- 槟榔谷黎苗文化旅游区
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('槟榔谷黎苗文化旅游区', '中国', '海南省', '三亚', '保亭县', '海南省保亭黎族苗族自治县槟榔谷', 18.4134, 109.5534, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Binglanggu_2019.jpg/800px-Binglanggu_2019.jpg', '黎族苗族文化展示，非遗传承地，民族风情体验', 90.00, '门票90元含往返游览车', '优点：民族文化浓厚，非遗展示精彩，表演好看，体验独特；缺点：位置较远，商业化较重，部分项目另收费', 'https://www.xiaohongshu.com/explore/槟榔谷攻略,https://www.xiaohongshu.com/explore/槟榔谷拍照', '文化街区', 4.5, 6780, true);

-- 西岛
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('西岛', '中国', '海南省', '三亚', '天涯区', '海南省三亚市天涯区西岛', 18.2334, 109.3834, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Xidao_Island_2019.jpg/800px-Xidao_Island_2019.jpg', '渔村文化岛，海上运动胜地，休闲度假好去处', 95.00, '门票95元含往返船票', '优点：渔村风情，海上项目多，适合潜水，人少景美；缺点：面积较小，旺季人多，需提前预约', 'https://www.xiaohongshu.com/explore/西岛攻略,https://www.xiaohongshu.com/explore/西岛拍照', '自然风景', 4.5, 5670, true);

-- 鹿回头
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('鹿回头', '中国', '海南省', '三亚', '吉阳区', '海南省三亚市吉阳区鹿回头', 18.2134, 109.4934, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Luhuitou_2019.jpg/800px-Luhuitou_2019.jpg', '三亚市区最高点，俯瞰全城，夜景绝佳', 45.00, '统一45元/人', '优点：三亚全景，夜景绝美，浪漫传说，适合拍照；缺点：面积较小，旺季人多，需爬山或乘车', 'https://www.xiaohongshu.com/explore/鹿回头攻略,https://www.xiaohongshu.com/explore/鹿回头夜景', '自然风景', 4.6, 7890, true);

-- 大小洞天
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大小洞天', '中国', '海南省', '三亚', '崖州区', '海南省三亚市崖州区大小洞天', 18.2734, 109.1834, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Daxiaodongtian_2019.jpg/800px-Daxiaodongtian_2019.jpg', '道教文化胜地，海蚀地貌奇观，长寿谷', 90.00, '统一90元/人', '优点：海蚀地貌奇特，道教文化浓厚，海景优美，适合拍照；缺点：门票较贵，位置较远，旺季人多', 'https://www.xiaohongshu.com/explore/大小洞天攻略,https://www.xiaohongshu.com/explore/大小洞天拍照', '自然风景', 4.5, 6230, true);

-- 三亚千古情
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('三亚千古情', '中国', '海南省', '三亚', '吉阳区', '海南省三亚市吉阳区荔枝沟', 18.2634, 109.5234, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Sanya_Qianguqing_2019.jpg/800px-Sanya_Qianguqing_2019.jpg', '大型歌舞表演，三亚历史文化展示，视觉盛宴', 280.00, '观众席280元，贵宾席380元', '优点：表演震撼，视觉效果佳，了解三亚历史，适合晚上；缺点：门票较贵，需提前购票，节假日难抢', 'https://www.xiaohongshu.com/explore/千古情攻略,https://www.xiaohongshu.com/explore/千古情拍照', '文化街区', 4.7, 9230, true);

-- 亚特兰蒂斯水世界
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('亚特兰蒂斯水世界', '中国', '海南省', '三亚', '海棠区', '海南省三亚市海棠区海棠北路', 18.3234, 109.7334, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Atlantis_Waterpark_2019.jpg/800px-Atlantis_Waterpark_2019.jpg', '大型水上乐园，刺激滑道，亲子水上娱乐', 298.00, '成人票298元，儿童票198元', '优点：项目刺激，设施先进，适合亲子，拍照出片；缺点：门票贵，节假日排队久，需防晒', 'https://www.xiaohongshu.com/explore/亚特兰蒂斯攻略,https://www.xiaohongshu.com/explore/亚特兰蒂斯拍照', '主题乐园', 4.6, 8560, true);

-- 三亚海昌梦幻海洋不夜城
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('三亚海昌梦幻海洋不夜城', '中国', '海南省', '三亚', '海棠区', '海南省三亚市海棠区海棠南路', 18.3034, 109.7234, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Haichang_Dream_Ocean_2019.jpg/800px-Haichang_Dream_Ocean_2019.jpg', '海洋主题不夜城，游乐项目，表演，美食街', 0.00, '免费开放，部分项目收费', '优点：免费入园，海洋主题，夜生活丰富，适合亲子；缺点：部分项目收费，旺季人多，设施较新', 'https://www.xiaohongshu.com/explore/海昌不夜城攻略,https://www.xiaohongshu.com/explore/海昌不夜城拍照', '主题乐园', 4.4, 6890, true);

-- 南湾猴岛
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南湾猴岛', '中国', '海南省', '三亚', '陵水县', '海南省陵水黎族自治县南湾猴岛', 18.3534, 109.9534, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Nanwan_Monkey_Island_2019.jpg/800px-Nanwan_Monkey_Island_2019.jpg', '猕猴保护区，跨海索道，猴戏表演，亲子乐园', 150.00, '门票150元含往返索道', '优点：猕猴可爱，索道刺激，猴戏表演有趣，适合亲子；缺点：位置较远，门票较贵，需注意安全', 'https://www.xiaohongshu.com/explore/猴岛攻略,https://www.xiaohongshu.com/explore/猴岛拍照', '自然风景', 4.5, 5230, true);

-- 分界洲岛
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('分界洲岛', '中国', '海南省', '三亚', '陵水县', '海南省陵水黎族自治县分界洲岛', 18.4834, 110.0534, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Fenjiezhou_Island_2019.jpg/800px-Fenjiezhou_Island_2019.jpg', '南北分界点，潜水胜地，海洋生态保护区', 132.00, '门票132元含往返船票', '优点：海水清澈，潜水胜地，人少景美，生态好；缺点：位置较远，门票较贵，需提前预约', 'https://www.xiaohongshu.com/explore/分界洲岛攻略,https://www.xiaohongshu.com/explore/分界洲岛潜水', '自然风景', 4.7, 4890, true);

-- 三亚水稻国家公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('三亚水稻国家公园', '中国', '海南省', '三亚', '海棠区', '海南省三亚市海棠区海棠南路', 18.2934, 109.6834, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Sanya_Rice_Park_2019.jpg/800px-Sanya_Rice_Park_2019.jpg', '稻田风光，袁隆平水稻基地，科普教育', 50.00, '统一50元/人', '优点：稻田风光美，科普教育，适合拍照，了解农业；缺点：季节性较强，位置较偏，设施较新', 'https://www.xiaohongshu.com/explore/水稻公园攻略,https://www.xiaohongshu.com/explore/水稻公园拍照', '自然风景', 4.3, 3890, true);

-- 凤凰岛
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('凤凰岛', '中国', '海南省', '三亚', '天涯区', '海南省三亚市天涯区凤凰岛', 18.2434, 109.4734, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Fenghuang_Island_2019.jpg/800px-Fenghuang_Island_2019.jpg', '人工岛，国际邮轮港，现代建筑，夜景璀璨', 0.00, '免费开放', '优点：现代建筑美，夜景璀璨，邮轮体验，适合拍照；缺点：商业配套少，部分区域未开发，需提前预约', 'https://www.xiaohongshu.com/explore/凤凰岛攻略,https://www.xiaohongshu.com/explore/凤凰岛夜景', '现代建筑', 4.4, 4560, true);
