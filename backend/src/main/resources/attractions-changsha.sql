-- 长沙景点初始数据
-- 包含18个长沙热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 橘子洲
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('橘子洲', '中国', '湖南省', '长沙', '岳麓区', '湖南省长沙市岳麓区橘子洲头', 28.191234, 112.944759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7b/%E5%B2%B3%E9%BA%93%E5%B1%B1%E4%BF%AF%E7%9C%8B%E9%95%BF%E6%B2%99%E5%9F%8E_-_panoramio.jpg/800px-%E5%B2%B3%E9%BA%93%E5%B1%B1%E4%BF%AF%E7%9C%8B%E9%95%BF%E6%B2%99%E5%9F%8E_-_panoramio.jpg', '湘江中的一个长岛，毛泽东青年艺术雕塑所在地，长沙标志性景点', 0.00, '免费开放，观光车另付', '优点：毛泽东雕塑震撼，湘江风光美，适合散步拍照；缺点：面积大需步行，夏季炎热，节假日人多', 'https://www.xiaohongshu.com/explore/橘子洲攻略,https://www.xiaohongshu.com/explore/橘子洲雕塑', '自然风景', 4.7, 12450, true);

-- 岳麓山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('岳麓山', '中国', '湖南省', '长沙', '岳麓区', '湖南省长沙市岳麓区登高路58号', 28.178234, 112.938759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7b/%E5%B2%B3%E9%BA%93%E5%B1%B1%E4%BF%AF%E7%9C%8B%E9%95%BF%E6%B2%99%E5%9F%8E_-_panoramio.jpg/800px-%E5%B2%B3%E9%BA%93%E5%B1%B1%E4%BF%AF%E7%9C%8B%E9%95%BF%E6%B2%99%E5%9F%8E_-_panoramio.jpg', '南岳衡山七十二峰之一，岳麓书院所在地，长沙人文地标', 0.00, '免费开放，书院另付', '优点：自然风光优美，岳麓书院文化底蕴深，秋季红叶美；缺点：爬山较累，旺季人多，部分景点需另购票', 'https://www.xiaohongshu.com/explore/岳麓山攻略,https://www.xiaohongshu.com/explore/岳麓山红叶', '自然风景', 4.8, 10230, true);

-- 湖南省博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('湖南省博物馆', '中国', '湖南省', '长沙', '开福区', '湖南省长沙市开福区东风路50号', 28.201234, 112.978759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9d/Mawangdui_silk_banner_from_tomb_no1_%28Moon_toad%29.jpg/800px-Mawangdui_silk_banner_from_tomb_no1_%28Moon_toad%29.jpg', '中国八大博物馆之一，马王堆汉墓文物收藏地，辛追夫人闻名于世', 0.00, '免费，需提前预约', '优点：马王堆文物震撼，辛追夫人必看，馆藏丰富；缺点：需提前抢票，周一闭馆，旺季人多', 'https://www.xiaohongshu.com/explore/湘博攻略,https://www.xiaohongshu.com/explore/湘博马王堆', '博物馆', 4.9, 8920, true);

-- 长沙世界之窗
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('长沙世界之窗', '中国', '湖南省', '长沙', '开福区', '湖南省长沙市开福区三一大道485号', 28.223234, 113.012759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Window_of_the_World_Changsha_2019.08.18_09-35-22.jpg/800px-Window_of_the_World_Changsha_2019.08.18_09-35-22.jpg', '集世界各国建筑奇观、自然风光、民俗风情于一体的大型主题乐园', 180.00, '全价票180元/人', '优点：世界微缩景观有趣，游乐项目多，适合亲子；缺点：门票较贵，节假日排队，部分项目需另付费', 'https://www.xiaohongshu.com/explore/世界之窗攻略,https://www.xiaohongshu.com/explore/世界之窗拍照', '主题乐园', 4.5, 6540, true);

-- 长沙海底世界
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('长沙海底世界', '中国', '湖南省', '长沙', '开福区', '湖南省长沙市开福区三一大道485号', 28.224234, 113.013759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Undersea_World_Changsha_2019.08.19_15-45-22.jpg/800px-Undersea_World_Changsha_2019.08.19_15-45-22.jpg', '中南地区最大的海洋主题公园，集观赏、科普、娱乐于一体', 150.00, '全价票150元/人', '优点：海洋动物丰富，海豚表演精彩，适合亲子；缺点：门票较贵，面积不大，旺季人多', 'https://www.xiaohongshu.com/explore/海底世界攻略,https://www.xiaohongshu.com/explore/海底世界海豚', '主题乐园', 4.4, 5890, true);

-- 太平老街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('太平老街', '中国', '湖南省', '长沙', '天心区', '湖南省长沙市天心区太平街', 28.195234, 112.973759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/93/Taiping_Street_2019.08.19_13-45-22.jpg/800px-Taiping_Street_2019.08.19_13-45-22.jpg', '长沙古城保留原有街巷格局最完整的一条街，历史文化街区', 0.00, '免费开放', '优点：古街风貌保存完好，小吃众多，文艺小店多；缺点：节假日拥挤，商业化严重，部分店铺价格高', 'https://www.xiaohongshu.com/explore/太平老街攻略,https://www.xiaohongshu.com/explore/太平老街美食', '文化街区', 4.6, 9870, true);

-- 坡子街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('坡子街', '中国', '湖南省', '长沙', '天心区', '湖南省长沙市天心区坡子街', 28.192234, 112.976759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/Pozi_Street_2019.08.19_14-45-22.jpg/800px-Pozi_Street_2019.08.19_14-45-22.jpg', '长沙著名的美食街，火宫殿所在地，湘菜文化代表', 0.00, '免费开放', '优点：美食众多，火宫殿必打卡，湘菜地道；缺点：节假日拥挤，部分店铺排队久', 'https://www.xiaohongshu.com/explore/坡子街攻略,https://www.xiaohongshu.com/explore/坡子街美食', '文化街区', 4.7, 8230, true);

-- 开福寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('开福寺', '中国', '湖南省', '长沙', '开福区', '湖南省长沙市开福区开福寺路219号', 28.215234, 112.968759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4d/Shanmen_of_Kaifu_Temple_in_Changsha%2C_picture3.jpg/800px-Shanmen_of_Kaifu_Temple_in_Changsha%2C_picture3.jpg', '中国佛教重点开放寺院之一，始建于五代，香火旺盛', 10.00, '统一10元/人', '优点：历史悠久，香火旺盛，建筑精美；缺点：面积不大，旺季人多', 'https://www.xiaohongshu.com/explore/开福寺攻略,https://www.xiaohongshu.com/explore/开福寺祈福', '宗教文化', 4.5, 4560, true);

-- 天心阁
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('天心阁', '中国', '湖南省', '长沙', '天心区', '湖南省长沙市天心区天心路17号', 28.188234, 112.982759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2c/Tianxin_Pavilion_2019.08.20_10-15-22.jpg/800px-Tianxin_Pavilion_2019.08.20_10-15-22.jpg', '长沙古城标志，始建于明代，登阁可俯瞰长沙城区', 32.00, '旺季32元/淡季28元', '优点：历史底蕴深，登阁视野好，古城墙遗址；缺点：面积小，性价比一般', 'https://www.xiaohongshu.com/explore/天心阁攻略,https://www.xiaohongshu.com/explore/天心阁古城墙', '历史古迹', 4.3, 3890, true);

-- 长沙生态动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('长沙生态动物园', '中国', '湖南省', '长沙', '天心区', '湖南省长沙市天心区暮云镇', 28.085234, 112.995759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Changsha_Ecological_Zoo_20220421.jpg/800px-Changsha_Ecological_Zoo_20220421.jpg', '集野生动物保护、科普教育、休闲娱乐于一体的现代化动物园', 120.00, '全价票120元/人', '优点：动物种类多，步行区和车行区结合，适合亲子；缺点：门票较贵，位置较偏，夏季炎热', 'https://www.xiaohongshu.com/explore/生态动物园攻略,https://www.xiaohongshu.com/explore/生态动物园亲子', '亲子游乐', 4.4, 5230, true);

-- 长沙植物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('长沙植物园', '中国', '湖南省', '长沙', '雨花区', '湖南省长沙市雨花区植物园路111号', 28.125234, 113.025759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Changsha_Botanical_Garden_2019.08.20_12-15-22.jpg/800px-Changsha_Botanical_Garden_2019.08.20_12-15-22.jpg', '湖南省最大的植物园，春季赏花胜地，植物种类丰富', 0.00, '免费开放', '优点：植物种类丰富，春季花海美，空气清新；缺点：位置较偏，淡季景色一般', 'https://www.xiaohongshu.com/explore/植物园攻略,https://www.xiaohongshu.com/explore/植物园赏花', '自然风景', 4.5, 4560, true);

-- 铜官窑古镇
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('铜官窑古镇', '中国', '湖南省', '长沙', '望城区', '湖南省长沙市望城区铜官街道铜官窑路1号', 28.385234, 112.815759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Tongguan_Kiln_Ancient_Town_2019.08.21_08-45-22.jpg/800px-Tongguan_Kiln_Ancient_Town_2019.08.21_08-45-22.jpg', '唐代长沙窑遗址，再现千年窑火传奇的文旅古镇', 100.00, '全价票100元/人', '优点：陶瓷文化体验好，古镇风貌美，夜景漂亮；缺点：位置较远，门票较贵，商业化严重', 'https://www.xiaohongshu.com/explore/铜官窑攻略,https://www.xiaohongshu.com/explore/铜官窑夜景', '文化街区', 4.6, 6780, true);

-- 靖港古镇
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('靖港古镇', '中国', '湖南省', '长沙', '望城区', '湖南省长沙市望城区靖港镇', 28.425234, 112.795759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Jinggang_Ancient_Town_2019.08.21_09-15-22.jpg/800px-Jinggang_Ancient_Town_2019.08.21_09-15-22.jpg', '湘江下游的重要码头，保存完好的晚清民居建筑群', 80.00, '全价票80元/人', '优点：古镇风貌保存完好，水乡风情，小吃地道；缺点：位置较远，门票较贵，部分区域需另付费', 'https://www.xiaohongshu.com/explore/靖港攻略,https://www.xiaohongshu.com/explore/靖港古镇', '文化街区', 4.5, 5230, true);

-- 大围山国家森林公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大围山国家森林公园', '中国', '湖南省', '长沙', '浏阳市', '湖南省长沙市浏阳市大围山镇', 28.385234, 113.895759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Dawei_Mountain_2019.08.21_10-15-22.jpg/800px-Dawei_Mountain_2019.08.21_10-15-22.jpg', '湘东第一高峰，森林覆盖率高达99%，夏季避暑胜地', 120.00, '全价票120元/人', '优点：自然风光优美，夏季凉爽，杜鹃花海壮观；缺点：位置较远，需自驾，门票较贵', 'https://www.xiaohongshu.com/explore/大围山攻略,https://www.xiaohongshu.com/explore/大围山杜鹃', '自然风景', 4.7, 4890, true);

-- 石燕湖
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('石燕湖', '中国', '湖南省', '长沙', '雨花区', '湖南省长沙市雨花区跳马镇', 28.085234, 113.125759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Shiyan_Lake_2019.08.21_11-45-22.jpg/800px-Shiyan_Lake_2019.08.21_11-45-22.jpg', '湖南省内最大的拓展训练基地，湖光山色优美', 100.00, '全价票100元/人', '优点：湖光山色美，游乐项目多，适合团建；缺点：位置较偏，门票较贵，部分项目需另付费', 'https://www.xiaohongshu.com/explore/石燕湖攻略,https://www.xiaohongshu.com/explore/石燕湖拓展', '自然风景', 4.4, 3890, true);

-- 长沙方特东方神画
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('长沙方特东方神画', '中国', '湖南省', '长沙', '岳麓区', '湖南省长沙市岳麓区云龙湖路66号', 28.125234, 112.795759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/93/Changsha_Fantawild_Oriental_Heritage_2019.08.21_12-15-22.jpg/800px-Changsha_Fantawild_Oriental_Heritage_2019.08.21_12-15-22.jpg', '以中国传统文化为主题的高科技乐园，方特系列主题公园', 280.00, '全价票280元/人', '优点：传统文化主题新颖，高科技项目精彩，适合亲子；缺点：门票贵，位置较偏，节假日排队', 'https://www.xiaohongshu.com/explore/方特攻略,https://www.xiaohongshu.com/explore/方特东方神画', '主题乐园', 4.6, 7650, true);

-- 长沙滨江文化园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('长沙滨江文化园', '中国', '湖南省', '长沙', '开福区', '湖南省长沙市开福区湘江北路三段', 28.225234, 112.955759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/Changsha_Binjiang_Cultural_Park_2019.08.21_13-45-22.jpg/800px-Changsha_Binjiang_Cultural_Park_2019.08.21_13-45-22.jpg', '集文化、休闲、娱乐于一体的滨江公园，长沙音乐厅所在地', 0.00, '免费开放', '优点：湘江风光美，文化设施齐全，适合散步；缺点：部分场馆需另付费，周边商业少', 'https://www.xiaohongshu.com/explore/滨江文化园攻略,https://www.xiaohongshu.com/explore/滨江文化园音乐厅', '文化街区', 4.5, 4230, true);

-- 长沙博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('长沙博物馆', '中国', '湖南省', '长沙', '开福区', '湖南省长沙市开福区湘江北路三段', 28.226234, 112.956759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1a/Changsha_Museum_2019.08.21_14-15-22.jpg/800px-Changsha_Museum_2019.08.21_14-15-22.jpg', '展示长沙历史文化的综合性博物馆，滨江文化园内', 0.00, '免费，需预约', '优点：馆藏丰富，展览质量高，免费参观；缺点：需提前预约，周一闭馆', 'https://www.xiaohongshu.com/explore/长沙博物馆攻略,https://www.xiaohongshu.com/explore/长沙博物馆展览', '博物馆', 4.7, 3890, true);
