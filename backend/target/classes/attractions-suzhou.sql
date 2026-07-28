-- 苏州景点初始数据
-- 包含18个苏州热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 拙政园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('拙政园', '中国', '江苏省', '苏州', '姑苏区', '江苏省苏州市姑苏区东北街178号', 31.325234, 120.631759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Humble_Administrator%27s_Garden_2019.08.18_10-15-22.jpg/800px-Humble_Administrator%27s_Garden_2019.08.18_10-15-22.jpg', '中国四大名园之一，世界文化遗产，江南园林代表', 70.00, '旺季70元/淡季50元', '优点：园林艺术精湛，山水布局巧妙，历史底蕴深；缺点：旺季人多，门票较贵，需请导游讲解', 'https://www.xiaohongshu.com/explore/拙政园攻略,https://www.xiaohongshu.com/explore/拙政园拍照', '历史古迹', 4.8, 12450, true);

-- 留园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('留园', '中国', '江苏省', '苏州', '姑苏区', '江苏省苏州市姑苏区留园路338号', 31.318234, 120.598759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Lingering_Garden_2019.08.18_08-45-22.jpg/800px-Lingering_Garden_2019.08.18_08-45-22.jpg', '中国四大名园之一，世界文化遗产，以建筑艺术著称', 55.00, '旺季55元/淡季45元', '优点：建筑精美，空间处理巧妙，冠云峰著名；缺点：面积较小，旺季人多，需请导游', 'https://www.xiaohongshu.com/explore/留园攻略,https://www.xiaohongshu.com/explore/留园冠云峰', '历史古迹', 4.7, 8920, true);

-- 虎丘
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('虎丘', '中国', '江苏省', '苏州', '姑苏区', '江苏省苏州市姑苏区虎丘山门内8号', 31.335234, 120.588759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Tiger_Hill_2019.08.18_14-15-22.jpg/800px-Tiger_Hill_2019.08.18_14-15-22.jpg', '苏州标志性景点，有"吴中第一名胜"之称，云岩寺塔闻名', 60.00, '旺季60元/淡季40元', '优点：历史底蕴深，云岩寺塔壮观，剑池神秘；缺点：面积不大，门票较贵，旺季人多', 'https://www.xiaohongshu.com/explore/虎丘攻略,https://www.xiaohongshu.com/explore/虎丘云岩寺塔', '历史古迹', 4.6, 7650, true);

-- 周庄古镇
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('周庄古镇', '中国', '江苏省', '苏州', '昆山市', '江苏省苏州市昆山市周庄镇全福路43号', 31.115234, 120.845759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Zhouzhuang_2019.08.18_09-35-22.jpg/800px-Zhouzhuang_2019.08.18_09-35-22.jpg', '中国第一水乡，世界文化遗产预选名录，江南水乡古镇代表', 100.00, '全价票100元/人', '优点：水乡风貌原汁原味，双桥著名，夜景美；缺点：门票贵，商业化严重，节假日拥挤', 'https://www.xiaohongshu.com/explore/周庄攻略,https://www.xiaohongshu.com/explore/周庄双桥', '文化街区', 4.5, 9870, true);

-- 同里古镇
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('同里古镇', '中国', '江苏省', '苏州', '吴江区', '江苏省苏州市吴江区同里古镇', 31.125234, 120.735759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Tongli_2019.08.19_15-45-22.jpg/800px-Tongli_2019.08.19_15-45-22.jpg', '江南六大古镇之一，世界文化遗产，退思园所在地', 100.00, '全价票100元/人', '优点：水乡风情浓郁，退思园精美，游客相对较少；缺点：门票贵，部分区域商业化', 'https://www.xiaohongshu.com/explore/同里攻略,https://www.xiaohongshu.com/explore/同里退思园', '文化街区', 4.6, 6540, true);

-- 金鸡湖
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('金鸡湖', '中国', '江苏省', '苏州', '工业园区', '江苏省苏州市工业园区金鸡湖', 31.315234, 120.715759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/93/Jinji_Lake_2019.08.19_13-45-22.jpg/800px-Jinji_Lake_2019.08.19_13-45-22.jpg', '中国最大的城市内湖，苏州工业园区标志性景观', 0.00, '免费开放', '优点：湖光山色美，夜景漂亮，适合散步骑行；缺点：周边商业配套少', 'https://www.xiaohongshu.com/explore/金鸡湖攻略,https://www.xiaohongshu.com/explore/金鸡湖夜景', '自然风景', 4.7, 8230, true);

-- 苏州博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('苏州博物馆', '中国', '江苏省', '苏州', '姑苏区', '江苏省苏州市姑苏区东北街204号', 31.326234, 120.632759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/Suzhou_Museum_2019.08.19_14-45-22.jpg/800px-Suzhou_Museum_2019.08.19_14-45-22.jpg', '贝聿铭设计的封笔之作，建筑本身就是艺术品', 0.00, '免费，需提前预约', '优点：建筑设计精美，展览质量高，免费参观；缺点：需提前抢票，周一闭馆，旺季人多', 'https://www.xiaohongshu.com/explore/苏博攻略,https://www.xiaohongshu.com/explore/苏博建筑', '博物馆', 4.9, 10230, true);

-- 狮子林
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('狮子林', '中国', '江苏省', '苏州', '姑苏区', '江苏省苏州市姑苏区园林路23号', 31.324234, 120.633759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1a/Lion_Grove_Garden_2019.08.20_09-15-22.jpg/800px-Lion_Grove_Garden_2019.08.20_09-15-22.jpg', '以假山闻名的苏州名园，元代园林代表', 30.00, '旺季30元/淡季20元', '优点：假山迷宫有趣，历史悠久，与拙政园相邻；缺点：面积较小，旺季人多', 'https://www.xiaohongshu.com/explore/狮子林攻略,https://www.xiaohongshu.com/explore/狮子林假山', '历史古迹', 4.5, 5890, true);

-- 网师园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('网师园', '中国', '江苏省', '苏州', '姑苏区', '江苏省苏州市姑苏区带城桥路阔家头巷11号', 31.298234, 120.638759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2c/Master_of_Nets_Garden_2019.08.20_10-15-22.jpg/800px-Master_of_Nets_Garden_2019.08.20_10-15-22.jpg', '苏州园林中最小巧精致的一座，以少胜多的典范', 30.00, '旺季30元/淡季20元', '优点：园林精致，布局巧妙，游客相对较少；缺点：面积小，需请导游讲解', 'https://www.xiaohongshu.com/explore/网师园攻略,https://www.xiaohongshu.com/explore/网师园夜游', '历史古迹', 4.6, 4560, true);

-- 沧浪亭
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('沧浪亭', '中国', '江苏省', '苏州', '姑苏区', '江苏省苏州市姑苏区人民路沧浪亭街3号', 31.295234, 120.628759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3d/Surging_Wave_Pavilion_2019.08.20_11-45-22.jpg/800px-Surging_Wave_Pavilion_2019.08.20_11-45-22.jpg', '苏州最古老的园林，宋代诗人苏舜钦建，以水景见长', 20.00, '旺季20元/淡季15元', '优点：历史悠久，水景优美，游客较少；缺点：面积不大，需请导游', 'https://www.xiaohongshu.com/explore/沧浪亭攻略,https://www.xiaohongshu.com/explore/沧浪亭水景', '历史古迹', 4.4, 3890, true);

-- 耦园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('耦园', '中国', '江苏省', '苏州', '姑苏区', '江苏省苏州市姑苏区仓街小新桥巷8号', 31.318234, 120.648759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Couple_Retreat_Garden_2019.08.20_12-15-22.jpg/800px-Couple_Retreat_Garden_2019.08.20_12-15-22.jpg', '清代黄肇松建，以爱情为主题，世界文化遗产', 20.00, '旺季20元/淡季15元', '优点：爱情主题浪漫，游客较少，环境清幽；缺点：面积小，位置较偏', 'https://www.xiaohongshu.com/explore/耦园攻略,https://www.xiaohongshu.com/explore/耦园爱情', '历史古迹', 4.5, 3450, true);

-- 艺圃
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('艺圃', '中国', '江苏省', '苏州', '姑苏区', '江苏省苏州市姑苏区文衙弄5号', 31.308234, 120.618759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Garden_of_Cultivation_2019.08.21_08-45-22.jpg/800px-Garden_of_Cultivation_2019.08.21_08-45-22.jpg', '明代园林，世界文化遗产，以茶室闻名', 10.00, '统一10元/人', '优点：游客少，环境清幽，茶室有特色；缺点：面积小，位置隐蔽', 'https://www.xiaohongshu.com/explore/艺圃攻略,https://www.xiaohongshu.com/explore/艺圃茶室', '历史古迹', 4.3, 2890, true);

-- 退思园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('退思园', '中国', '江苏省', '苏州', '吴江区', '江苏省苏州市吴江区同里镇退思路', 31.126234, 120.736759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Tuisi_Garden_2019.08.21_09-15-22.jpg/800px-Tuisi_Garden_2019.08.21_09-15-22.jpg', '同里古镇内的世界文化遗产，清代园林精品', 0.00, '含在同里古镇门票内', '优点：园林精致，布局巧妙，与古镇结合；缺点：需购古镇门票，面积小', 'https://www.xiaohongshu.com/explore/退思园攻略,https://www.xiaohongshu.com/explore/退思园同里', '历史古迹', 4.6, 4230, true);

-- 木渎古镇
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('木渎古镇', '中国', '江苏省', '苏州', '吴中区', '江苏省苏州市吴中区木渎镇', 31.255234, 120.508759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Mudu_Ancient_Town_2019.08.21_10-15-22.jpg/800px-Mudu_Ancient_Town_2019.08.21_10-15-22.jpg', '乾隆六下江南之地，江南水乡古镇', 0.00, '免费开放，内部景点联票78元', '优点：古镇风貌好，严家花园等景点精美；缺点：商业化严重，部分景点需另付费', 'https://www.xiaohongshu.com/explore/木渎攻略,https://www.xiaohongshu.com/explore/木渎严家花园', '文化街区', 4.4, 5230, true);

-- 甪直古镇
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('甪直古镇', '中国', '江苏省', '苏州', '吴中区', '江苏省苏州市吴中区甪直镇', 31.265234, 120.858759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Luzhi_Ancient_Town_2019.08.21_11-45-22.jpg/800px-Luzhi_Ancient_Town_2019.08.21_11-45-22.jpg', '江南六大古镇之一，叶圣陶笔下的古镇', 78.00, '联票78元/人', '优点：水乡风情浓郁，保圣寺罗汉塑著名；缺点：门票较贵，游客较少', 'https://www.xiaohongshu.com/explore/甪直攻略,https://www.xiaohongshu.com/explore/甪直保圣寺', '文化街区', 4.3, 3890, true);

-- 寒山寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('寒山寺', '中国', '江苏省', '苏州', '姑苏区', '江苏省苏州市姑苏区寒山寺弄24号', 31.308234, 120.578759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/93/Hanshan_Temple_2019.08.21_12-15-22.jpg/800px-Hanshan_Temple_2019.08.21_12-15-22.jpg', '因张继《枫桥夜泊》闻名，佛教圣地', 20.00, '统一20元/人', '优点：历史底蕴深，"姑苏城外寒山寺"名句，香火旺；缺点：面积不大，旺季人多', 'https://www.xiaohongshu.com/explore/寒山寺攻略,https://www.xiaohongshu.com/explore/寒山寺祈福', '宗教文化', 4.7, 6780, true);

-- 枫桥景区
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('枫桥景区', '中国', '江苏省', '苏州', '姑苏区', '江苏省苏州市姑苏区枫桥路', 31.310234, 120.575759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/Fengqiao_Scenic_Area_2019.08.21_13-45-22.jpg/800px-Fengqiao_Scenic_Area_2019.08.21_13-45-22.jpg', '因《枫桥夜泊》闻名，与寒山寺相邻', 25.00, '统一25元/人', '优点：历史底蕴深，枫桥铁铃关著名；缺点：面积不大，与寒山寺需分别购票', 'https://www.xiaohongshu.com/explore/枫桥攻略,https://www.xiaohongshu.com/explore/枫桥铁铃关', '历史古迹', 4.5, 4560, true);

-- 苏州乐园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('苏州乐园', '中国', '江苏省', '苏州', '虎丘区', '江苏省苏州市虎丘区狮子山麓', 31.298234, 120.568759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1a/Suzhou_Amusement_Park_2019.08.21_14-15-22.jpg/800px-Suzhou_Amusement_Park_2019.08.21_14-15-22.jpg', '集游乐、休闲、度假于一体的大型主题公园', 130.00, '全价票130元/人', '优点：游乐项目多，适合亲子，森林世界有趣；缺点：门票较贵，节假日排队', 'https://www.xiaohongshu.com/explore/苏州乐园攻略,https://www.xiaohongshu.com/explore/苏州乐园森林世界', '主题乐园', 4.4, 5890, true);
