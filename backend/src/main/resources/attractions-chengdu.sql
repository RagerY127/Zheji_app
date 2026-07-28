-- 成都景点初始数据
-- 包含18个成都热门景点,含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 大熊猫繁育研究基地
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大熊猫繁育研究基地', '中国', '四川省', '成都', '成华区', '四川省成都市成华区熊猫大道1375号', 30.738234, 104.145759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0c/Giant_panda_chengdu.jpg/800px-Giant_panda_chengdu.jpg', '世界最大的大熊猫人工繁育基地,可近距离观赏大熊猫和小熊猫', 55.00, '统一55元/人,需提前预约', '优点:大熊猫超多,可看幼崽,环境好;缺点:人多需早到,园区大走路累,夏季较热', 'https://www.xiaohongshu.com/explore/熊猫基地攻略,https://www.xiaohongshu.com/explore/熊猫基地拍照', '自然风景', 4.7, 14580, true);

-- 宽窄巷子
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('宽窄巷子', '中国', '四川省', '成都', '青羊区', '四川省成都市青羊区宽窄巷子', 30.669234, 104.055759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ee/Kuanzhai_Alley_2019.jpg/800px-Kuanzhai_Alley_2019.jpg', '成都三大历史文化名城保护街区之一,清代古街道', 0.00, '免费开放', '优点:老成都风情,美食众多,拍照出片;缺点:商业化严重,节假日拥挤,部分店铺价格高', 'https://www.xiaohongshu.com/explore/宽窄巷子攻略,https://www.xiaohongshu.com/explore/宽窄巷子美食', '文化街区', 4.5, 12340, true);

-- 锦里古街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('锦里古街', '中国', '四川省', '成都', '武侯区', '四川省成都市武侯区武侯祠大街231号', 30.645234, 104.048759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5d/Jinli_Street_2019.jpg/800px-Jinli_Street_2019.jpg', '西蜀历史上最古老、最具有商业气息的街道之一,三国文化主题', 0.00, '免费开放', '优点:夜景美,小吃丰富,三国文化浓厚;缺点:人多拥挤,商业化严重,部分小吃贵', 'https://www.xiaohongshu.com/explore/锦里攻略,https://www.xiaohongshu.com/explore/锦里夜景', '文化街区', 4.4, 11230, true);

-- 武侯祠
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('武侯祠', '中国', '四川省', '成都', '武侯区', '四川省成都市武侯区武侯祠大街231号', 30.646234, 104.049759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Wuhou_Shrine_2019.jpg/800px-Wuhou_Shrine_2019.jpg', '中国唯一的君臣合祀祠庙,纪念刘备、诸葛亮等蜀汉英雄', 50.00, '统一50元/人', '优点:三国文化圣地,红墙竹影拍照出片,历史底蕴深;缺点:旺季人多,部分区域需讲解', 'https://www.xiaohongshu.com/explore/武侯祠攻略,https://www.xiaohongshu.com/explore/武侯祠红墙', '历史古迹', 4.7, 9870, true);

-- 杜甫草堂
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('杜甫草堂', '中国', '四川省', '成都', '青羊区', '四川省成都市青羊区青华路37号', 30.662234, 104.035759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Du_Fu_Thatched_Cottage_2019.jpg/800px-Du_Fu_Thatched_Cottage_2019.jpg', '唐代诗人杜甫流寓成都时的故居,中国文学史上的圣地', 50.00, '统一50元/人', '优点:园林精美,文化气息浓,茅屋故居必看;缺点:面积较小,旺季人多', 'https://www.xiaohongshu.com/explore/杜甫草堂攻略,https://www.xiaohongshu.com/explore/杜甫草堂拍照', '历史古迹', 4.6, 8760, true);

-- 青城山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('青城山', '中国', '四川省', '成都', '都江堰市', '四川省成都市都江堰市青城山镇', 30.901234, 103.569759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Qingcheng_Mountain_2019.jpg/800px-Qingcheng_Mountain_2019.jpg', '道教发源地之一,中国四大道教名山之首,素有"青城天下幽"之称', 80.00, '前山80元/后山20元', '优点:空气清新,道教文化浓,景色幽美;缺点:爬山较累,需一整天,前山后山需分别购票', 'https://www.xiaohongshu.com/explore/青城山攻略,https://www.xiaohongshu.com/explore/青城山道教', '自然风景', 4.8, 10230, true);

-- 都江堰
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('都江堰', '中国', '四川省', '成都', '都江堰市', '四川省成都市都江堰市公园路', 30.997234, 103.610759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2e/Dujiangyan_2019.jpg/800px-Dujiangyan_2019.jpg', '世界文化遗产,中国古代伟大水利工程,至今仍在灌溉', 80.00, '统一80元/人', '优点:古代工程奇迹,景色壮观,教育意义深;缺点:位置较远,需配合讲解,旺季人多', 'https://www.xiaohongshu.com/explore/都江堰攻略,https://www.xiaohongshu.com/explore/都江堰水利工程', '历史古迹', 4.7, 9450, true);

-- 文殊院
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('文殊院', '中国', '四川省', '成都', '青羊区', '四川省成都市青羊区文殊院街66号', 30.678234, 104.066759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5d/Wenshu_Monastery_2019.jpg/800px-Wenshu_Monastery_2019.jpg', '长江上下游四大禅林之首,保存完整的佛教寺院', 0.00, '免费开放,香礼券8元', '优点:香火旺盛,环境清幽,素斋好吃;缺点:旺季人多,需保持安静', 'https://www.xiaohongshu.com/explore/文殊院攻略,https://www.xiaohongshu.com/explore/文殊院素斋', '宗教文化', 4.6, 7890, true);

-- 春熙路
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('春熙路', '中国', '四川省', '成都', '锦江区', '四川省成都市锦江区春熙路', 30.657234, 104.081759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Chunxi_Road_2019.jpg/800px-Chunxi_Road_2019.jpg', '成都最繁华的商业街,中国西部第一商业街', 0.00, '免费开放', '优点:购物天堂,美食众多,夜景美;缺点:人多拥挤,消费较高', 'https://www.xiaohongshu.com/explore/春熙路攻略,https://www.xiaohongshu.com/explore/春熙路美食', '文化街区', 4.4, 10560, true);

-- 太古里
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('太古里', '中国', '四川省', '成都', '锦江区', '四川省成都市锦江区纱帽街8号', 30.653234, 104.083759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Taikoo_Li_Chengdu_2019.jpg/800px-Taikoo_Li_Chengdu_2019.jpg', '开放式、低密度的街区形态购物中心,融合历史建筑与现代时尚', 0.00, '免费开放', '优点:建筑独特,品牌齐全,拍照出片;缺点:消费较高,节假日人多', 'https://www.xiaohongshu.com/explore/太古里攻略,https://www.xiaohongshu.com/explore/太古里拍照', '文化街区', 4.5, 9870, true);

-- 成都欢乐谷
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('成都欢乐谷', '中国', '四川省', '成都', '金牛区', '四川省成都市金牛区西华大道16号', 30.715234, 104.002759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5d/Happy_Valley_Chengdu_overview_1.jpg/800px-Happy_Valley_Chengdu_overview_1.jpg', '西南地区规模最大的主题乐园,拥有众多刺激的游乐设施', 200.00, '全天票200元/夜场票80元', '优点:项目丰富,适合亲子和年轻人,夜场好玩;缺点:门票贵,排队时间长,节假日人多', 'https://www.xiaohongshu.com/explore/欢乐谷攻略,https://www.xiaohongshu.com/explore/欢乐谷项目', '主题乐园', 4.5, 8230, true);

-- 四川博物院
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('四川博物院', '中国', '四川省', '成都', '青羊区', '四川省成都市青羊区浣花南路251号', 30.653234, 104.035759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/fc/Pushou_on_tomb_door%2C_1_of_2%2C_China%2C_Eastern_Han_dynasty%2C_25-220_AD%2C_stone_-_Sichuan_Provincial_Museum_-_Chengdu%2C_China_-_DSC04738.jpg/800px-Pushou_on_tomb_door%2C_1_of_2%2C_China%2C_Eastern_Han_dynasty%2C_25-220_AD%2C_stone_-_Sichuan_Provincial_Museum_-_Chengdu%2C_China_-_DSC04738.jpg', '西南地区最大的综合性博物馆,收藏大量巴蜀文物', 0.00, '免费,需预约', '优点:馆藏丰富,免费参观,展览质量高;缺点:需提前预约,周一闭馆', 'https://www.xiaohongshu.com/explore/川博攻略,https://www.xiaohongshu.com/explore/川博展览', '博物馆', 4.7, 6780, true);

-- 金沙遗址博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('金沙遗址博物馆', '中国', '四川省', '成都', '青羊区', '四川省成都市青羊区金沙遗址路2号', 30.683234, 104.015759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/2014_Jinsha_Site_Museum.jpg/800px-2014_Jinsha_Site_Museum.jpg', '商周时期古蜀国都邑遗址,太阳神鸟金箔出土地', 70.00, '统一70元/人', '优点:历史价值高,太阳神鸟必看,展览精美;缺点:需配合讲解,旺季人多', 'https://www.xiaohongshu.com/explore/金沙攻略,https://www.xiaohongshu.com/explore/金沙太阳神鸟', '博物馆', 4.8, 7890, true);

-- 人民公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('人民公园', '中国', '四川省', '成都', '青羊区', '四川省成都市青羊区少城路12号', 30.662234, 104.055759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8a/Chengdu_People%27s_Park_Gate_2019.jpg/800px-Chengdu_People%27s_Park_Gate_2019.jpg', '成都人休闲生活的缩影,可体验掏耳朵、喝盖碗茶', 0.00, '免费开放', '优点:体验老成都生活,茶馆氛围好,免费;缺点:节假日人多,部分区域嘈杂', 'https://www.xiaohongshu.com/explore/人民公园攻略,https://www.xiaohongshu.com/explore/人民公园茶馆', '文化街区', 4.5, 8760, true);

-- 九眼桥
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('九眼桥', '中国', '四川省', '成都', '武侯区', '四川省成都市武侯区九眼桥', 30.638234, 104.087759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3d/Jiuyan_Bridge%2C_Chenyang_River%2C_Chenyang.jpg/800px-Jiuyan_Bridge%2C_Chenyang_River%2C_Chenyang.jpg', '成都夜生活的代表,酒吧街聚集地', 0.00, '免费开放', '优点:夜景美,酒吧氛围好,适合年轻人;缺点:夜间较吵,部分酒吧消费高', 'https://www.xiaohongshu.com/explore/九眼桥攻略,https://www.xiaohongshu.com/explore/九眼桥夜景', '文化街区', 4.3, 7230, true);

-- 东郊记忆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('东郊记忆', '中国', '四川省', '成都', '成华区', '四川省成都市成华区建设南支路1号', 30.658234, 104.105759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c0/Hall_of_Dongjiao_Memory_Station%2C_Chengdu_Metro_Line_8.jpg/800px-Hall_of_Dongjiao_Memory_Station%2C_Chengdu_Metro_Line_8.jpg', '原成都红光电子管厂旧址改造的文创产业园', 0.00, '免费开放,部分展览收费', '优点:工业风拍照出片,展览丰富,文艺气息浓;缺点:部分展览需付费,位置较偏', 'https://www.xiaohongshu.com/explore/东郊记忆攻略,https://www.xiaohongshu.com/explore/东郊记忆拍照', '文化艺术', 4.4, 6540, true);

-- 黄龙溪古镇
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('黄龙溪古镇', '中国', '四川省', '成都', '双流区', '四川省成都市双流区黄龙溪镇', 30.315234, 103.972759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Street%2C_Huanglongxi_Ancient_Town%2C_Tianfu_District_of_Chengdu%2C_Sichuan%2C_China3.jpg/800px-Street%2C_Huanglongxi_Ancient_Town%2C_Tianfu_District_of_Chengdu%2C_Sichuan%2C_China3.jpg', '中国十大水乡古镇之一,保存完好的清代街道', 0.00, '免费开放', '优点:水乡风情,古街保存好,夏季可玩水;缺点:位置较远,节假日人多,商业化', 'https://www.xiaohongshu.com/explore/黄龙溪攻略,https://www.xiaohongshu.com/explore/黄龙溪玩水', '文化街区', 4.5, 7890, true);

-- 西岭雪山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('西岭雪山', '中国', '四川省', '成都', '大邑县', '四川省成都市大邑县西岭镇', 30.853234, 103.185759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/Xiling_Snow_Mountain_from_Chengdu.jpg/800px-Xiling_Snow_Mountain_from_Chengdu.jpg', '成都第一峰,冬季滑雪胜地,夏季避暑胜地', 120.00, '门票120元/索道另付', '优点:景色壮观,冬季滑雪夏季避暑;缺点:位置远,需一整天,消费较高', 'https://www.xiaohongshu.com/explore/西岭雪山攻略,https://www.xiaohongshu.com/explore/西岭雪山滑雪', '自然风景', 4.6, 6230, true);
