-- 北京景点初始数据
-- 包含20+北京热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 清空已有数据（开发环境）
DELETE FROM attraction;

-- 故宫博物院
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('故宫博物院', '中国', '北京市', '北京', '东城区', '北京市东城区景山前街4号', 39.916345, 116.397155, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/Forbidden_City_Beijing_2.jpg/800px-Forbidden_City_Beijing_2.jpg', '世界现存最大、最完整的木质结构古建筑群，明清两代皇家宫殿，被誉为世界五大宫之一', 60.00, '旺季60元/淡季40元，需提前7天预约', '优点：历史底蕴深厚，建筑宏伟，文物丰富，拍照出片；缺点：人多拥挤，面积大容易累，需提前抢票，周一闭馆', 'https://www.xiaohongshu.com/explore/故宫攻略,https://www.xiaohongshu.com/explore/故宫拍照', '历史古迹', 4.8, 15680, true);

-- 八达岭长城
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('八达岭长城', '中国', '北京市', '北京', '延庆区', '北京市延庆区G6京藏高速58号出口', 40.351634, 116.023559, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/50/Badaling_China_Great-Wall-of-China-01.jpg/1024px-Badaling_China_Great-Wall-of-China-01.jpg', '万里长城最著名的关隘，素有"居庸之险不在关而在八达岭"之称', 40.00, '旺季40元/淡季35元，缆车另付', '优点：景色壮观，"不到长城非好汉"打卡地，交通便利；缺点：节假日人山人海，爬升较累，商业化严重', 'https://www.xiaohongshu.com/explore/八达岭攻略,https://www.xiaohongshu.com/explore/长城拍照', '历史古迹', 4.7, 12450, true);

-- 颐和园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('颐和园', '中国', '北京市', '北京', '海淀区', '北京市海淀区新建宫门路19号', 39.999432, 116.276234, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/83/Jade_belt_bridge_-_Summer_Palace%2C_Beijing.jpg/1024px-Jade_belt_bridge_-_Summer_Palace%2C_Beijing.jpg', '中国现存规模最大、保存最完整的皇家园林，被誉为"皇家园林博物馆"', 30.00, '旺季30元/淡季20元，联票60元', '优点：湖光山色优美，园林建筑精致，适合漫步拍照；缺点：面积大需体力，旺季人多，部分景点需另购票', 'https://www.xiaohongshu.com/explore/颐和园攻略,https://www.xiaohongshu.com/explore/颐和园拍照', '皇家园林', 4.8, 10230, true);

-- 天坛公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('天坛公园', '中国', '北京市', '北京', '东城区', '北京市东城区天坛内东里7号', 39.882134, 116.406532, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/97/%E5%8C%97%E4%BA%AC_%E5%A4%A9%E5%9D%9B%E5%85%AC%E5%9B%AD_-_panoramio.jpg/1024px-%E5%8C%97%E4%BA%AC_%E5%A4%A9%E5%9D%9B%E5%85%AC%E5%9B%AD_-_panoramio.jpg', '明清两代皇帝祭天祈谷的场所，世界最大的古代祭祀性建筑群', 15.00, '旺季15元/淡季10元，联票34元', '优点：建筑精美，祈年殿拍照出片，回音壁有趣，古树参天；缺点：需买联票才能进核心景点，旺季人多', 'https://www.xiaohongshu.com/explore/天坛攻略,https://www.xiaohongshu.com/explore/天坛拍照', '历史古迹', 4.7, 8920, true);

-- 圆明园遗址公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('圆明园遗址公园', '中国', '北京市', '北京', '海淀区', '北京市海淀区清华西路28号', 40.008834, 116.297759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6f/Xieqiqu_Ruins_of_Yuanmingyuan%2C_Old_Summer_Palace%2C_Peking%2C_1870%27s.jpg/1024px-Xieqiqu_Ruins_of_Yuanmingyuan%2C_Old_Summer_Palace%2C_Peking%2C_1870%27s.jpg', '清代著名皇家园林，有"万园之园"之称，后遭英法联军焚毁', 10.00, '大门票10元，通票25元', '优点：历史教育意义深刻，西洋楼遗址震撼，夏季荷花美；缺点：遗址区较小，淡季景色萧瑟，需步行较长距离', 'https://www.xiaohongshu.com/explore/圆明园攻略,https://www.xiaohongshu.com/explore/圆明园荷花', '历史古迹', 4.6, 7650, true);

-- 恭王府
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('恭王府', '中国', '北京市', '北京', '西城区', '北京市西城区前海西街17号', 39.940234, 116.383456, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/66/%E6%81%AD%E7%8E%8B%E5%BA%9C_-_panoramio_-_Tiger%40%E8%A5%BF%E5%8C%97.jpg/1024px-%E6%81%AD%E7%8E%8B%E5%BA%9C_-_panoramio_-_Tiger%40%E8%A5%BF%E5%8C%97.jpg', '清代规模最大的一座王府，曾先后作为和珅、永璘、恭亲王奕訢的宅邸', 40.00, '统一40元/人', '优点："一座恭王府半部清代史"，园林精美，福字碑必看；缺点：面积较小，旺季人多，周一闭馆', 'https://www.xiaohongshu.com/explore/恭王府攻略,https://www.xiaohongshu.com/explore/恭王府福字', '历史古迹', 4.7, 6540, true);

-- 北海公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('北海公园', '中国', '北京市', '北京', '西城区', '北京市西城区文津街1号', 39.925634, 116.389234, 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f1/%E5%8C%97%E4%BA%AC%E5%8C%97%E6%B5%B7%E5%85%AC%E5%9B%AD%E7%99%BD%E5%A1%94.jpg/1024px-%E5%8C%97%E4%BA%AC%E5%8C%97%E6%B5%B7%E5%85%AC%E5%9B%AD%E7%99%BD%E5%A1%94.jpg', '中国现存最古老、最完整的皇家园林之一，以白塔闻名', 10.00, '旺季10元/淡季5元，联票20元', '优点：白塔标志性景观，湖面开阔，适合泛舟；缺点：部分区域需另购票，旺季人多', 'https://www.xiaohongshu.com/explore/北海公园攻略,https://www.xiaohongshu.com/explore/北海白塔', '皇家园林', 4.6, 5890, true);

-- 景山公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('景山公园', '中国', '北京市', '北京', '西城区', '北京市西城区景山西街44号', 39.925234, 116.396759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3b/Jingshan_park.jpg/800px-Jingshan_park.jpg', '明清两代御苑，登顶万春亭可俯瞰故宫全景', 2.00, '统一2元/人', '优点：故宫全景最佳拍摄点，门票便宜，位置便利；缺点：山不高，面积小，旺季人多', 'https://www.xiaohongshu.com/explore/景山攻略,https://www.xiaohongshu.com/explore/景山故宫全景', '皇家园林', 4.8, 8230, true);

-- 南锣鼓巷
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南锣鼓巷', '中国', '北京市', '北京', '东城区', '北京市东城区南锣鼓巷', 39.937234, 116.403456, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5d/%E5%8D%97%E9%94%A3%E9%BC%93%E5%B7%B7.jpg/960px-%E5%8D%97%E9%94%A3%E9%BC%93%E5%B7%B7.jpg', '北京最古老的街区之一，保存完整的元代胡同院落肌理', 0.00, '免费开放', '优点：胡同文化体验，特色小店众多，美食丰富；缺点：商业化严重，节假日拥挤，部分店铺价格虚高', 'https://www.xiaohongshu.com/explore/南锣鼓巷攻略,https://www.xiaohongshu.com/explore/南锣鼓巷美食', '文化街区', 4.3, 9870, true);

-- 什刹海
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('什刹海', '中国', '北京市', '北京', '西城区', '北京市西城区什刹海街道', 39.942234, 116.385759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3e/Beijing_Houhai_lake_-_panoramio.jpg/1024px-Beijing_Houhai_lake_-_panoramio.jpg', '由前海、后海、西海组成，北京城内的一片水域，周围环绕四合院和胡同', 0.00, '免费开放', '优点：老北京风情，酒吧街氛围好，夜景美；缺点：部分区域商业化，旺季人多', 'https://www.xiaohongshu.com/explore/什刹海攻略,https://www.xiaohongshu.com/explore/什刹海夜景', '文化街区', 4.5, 7650, true);

-- 中国国家博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('中国国家博物馆', '中国', '北京市', '北京', '东城区', '北京市东城区东长安街16号天安门广场东侧', 39.905234, 116.397759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/National_Museum_of_China_%2820250504%29.jpg/1024px-National_Museum_of_China_%2820250504%29.jpg', '世界上建筑面积最大的博物馆之一，展示中国从史前到近现代的文明历程', 0.00, '免费，需提前预约', '优点：馆藏丰富，免费参观，展览质量高；缺点：需提前抢票，周一闭馆，安检严格', 'https://www.xiaohongshu.com/explore/国博攻略,https://www.xiaohongshu.com/explore/国博展览', '博物馆', 4.8, 6780, true);

-- 798艺术区
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('798艺术区', '中国', '北京市', '北京', '朝阳区', '北京市朝阳区酒仙桥路2号', 39.984234, 116.495759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/87/Space-gallery_798-art-district.jpg/1024px-Space-gallery_798-art-district.jpg', '国内名声最大最成熟的艺术区，包豪斯老厂房改造的文创园区', 0.00, '免费开放，部分展览收费', '优点：艺术氛围浓厚，拍照出片，展览丰富；缺点：部分展览需另付费，位置较偏', 'https://www.xiaohongshu.com/explore/798攻略,https://www.xiaohongshu.com/explore/798拍照', '文化艺术', 4.4, 5430, true);

-- 鸟巢(国家体育场)
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('鸟巢(国家体育场)', '中国', '北京市', '北京', '朝阳区', '北京市朝阳区国家体育场南路1号', 39.993234, 116.396234, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/81/Birds_Nest_at_Night_HDR_-_Beijing_%283559833134%29.jpg/1024px-Birds_Nest_at_Night_HDR_-_Beijing_%283559833134%29.jpg', '2008年北京奥运会主体育场，北京新地标', 50.00, '参观票50元', '优点：奥运地标，建筑独特，夜景壮观；缺点：内部参观性价比一般，周边商业配套少', 'https://www.xiaohongshu.com/explore/鸟巢攻略,https://www.xiaohongshu.com/explore/鸟巢夜景', '现代建筑', 4.3, 4560, true);

-- 水立方(国家游泳中心)
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('水立方(国家游泳中心)', '中国', '北京市', '北京', '朝阳区', '北京市朝阳区天辰东路11号', 39.993759, 116.396759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9d/Beijing_National_Aquatics_Centre_%2820250504%29.jpg/1024px-Beijing_National_Aquatics_Centre_%2820250504%29.jpg', '2008年北京奥运会游泳馆，现为水上乐园', 30.00, '参观票30元，水上乐园另付', '优点：建筑独特，水上乐园适合夏季；缺点：冬季较冷，水上乐园需另购票', 'https://www.xiaohongshu.com/explore/水立方攻略,https://www.xiaohongshu.com/explore/水立方水上乐园', '现代建筑', 4.2, 3890, true);

-- 雍和宫
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('雍和宫', '中国', '北京市', '北京', '东城区', '北京市东城区雍和宫大街12号', 39.947234, 116.417759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b9/Beijing_YONGHEGONG_Lama_Temple_-_panoramio_%285%29.jpg/1024px-Beijing_YONGHEGONG_Lama_Temple_-_panoramio_%285%29.jpg', '北京最大的藏传佛教寺院，黄瓦红墙的皇家寺院', 25.00, '统一25元/人', '优点：香火旺盛，建筑精美，可祈福；缺点：旺季人多，需排队', 'https://www.xiaohongshu.com/explore/雍和宫攻略,https://www.xiaohongshu.com/explore/雍和宫祈福', '宗教文化', 4.7, 6230, true);

-- 香山公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('香山公园', '中国', '北京市', '北京', '海淀区', '北京市海淀区香山公园买卖街40号', 39.993234, 116.188759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3d/%E5%A4%A9%E9%A3%8E%E6%B5%B7%E6%B6%9B338.jpg/1024px-%E5%A4%A9%E9%A3%8E%E6%B5%B7%E6%B6%9B338.jpg', '中国四大赏枫胜地之一，秋季红叶闻名', 10.00, '旺季10元/淡季5元', '优点：秋季红叶美，空气清新，适合登山；缺点：红叶季人极多，淡季景色一般', 'https://www.xiaohongshu.com/explore/香山攻略,https://www.xiaohongshu.com/explore/香山红叶', '自然风景', 4.5, 5670, true);

-- 北京环球度假区
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('北京环球度假区', '中国', '北京市', '北京', '通州区', '北京市通州区东六环与京哈高速公路交汇处', 39.862234, 116.682759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3d/Universal_Studios_Beijing_globe_square_%2820210907121340%29.jpg/960px-Universal_Studios_Beijing_globe_square_%2820210907121340%29.jpg', '全球第五个、亚洲第三个环球影城主题乐园', 528.00, '单日票528元起，淡季418元', '优点：哈利波特、变形金刚等主题精彩，适合亲子；缺点：门票贵，排队时间长，节假日人多', 'https://www.xiaohongshu.com/explore/环球影城攻略,https://www.xiaohongshu.com/explore/环球影城拍照', '主题乐园', 4.6, 8920, true);

-- 明十三陵
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('明十三陵', '中国', '北京市', '北京', '昌平区', '北京市昌平区十三陵特区', 40.291234, 116.223759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/Ming_tombs_beijing_spirit_way_animal_figures.jpg/1024px-Ming_tombs_beijing_spirit_way_animal_figures.jpg', '明朝13位皇帝的陵寝建筑群，世界文化遗产', 45.00, '长陵45元，定陵60元，昭陵30元', '优点：历史厚重，定陵地宫震撼，神道石像生出片；缺点：位置较远，需一整天，冬季萧瑟', 'https://www.xiaohongshu.com/explore/十三陵攻略,https://www.xiaohongshu.com/explore/十三陵定陵', '历史古迹', 4.5, 4230, true);

-- 慕田峪长城
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('慕田峪长城', '中国', '北京市', '北京', '怀柔区', '北京市怀柔区慕田峪村', 40.432234, 116.570759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e9/Great_wall_of_china-mutianyu_4.JPG/1024px-Great_wall_of_china-mutianyu_4.JPG', '长城精华段，植被覆盖率高，外国人最爱', 45.00, '统一45元/人，缆车另付', '优点：人少景美，植被茂盛，缆车滑道好玩；缺点：位置较远，交通不便', 'https://www.xiaohongshu.com/explore/慕田峪攻略,https://www.xiaohongshu.com/explore/慕田峪缆车', '历史古迹', 4.8, 5890, true);

-- 奥林匹克森林公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('奥林匹克森林公园', '中国', '北京市', '北京', '朝阳区', '北京市朝阳区科荟路33号', 40.021234, 116.385759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f3/Lake_in_the_Olympic_Forest_Park_%283706207244%29.jpg/1024px-Lake_in_the_Olympic_Forest_Park_%283706207244%29.jpg', '2008年奥运会配套公园，北京最大的城市公园', 0.00, '免费开放', '优点：面积大，适合跑步骑行，花卉展览美；缺点：位置较偏，周边商业少', 'https://www.xiaohongshu.com/explore/奥森攻略,https://www.xiaohongshu.com/explore/奥森花卉', '自然风景', 4.6, 4560, true);

-- 中国人民革命军事博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('中国人民革命军事博物馆', '中国', '北京市', '北京', '海淀区', '北京市海淀区复兴路9号', 39.908234, 116.326759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Military_Museum_of_the_Chinese_People%27s_Revolution_2019.08.18_14-15-22.jpg/800px-Military_Museum_of_the_Chinese_People%27s_Revolution_2019.08.18_14-15-22.jpg', '展示中国军事历史和国防建设的国家级博物馆', 0.00, '免费，需预约', '优点：展品丰富，军事迷天堂，免费参观；缺点：需提前预约，周一闭馆', 'https://www.xiaohongshu.com/explore/军博攻略,https://www.xiaohongshu.com/explore/军博展览', '博物馆', 4.7, 3890, true);

-- 前门大街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('前门大街', '中国', '北京市', '北京', '东城区', '北京市东城区前门大街', 39.899234, 116.397759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e6/Qianmen_Street_2019.08.18_16-30-22.jpg/800px-Qianmen_Street_2019.08.18_16-30-22.jpg', '北京著名的商业老街，老字号聚集地', 0.00, '免费开放', '优点：老字号众多，京味浓厚，夜景美；缺点：商业化严重，部分店铺价格高', 'https://www.xiaohongshu.com/explore/前门大街攻略,https://www.xiaohongshu.com/explore/前门大街美食', '文化街区', 4.3, 6780, true);

-- 北京动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('北京动物园', '中国', '北京市', '北京', '西城区', '北京市西城区西直门外大街137号', 39.941234, 116.336759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3d/Beijing_Zoo_2019.08.18_11-45-22.jpg/800px-Beijing_Zoo_2019.08.18_11-45-22.jpg', '中国最大的动物园之一，大熊猫馆闻名', 15.00, '旺季15元/淡季10元，熊猫馆另付', '优点：动物种类多，大熊猫必看，适合亲子；缺点：旺季人多，部分场馆需另付费', 'https://www.xiaohongshu.com/explore/动物园攻略,https://www.xiaohongshu.com/explore/动物园熊猫', '亲子游乐', 4.4, 5230, true);

-- 北京植物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('北京植物园', '中国', '北京市', '北京', '海淀区', '北京市海淀区香山南路', 39.993234, 116.188759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b5/Beijing_Botanical_Garden_2019.08.20_09-15-22.jpg/800px-Beijing_Botanical_Garden_2019.08.20_09-15-22.jpg', '收集植物种类最多的植物园，春季赏花胜地', 5.00, '统一5元/人', '优点：植物种类丰富，春季花海美，空气清新；缺点：位置较偏，淡季景色一般', 'https://www.xiaohongshu.com/explore/植物园攻略,https://www.xiaohongshu.com/explore/植物园赏花', '自然风景', 4.5, 3450, true);
