-- 大连景点初始数据
-- 包含18个大连热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 星海广场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('星海广场', '中国', '辽宁省', '大连', '沙河口区', '辽宁省大连市沙河口区中山路', 38.865234, 121.585759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Xinghai_Square_2019.jpg/800px-Xinghai_Square_2019.jpg', '亚洲最大的城市广场，大连地标建筑', 0.00, '免费开放', '优点：广场壮观，海景优美，夜景璀璨；缺点：节假日人多，周边商业嘈杂', 'https://www.xiaohongshu.com/explore/星海广场攻略,https://www.xiaohongshu.com/explore/星海广场夜景', '现代建筑', 4.7, 14560, true);

-- 老虎滩海洋公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('老虎滩海洋公园', '中国', '辽宁省', '大连', '中山区', '辽宁省大连市中山区滨海中路', 38.885234, 121.645759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Laohutan_Ocean_Park_2019.jpg/800px-Laohutan_Ocean_Park_2019.jpg', '大型海洋主题公园，有极地馆、珊瑚馆等', 220.00, '成人票220元，儿童票150元', '优点：海洋动物丰富，表演精彩，适合亲子；缺点：门票较贵，节假日人多，部分场馆需排队', 'https://www.xiaohongshu.com/explore/老虎滩攻略,https://www.xiaohongshu.com/explore/老虎滩表演', '主题乐园', 4.6, 12340, true);

-- 金石滩
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('金石滩', '中国', '辽宁省', '大连', '金州区', '辽宁省大连市金州区金石滩国家旅游度假区', 39.025234, 121.885759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Jinshitan_2019.jpg/800px-Jinshitan_2019.jpg', '国家5A级景区，海滨度假胜地，地质公园', 0.00, '免费开放，部分景点收费', '优点：海景壮观，地质奇观多，沙滩质量好；缺点：位置较远，交通不便，部分景点需另购票', 'https://www.xiaohongshu.com/explore/金石滩攻略,https://www.xiaohongshu.com/explore/金石滩地质', '自然风景', 4.7, 9870, true);

-- 棒棰岛
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('棒棰岛', '中国', '辽宁省', '大连', '中山区', '辽宁省大连市中山区滨海路', 38.895234, 121.665759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6a/Bangchuidao_2019.jpg/800px-Bangchuidao_2019.jpg', '大连著名海岛，国宾馆所在地，海水清澈', 20.00, '统一20元/人', '优点：海水清澈，沙滩细腻，环境幽静；缺点：面积较小，旺季人多，交通不便', 'https://www.xiaohongshu.com/explore/棒棰岛攻略,https://www.xiaohongshu.com/explore/棒棰岛沙滩', '自然风景', 4.6, 7650, true);

-- 森林动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('森林动物园', '中国', '辽宁省', '大连', '西岗区', '辽宁省大连市西岗区滨海西路', 38.855234, 121.615759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Dalian_Forest_Zoo_2019.jpg/800px-Dalian_Forest_Zoo_2019.jpg', '大型森林动物园，可近距离接触动物', 120.00, '成人票120元，儿童票60元', '优点：动物种类多，散养区有趣，适合亲子；缺点：门票较贵，园区大需步行，部分场馆需排队', 'https://www.xiaohongshu.com/explore/森林动物园攻略,https://www.xiaohongshu.com/explore/森林动物园亲子', '亲子游乐', 4.5, 8920, true);

-- 大连圣亚海洋世界
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大连圣亚海洋世界', '中国', '辽宁省', '大连', '沙河口区', '辽宁省大连市沙河口区中山路', 38.862234, 121.575759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Shengya_Ocean_World_2019.jpg/800px-Shengya_Ocean_World_2019.jpg', '大型海洋主题公园，有海底隧道和表演', 200.00, '成人票200元，儿童票130元', '优点：海底隧道长，表演精彩，适合亲子；缺点：门票较贵，节假日人多，部分区域较小', 'https://www.xiaohongshu.com/explore/圣亚海洋世界攻略,https://www.xiaohongshu.com/explore/圣亚表演', '主题乐园', 4.4, 7230, true);

-- 发现王国主题公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('发现王国主题公园', '中国', '辽宁省', '大连', '金州区', '辽宁省大连市金州区金石滩国家旅游度假区', 39.022234, 121.875759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Discovery_Kingdom_2019.jpg/800px-Discovery_Kingdom_2019.jpg', '大型主题乐园，有过山车等刺激项目', 230.00, '成人票230元，儿童票150元', '优点：项目刺激，适合年轻人，夜景美；缺点：节假日排队时间长，部分项目身高限制', 'https://www.xiaohongshu.com/explore/发现王国攻略,https://www.xiaohongshu.com/explore/发现王国过山车', '主题乐园', 4.5, 6540, true);

-- 俄罗斯风情街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('俄罗斯风情街', '中国', '辽宁省', '大连', '西岗区', '辽宁省大连市西岗区团结街', 38.915234, 121.625759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6a/Russian_Street_2019.jpg/800px-Russian_Street_2019.jpg', '俄罗斯风格建筑群，异国风情街区', 0.00, '免费开放', '优点：建筑精美，拍照出片，异国风情；缺点：商业化严重，部分店铺价格高', 'https://www.xiaohongshu.com/explore/俄罗斯风情街攻略,https://www.xiaohongshu.com/explore/俄罗斯风情街拍照', '文化街区', 4.3, 5890, true);

-- 中山广场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('中山广场', '中国', '辽宁省', '大连', '中山区', '辽宁省大连市中山区中山广场', 38.912234, 121.635759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Zhongshan_Square_2019.jpg/800px-Zhongshan_Square_2019.jpg', '大连地标广场，周围环绕欧式建筑', 0.00, '免费开放', '优点：建筑精美，夜景美，位置便利；缺点：面积较小，周边商业嘈杂', 'https://www.xiaohongshu.com/explore/中山广场攻略,https://www.xiaohongshu.com/explore/中山广场夜景', '现代建筑', 4.4, 6780, true);

-- 滨海路
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('滨海路', '中国', '辽宁省', '大连', '西岗区', '辽宁省大连市西岗区滨海路', 38.875234, 121.625759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Binhai_Road_2019.jpg/800px-Binhai_Road_2019.jpg', '大连最美海滨公路，沿途风景秀丽', 0.00, '免费开放', '优点：海景优美，适合骑行散步，空气好；缺点：部分路段较陡，旺季人多', 'https://www.xiaohongshu.com/explore/滨海路攻略,https://www.xiaohongshu.com/explore/滨海路骑行', '自然风景', 4.7, 8230, true);

-- 旅顺口
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('旅顺口', '中国', '辽宁省', '大连', '旅顺口区', '辽宁省大连市旅顺口区', 38.815234, 121.265759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Lvshunkou_2019.jpg/800px-Lvshunkou_2019.jpg', '甲午战争遗址，历史名城，军港闻名', 0.00, '免费开放，部分景点收费', '优点：历史底蕴深厚，军港壮观，教育意义；缺点：位置较远，部分景点需另购票', 'https://www.xiaohongshu.com/explore/旅顺口攻略,https://www.xiaohongshu.com/explore/旅顺口军港', '历史古迹', 4.5, 5670, true);

-- 冰峪沟
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('冰峪沟', '中国', '辽宁省', '大连', '庄河市', '辽宁省大连庄河市仙人洞镇', 39.225234, 122.585759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6a/Bingyugou_2019.jpg/800px-Bingyugou_2019.jpg', '北方小桂林，山水风光秀丽', 100.00, '统一100元/人', '优点：山水优美，空气清新，适合避暑；缺点：位置较远，交通不便，设施一般', 'https://www.xiaohongshu.com/explore/冰峪沟攻略,https://www.xiaohongshu.com/explore/冰峪沟山水', '自然风景', 4.4, 3450, true);

-- 大连自然博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大连自然博物馆', '中国', '辽宁省', '大连', '沙河口区', '辽宁省大连市沙河口区黑石礁', 38.855234, 121.545759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Dalian_Natural_History_Museum_2019.jpg/800px-Dalian_Natural_History_Museum_2019.jpg', '综合性自然博物馆，馆藏丰富', 0.00, '免费，需预约', '优点：馆藏丰富，免费参观，适合亲子；缺点：周一闭馆，部分展览需排队', 'https://www.xiaohongshu.com/explore/大连自然博物馆攻略,https://www.xiaohongshu.com/explore/自然博物馆展览', '博物馆', 4.5, 4560, true);

-- 大连博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大连博物馆', '中国', '辽宁省', '大连', '西岗区', '辽宁省大连市西岗区人民广场', 38.912234, 121.615759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Dalian_Museum_2019.jpg/800px-Dalian_Museum_2019.jpg', '综合性地方历史博物馆，展示大连历史', 0.00, '免费，需预约', '优点：馆藏丰富，免费参观，建筑现代；缺点：知名度不高，游客较少', 'https://www.xiaohongshu.com/explore/大连博物馆攻略,https://www.xiaohongshu.com/explore/大连博物馆展览', '博物馆', 4.4, 3890, true);

-- 劳动公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('劳动公园', '中国', '辽宁省', '大连', '中山区', '辽宁省大连市中山区解放路', 38.905234, 121.645759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Laodong_Park_2019.jpg/800px-Laodong_Park_2019.jpg', '大连市中心公园，地标建筑', 0.00, '免费开放', '优点：位置便利，适合休闲，花卉展览美；缺点：部分设施老旧，旺季人多', 'https://www.xiaohongshu.com/explore/劳动公园攻略,https://www.xiaohongshu.com/explore/劳动公园花卉', '自然风景', 4.3, 4230, true);

-- 星海公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('星海公园', '中国', '辽宁省', '大连', '沙河口区', '辽宁省大连市沙河口区中山路', 38.862234, 121.575759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6a/Xinghai_Park_2019.jpg/800px-Xinghai_Park_2019.jpg', '大连著名海滨公园，与星海广场相邻', 0.00, '免费开放', '优点：海景优美，位置便利，适合休闲；缺点：面积较小，旺季人多', 'https://www.xiaohongshu.com/explore/星海公园攻略,https://www.xiaohongshu.com/explore/星海公园海景', '自然风景', 4.4, 5670, true);

-- 付家庄海滩
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('付家庄海滩', '中国', '辽宁省', '大连', '西岗区', '辽宁省大连市西岗区滨海西路', 38.852234, 121.605759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Fujiazhuang_Beach_2019.jpg/800px-Fujiazhuang_Beach_2019.jpg', '大连著名海水浴场，沙质细腻', 0.00, '免费开放', '优点：沙质好，海水清澈，适合游泳；缺点：夏季人多，周边商业配套一般', 'https://www.xiaohongshu.com/explore/付家庄攻略,https://www.xiaohongshu.com/explore/付家庄游泳', '自然风景', 4.3, 4890, true);

-- 大黑山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大黑山', '中国', '辽宁省', '大连', '金州区', '辽宁省大连市金州区大黑山', 39.085234, 121.725759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Dahei_Shan_2019.jpg/800px-Dahei_Shan_2019.jpg', '大连名山，自然风光秀丽，登山胜地', 30.00, '统一30元/人', '优点：山势雄伟，风景秀丽，空气清新；缺点：爬山较累，位置较远，设施一般', 'https://www.xiaohongshu.com/explore/大黑山攻略,https://www.xiaohongshu.com/explore/大黑山登山', '自然风景', 4.4, 3450, true);
