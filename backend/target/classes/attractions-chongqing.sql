-- 重庆景点初始数据
-- 包含18个重庆热门景点,含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 洪崖洞
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('洪崖洞', '中国', '重庆市', '重庆', '渝中区', '重庆市渝中区嘉陵江滨江路88号', 29.562234, 106.578759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e9/Hongyadong_at_night.jpg/800px-Hongyadong_at_night.jpg', '重庆地标性建筑,吊脚楼风貌建筑群,夜景如《千与千寻》场景', 0.00, '免费开放', '优点:夜景绝美,巴渝风情浓,拍照出片;缺点:节假日人极多,需排队,商业化严重', 'https://www.xiaohongshu.com/explore/洪崖洞攻略,https://www.xiaohongshu.com/explore/洪崖洞夜景', '文化街区', 4.6, 14230, true);

-- 解放碑
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('解放碑', '中国', '重庆市', '重庆', '渝中区', '重庆市渝中区民族路解放碑步行街', 29.558234, 106.577759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/da/Jiefangbei.jpg/800px-Jiefangbei.jpg', '重庆精神象征,中国西部最繁华的商圈之一', 0.00, '免费开放', '优点:商业中心,购物美食齐全,地标打卡;缺点:人多拥挤,节假日拥挤', 'https://www.xiaohongshu.com/explore/解放碑攻略,https://www.xiaohongshu.com/explore/解放碑美食', '文化街区', 4.4, 12890, true);

-- 磁器口古镇
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('磁器口古镇', '中国', '重庆市', '重庆', '沙坪坝区', '重庆市沙坪坝区磁器口街道', 29.582234, 106.448759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Ciqikou_Ancient_Town_2019.jpg/800px-Ciqikou_Ancient_Town_2019.jpg', '重庆主城区内保存最完好的古镇,有"小重庆"之称', 0.00, '免费开放', '优点:古镇风情,美食众多,陈麻花必买;缺点:商业化严重,节假日人极多,街道狭窄', 'https://www.xiaohongshu.com/explore/磁器口攻略,https://www.xiaohongshu.com/explore/磁器口美食', '文化街区', 4.3, 11560, true);

-- 长江索道
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('长江索道', '中国', '重庆市', '重庆', '渝中区', '重庆市渝中区新华路151号', 29.556234, 106.583759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4d/Yangtze_River_Cableway_Chongqing.jpg/800px-Yangtze_River_Cableway_Chongqing.jpg', '重庆独有的空中交通工具,被誉为"万里长江第一条空中走廊"', 20.00, '单程20元/往返30元', '优点:独特体验,俯瞰长江,重庆必打卡;缺点:排队时间长,节假日极拥挤', 'https://www.xiaohongshu.com/explore/长江索道攻略,https://www.xiaohongshu.com/explore/长江索道拍照', '现代建筑', 4.5, 10890, true);

-- 武隆天生三桥
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('武隆天生三桥', '中国', '重庆市', '重庆', '武隆区', '重庆市武隆区仙女山镇', 29.325234, 107.752759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Wulong_TianShengSanQiao_2019.jpg/800px-Wulong_TianShengSanQiao_2019.jpg', '世界自然遗产,亚洲最大的天生桥群,《变形金刚4》取景地', 95.00, '门票95元,含观光车', '优点:景色壮观,自然奇观,电影取景地;缺点:位置较远,需一整天,走路较多', 'https://www.xiaohongshu.com/explore/天生三桥攻略,https://www.xiaohongshu.com/explore/天生三桥拍照', '自然风景', 4.8, 9870, true);

-- 大足石刻
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大足石刻', '中国', '重庆市', '重庆', '大足区', '重庆市大足区宝顶镇', 29.705234, 105.708759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Dazu_Rock_Carvings_2019.jpg/800px-Dazu_Rock_Carvings_2019.jpg', '世界文化遗产,中国石窟艺术的代表,晚期石刻艺术典范', 115.00, '宝顶山115元/北山70元/联票140元', '优点:艺术价值高,石刻精美,历史底蕴深;缺点:位置较远,需配合讲解,旺季人多', 'https://www.xiaohongshu.com/explore/大足石刻攻略,https://www.xiaohongshu.com/explore/大足石刻艺术', '历史古迹', 4.7, 8760, true);

-- 重庆动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('重庆动物园', '中国', '重庆市', '重庆', '九龙坡区', '重庆市九龙坡区动物园路1号', 29.512234, 106.498759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5d/Chongqing_Zoo_2019.jpg/800px-Chongqing_Zoo_2019.jpg', '西南地区最大的动物园之一,大熊猫馆受欢迎', 25.00, '统一25元/人', '优点:动物种类多,大熊猫必看,适合亲子;缺点:旺季人多,部分场馆需另付费', 'https://www.xiaohongshu.com/explore/重庆动物园攻略,https://www.xiaohongshu.com/explore/重庆动物园熊猫', '亲子游乐', 4.4, 7890, true);

-- 南山一棵树观景台
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南山一棵树观景台', '中国', '重庆市', '重庆', '南岸区', '重庆市南岸区龙黄路南山一棵树观景台', 29.532234, 106.598759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Nanshan_One_Tree_Viewing_Platform_2019.jpg/800px-Nanshan_One_Tree_Viewing_Platform_2019.jpg', '重庆最佳观景台之一,可俯瞰渝中半岛和长江', 30.00, '统一30元/人', '优点:夜景绝美,俯瞰全城,拍照出片;缺点:位置较偏,需打车,节假日人多', 'https://www.xiaohongshu.com/explore/南山一棵树攻略,https://www.xiaohongshu.com/explore/南山一棵树夜景', '自然风景', 4.6, 8230, true);

-- 歌乐山烈士陵园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('歌乐山烈士陵园', '中国', '重庆市', '重庆', '沙坪坝区', '重庆市沙坪坝区歌乐山街道', 29.592234, 106.428759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Geleshan_Martyrs_Cemetery_2019.jpg/800px-Geleshan_Martyrs_Cemetery_2019.jpg', '纪念重庆大屠杀遇难者和革命先烈的场所,红色教育基地', 0.00, '免费开放', '优点:历史教育意义深,环境庄严,免费参观;缺点:氛围沉重,需保持安静', 'https://www.xiaohongshu.com/explore/歌乐山攻略,https://www.xiaohongshu.com/explore/歌乐山烈士', '历史古迹', 4.7, 6540, true);

-- 三峡博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('三峡博物馆', '中国', '重庆市', '重庆', '渝中区', '重庆市渝中区人民路236号', 29.562234, 106.558759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Three_Gorges_Museum_2019.jpg/800px-Three_Gorges_Museum_2019.jpg', '展示三峡文化和重庆历史的综合性博物馆,建筑宏伟', 0.00, '免费,需预约', '优点:馆藏丰富,三峡展览精彩,免费参观;缺点:需提前预约,周一闭馆', 'https://www.xiaohongshu.com/explore/三峡博物馆攻略,https://www.xiaohongshu.com/explore/三峡博物馆展览', '博物馆', 4.7, 7890, true);

-- 人民大礼堂
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('人民大礼堂', '中国', '重庆市', '重庆', '渝中区', '重庆市渝中区人民路173号', 29.563234, 106.559759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Chongqing_Great_Hall_of_the_People_2019.jpg/800px-Chongqing_Great_Hall_of_the_People_2019.jpg', '重庆标志性建筑,仿天坛造型,中西合璧的建筑典范', 10.00, '统一10元/人', '优点:建筑独特,拍照出片,地标性强;缺点:内部参观一般,周边商业少', 'https://www.xiaohongshu.com/explore/人民大礼堂攻略,https://www.xiaohongshu.com/explore/人民大礼堂拍照', '现代建筑', 4.5, 6780, true);

-- 朝天门广场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('朝天门广场', '中国', '重庆市', '重庆', '渝中区', '重庆市渝中区朝天门街道', 29.566234, 106.588759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5d/Chaotianmen_Square_2019.jpg/800px-Chaotianmen_Square_2019.jpg', '重庆水上门户,长江与嘉陵江交汇处,城市地标', 0.00, '免费开放', '优点:江景壮观,两江交汇,夜景美;缺点:节假日人多,周边嘈杂', 'https://www.xiaohongshu.com/explore/朝天门攻略,https://www.xiaohongshu.com/explore/朝天门夜景', '文化街区', 4.4, 9870, true);

-- 重庆欢乐谷
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('重庆欢乐谷', '中国', '重庆市', '重庆', '渝北区', '重庆市渝北区金渝大道29号', 29.635234, 106.638759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4d/Chongqing_Happy_Valley_2019.jpg/800px-Chongqing_Happy_Valley_2019.jpg', '西南地区规模最大的主题乐园之一,拥有众多刺激项目', 200.00, '全天票200元/夜场票80元', '优点:项目丰富,适合亲子和年轻人,夜场好玩;缺点:门票贵,排队时间长,节假日人多', 'https://www.xiaohongshu.com/explore/重庆欢乐谷攻略,https://www.xiaohongshu.com/explore/重庆欢乐谷项目', '主题乐园', 4.5, 8230, true);

-- 海昌加勒比海水世界
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('海昌加勒比海水世界', '中国', '重庆市', '重庆', '南岸区', '重庆市南岸区海棠晓月路1号', 29.538234, 106.598759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Chongqing_Caribbean_Water_World_2019.jpg/800px-Chongqing_Caribbean_Water_World_2019.jpg', '重庆大型水上主题乐园,夏季避暑胜地', 150.00, '门票150元起', '优点:水上项目多,适合夏季,亲子友好;缺点:仅夏季开放,节假日人多,消费较高', 'https://www.xiaohongshu.com/explore/加勒比海攻略,https://www.xiaohongshu.com/explore/加勒比海玩水', '主题乐园', 4.3, 6540, true);

-- 金佛山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('金佛山', '中国', '重庆市', '重庆', '南川区', '重庆市南川区金佛山景区', 29.155234, 107.098759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Jinfoshan_2019.jpg/800px-Jinfoshan_2019.jpg', '世界自然遗产,重庆第一高峰,冬季滑雪夏季避暑', 75.00, '门票75元/索道另付', '优点:景色壮观,四季皆宜,空气清新;缺点:位置较远,需一整天,消费较高', 'https://www.xiaohongshu.com/explore/金佛山攻略,https://www.xiaohongshu.com/explore/金佛山滑雪', '自然风景', 4.6, 7230, true);

-- 仙女山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('仙女山', '中国', '重庆市', '重庆', '武隆区', '重庆市武隆区仙女山镇', 29.335234, 107.768759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b8/%E4%BB%99%E5%A5%B3%E5%B1%B1%E9%95%87_-_Xiann%C3%BCshan_Town_-_2015.04_-_panoramio.jpg/960px-%E4%BB%99%E5%A5%B3%E5%B1%B1%E9%95%87_-_Xiann%C3%BCshan_Town_-_2015.04_-_panoramio.jpg', '东方瑞士之称,高山草原景区,冬季滑雪胜地', 60.00, '门票60元/小火车25元', '优点:草原风光美,空气清新,适合拍照;缺点:位置较远,需配合天生三桥游览', 'https://www.xiaohongshu.com/explore/仙女山攻略,https://www.xiaohongshu.com/explore/仙女山草原', '自然风景', 4.7, 8760, true);

-- 芙蓉洞
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('芙蓉洞', '中国', '重庆市', '重庆', '武隆区', '重庆市武隆区江口镇', 29.285234, 107.698759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e3/Furongdongfufashisun.JPG/960px-Furongdongfufashisun.JPG', '中国最美溶洞之一,世界自然遗产,地下艺术宫殿', 95.00, '门票95元', '优点:溶洞壮观,钟乳石精美,避暑胜地;缺点:位置较远,洞内湿滑,需步行较多', 'https://www.xiaohongshu.com/explore/芙蓉洞攻略,https://www.xiaohongshu.com/explore/芙蓉洞溶洞', '自然风景', 4.6, 6230, true);

-- 龚滩古镇
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('龚滩古镇', '中国', '重庆市', '重庆', '酉阳县', '重庆市酉阳县龚滩镇', 29.375234, 108.398759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/25/Gongtan_ancient_town.JPG/960px-Gongtan_ancient_town.JPG', '重庆保存最完好的吊脚楼群,有1700年历史的古镇', 0.00, '免费开放', '优点:古镇风情浓,吊脚楼独特,乌江画廊美;缺点:位置偏远,交通不便,商业化程度低', 'https://www.xiaohongshu.com/explore/龚滩古镇攻略,https://www.xiaohongshu.com/explore/龚滩古镇吊脚楼', '文化街区', 4.5, 5890, true);
