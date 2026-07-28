-- 深圳景点初始数据
-- 包含18个深圳热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 世界之窗
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('世界之窗', '中国', '广东省', '深圳', '南山区', '深圳市南山区深南大道9037号', 22.5347, 113.9747, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Window_of_the_World_Shenzhen_2018.jpg/800px-Window_of_the_World_Shenzhen_2018.jpg', '深圳著名主题乐园，汇集世界130个著名景观，缩微奇观', 220.00, '全日票220元，夜场票80元', '优点：世界景观一网打尽，拍照出片，适合亲子；缺点：门票较贵，部分模型较小，节假日人多', 'https://www.xiaohongshu.com/explore/世界之窗攻略,https://www.xiaohongshu.com/explore/世界之窗拍照', '主题乐园', 4.5, 12450, true);

-- 欢乐海岸
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('欢乐海岸', '中国', '广东省', '深圳', '南山区', '深圳市南山区白石路东8号', 22.5247, 113.9647, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/OCT_Harbour_Shenzhen_2018.jpg/800px-OCT_Harbour_Shenzhen_2018.jpg', '集文化、旅游、商业于一体的城市综合体，深圳湾畔的休闲胜地', 0.00, '免费开放', '优点：环境优美，餐饮购物丰富，夜景璀璨，适合休闲；缺点：消费较高，节假日人多，部分活动需另付费', 'https://www.xiaohongshu.com/explore/欢乐海岸攻略,https://www.xiaohongshu.com/explore/欢乐海岸夜景', '文化街区', 4.6, 8920, true);

-- 东部华侨城
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('东部华侨城', '中国', '广东省', '深圳', '盐田区', '深圳市盐田区大梅沙东部华侨城', 22.5947, 114.2747, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/OCT_East_Shenzhen_2018.jpg/800px-OCT_East_Shenzhen_2018.jpg', '集休闲度假、山地运动、生态观光于一体的大型综合性旅游度假区', 180.00, '大侠谷180元，茶溪谷180元，联票280元', '优点：项目丰富，自然风光优美，适合亲子；缺点：位置较远，门票较贵，需一整天游玩', 'https://www.xiaohongshu.com/explore/东部华侨城攻略,https://www.xiaohongshu.com/explore/东部华侨城拍照', '主题乐园', 4.5, 7650, true);

-- 大梅沙海滨公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大梅沙海滨公园', '中国', '广东省', '深圳', '盐田区', '深圳市盐田区大梅沙海滨公园', 22.5947, 114.3047, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Dameisha_Beach_Shenzhen_2018.jpg/800px-Dameisha_Beach_Shenzhen_2018.jpg', '深圳最长的海滩，沙质细白，海水清澈，是游泳度假的理想之地', 0.00, '免费开放，需预约', '优点：海滩宽阔，沙质细腻，海水清澈；缺点：节假日人极多，需提前预约，周边消费较高', 'https://www.xiaohongshu.com/explore/大梅沙攻略,https://www.xiaohongshu.com/explore/大梅沙拍照', '自然风景', 4.4, 10230, true);

-- 小梅沙
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('小梅沙', '中国', '广东省', '深圳', '盐田区', '深圳市盐田区小梅沙海滨公园', 22.5847, 114.3147, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Xiaomeisha_Beach_Shenzhen_2018.jpg/800px-Xiaomeisha_Beach_Shenzhen_2018.jpg', '深圳著名的海滨浴场，被誉为"东方夏威夷"，环境幽静', 50.00, '门票50元/人', '优点：环境幽静，海水清澈，沙质细腻；缺点：门票较贵，面积较小，节假日人多', 'https://www.xiaohongshu.com/explore/小梅沙攻略,https://www.xiaohongshu.com/explore/小梅沙拍照', '自然风景', 4.3, 5430, true);

-- 深圳湾公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('深圳湾公园', '中国', '广东省', '深圳', '南山区', '深圳市南山区滨海大道', 22.5047, 113.9447, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Shenzhen_Bay_Park_2018.jpg/800px-Shenzhen_Bay_Park_2018.jpg', '深圳最美的滨海公园，全长13公里，可远眺香港', 0.00, '免费开放', '优点：海景优美，适合骑行散步，日落绝美；缺点：节假日人多，周边商业配套少', 'https://www.xiaohongshu.com/explore/深圳湾攻略,https://www.xiaohongshu.com/explore/深圳湾日落', '自然风景', 4.7, 11230, true);

-- 莲花山公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('莲花山公园', '中国', '广东省', '深圳', '福田区', '深圳市福田区莲花街道红荔路', 22.5547, 114.0547, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Lianhua_Mountain_Park_Shenzhen_2018.jpg/800px-Lianhua_Mountain_Park_Shenzhen_2018.jpg', '深圳市中心公园，山顶广场可俯瞰深圳全景，邓小平铜像矗立于此', 0.00, '免费开放', '优点：位置便利，登顶可俯瞰全城，邓小平铜像打卡；缺点：山不高，面积较小，节假日人多', 'https://www.xiaohongshu.com/explore/莲花山攻略,https://www.xiaohongshu.com/explore/莲花山全景', '自然风景', 4.6, 8920, true);

-- 仙湖植物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('仙湖植物园', '中国', '广东省', '深圳', '罗湖区', '深圳市罗湖区莲塘仙湖路160号', 22.5747, 114.1547, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Xianhu_Botanical_Garden_Shenzhen_2018.jpg/800px-Xianhu_Botanical_Garden_Shenzhen_2018.jpg', '集植物收集、研究、科普、旅游于一体的植物园，弘法寺坐落于此', 15.00, '统一15元/人', '优点：植物种类丰富，弘法寺香火旺盛，环境优美；缺点：需步行较长距离，节假日人多', 'https://www.xiaohongshu.com/explore/仙湖植物园攻略,https://www.xiaohongshu.com/explore/仙湖植物园弘法寺', '自然风景', 4.5, 6780, true);

-- 锦绣中华民俗村
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('锦绣中华民俗村', '中国', '广东省', '深圳', '南山区', '深圳市南山区深南大道9003号', 22.5347, 113.9647, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Splendid_China_Folk_Village_Shenzhen_2018.jpg/800px-Splendid_China_Folk_Village_Shenzhen_2018.jpg', '中国第一个文化主题公园，汇集中国各民族建筑和民俗文化', 200.00, '锦绣中华200元，民俗村200元，联票220元', '优点：民族文化丰富，建筑精美，演出精彩；缺点：门票较贵，部分区域较小，节假日人多', 'https://www.xiaohongshu.com/explore/锦绣中华攻略,https://www.xiaohongshu.com/explore/锦绣中华拍照', '主题乐园', 4.4, 5430, true);

-- 深圳野生动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('深圳野生动物园', '中国', '广东省', '深圳', '南山区', '深圳市南山区西丽湖路4086号', 22.5947, 113.9347, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Shenzhen_Wild_Animal_Park_2018.jpg/800px-Shenzhen_Wild_Animal_Park_2018.jpg', '中国第一座大型城市野生动物园，汇集世界各地珍稀动物', 240.00, '成人240元，儿童140元', '优点：动物种类丰富，表演精彩，适合亲子；缺点：门票较贵，面积大需体力，夏季炎热', 'https://www.xiaohongshu.com/explore/深圳野生动物园攻略,https://www.xiaohongshu.com/explore/深圳野生动物园亲子', '亲子游乐', 4.5, 7650, true);

-- 深圳博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('深圳博物馆', '中国', '广东省', '深圳', '福田区', '深圳市福田区福中市民中心A区', 22.5447, 114.0547, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Shenzhen_Museum_2018.jpg/800px-Shenzhen_Museum_2018.jpg', '展示深圳历史文化和改革开放成就的综合性博物馆', 0.00, '免费，需提前预约', '优点：展览丰富，免费参观，了解深圳历史；缺点：需提前预约，周一闭馆，节假日人多', 'https://www.xiaohongshu.com/explore/深圳博物馆攻略,https://www.xiaohongshu.com/explore/深圳博物馆展览', '博物馆', 4.6, 5430, true);

-- 深圳欢乐谷
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('深圳欢乐谷', '中国', '广东省', '深圳', '南山区', '深圳市南山区侨城西街1号', 22.5447, 113.9747, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Shenzhen_Happy_Valley_2018.jpg/800px-Shenzhen_Happy_Valley_2018.jpg', '深圳大型现代主题乐园，拥有众多刺激的游乐设施', 230.00, '全日票230元，夜场票120元', '优点：项目刺激，适合年轻人，夜场氛围好；缺点：门票较贵，排队时间长，节假日人多', 'https://www.xiaohongshu.com/explore/深圳欢乐谷攻略,https://www.xiaohongshu.com/explore/深圳欢乐谷拍照', '主题乐园', 4.5, 8920, true);

-- 深圳海洋世界
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('深圳海洋世界', '中国', '广东省', '深圳', '盐田区', '深圳市盐田区小梅沙海滨', 22.5847, 114.3147, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Shenzhen_Ocean_World_2018.jpg/800px-Shenzhen_Ocean_World_2018.jpg', '集海洋动物展示、海洋剧场、游乐设施于一体的海洋主题公园', 180.00, '成人180元，儿童120元', '优点：海洋生物丰富，海豚表演精彩，适合亲子；缺点：门票较贵，面积较小，节假日人多', 'https://www.xiaohongshu.com/explore/深圳海洋世界攻略,https://www.xiaohongshu.com/explore/深圳海洋世界海豚', '亲子游乐', 4.3, 5430, true);

-- 大鹏古城
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大鹏古城', '中国', '广东省', '深圳', '大鹏新区', '深圳市大鹏新区鹏城社区', 22.5947, 114.4847, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Dapeng_Ancient_City_Shenzhen_2018.jpg/800px-Dapeng_Ancient_City_Shenzhen_2018.jpg', '深圳保存最完整的古城，始建于明代，有"沿海所城，大鹏为最"之称', 0.00, '免费开放', '优点：历史底蕴深厚，建筑古朴，拍照出片；缺点：位置较远，商业化程度一般，周边配套少', 'https://www.xiaohongshu.com/explore/大鹏古城攻略,https://www.xiaohongshu.com/explore/大鹏古城拍照', '历史古迹', 4.4, 4560, true);

-- 较场尾
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('较场尾', '中国', '广东省', '深圳', '大鹏新区', '深圳市大鹏新区较场尾', 22.5847, 114.4947, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Jiaochangwei_Shenzhen_2018.jpg/800px-Jiaochangwei_Shenzhen_2018.jpg', '深圳著名的民宿聚集地，被誉为"深圳鼓浪屿"，海景优美', 0.00, '免费开放', '优点：民宿特色鲜明，海景优美，适合度假；缺点：位置较远，节假日人多，消费较高', 'https://www.xiaohongshu.com/explore/较场尾攻略,https://www.xiaohongshu.com/explore/较场尾民宿', '自然风景', 4.5, 6780, true);

-- 杨梅坑
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('杨梅坑', '中国', '广东省', '深圳', '大鹏新区', '深圳市大鹏新区南澳杨梅坑', 22.5347, 114.5547, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Yangmeikeng_Shenzhen_2018.jpg/800px-Yangmeikeng_Shenzhen_2018.jpg', '深圳最美的溪谷，山海相接，是骑行和徒步的绝佳去处', 0.00, '免费开放', '优点：自然风光优美，适合骑行徒步，海水清澈；缺点：位置较远，交通不便，周边配套少', 'https://www.xiaohongshu.com/explore/杨梅坑攻略,https://www.xiaohongshu.com/explore/杨梅坑骑行', '自然风景', 4.6, 5430, true);

-- 西涌海滩
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('西涌海滩', '中国', '广东省', '深圳', '大鹏新区', '深圳市大鹏新区南澳西涌', 22.4847, 114.5347, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6d/Xichong_Beach_Shenzhen_2018.jpg/800px-Xichong_Beach_Shenzhen_2018.jpg', '深圳最美的海滩之一，沙质细白，海水清澈，是冲浪和露营的胜地', 13.00, '门票13元/人', '优点：沙质细腻，海水清澈，适合冲浪露营；缺点：位置较远，交通不便，节假日人多', 'https://www.xiaohongshu.com/explore/西涌攻略,https://www.xiaohongshu.com/explore/西涌冲浪', '自然风景', 4.7, 7650, true);

-- 东涌海滩
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('东涌海滩', '中国', '广东省', '深圳', '大鹏新区', '深圳市大鹏新区南澳东涌', 22.4947, 114.5447, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Dongchong_Beach_Shenzhen_2018.jpg/800px-Dongchong_Beach_Shenzhen_2018.jpg', '深圳原生态海滩，沙质细白，海水清澈，是徒步和露营的好去处', 13.00, '门票13元/人', '优点：原生态，沙质细腻，海水清澈；缺点：位置较远，交通不便，配套较少', 'https://www.xiaohongshu.com/explore/东涌攻略,https://www.xiaohongshu.com/explore/东涌露营', '自然风景', 4.5, 4560, true);
