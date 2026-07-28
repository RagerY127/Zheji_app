-- 青岛景点初始数据
-- 包含18个青岛热门景点，含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 栈桥
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('栈桥', '中国', '山东省', '青岛', '市南区', '山东省青岛市市南区太平路14号', 36.062234, 120.318759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Zhan_Qiao_2019.jpg/800px-Zhan_Qiao_2019.jpg', '青岛标志性建筑，始建于清光绪年间，回澜阁矗立桥头', 0.00, '免费开放，回澜阁另收费', '优点：青岛地标，海景优美，回澜阁值得登；缺点：节假日人多，海风大注意保暖', 'https://www.xiaohongshu.com/explore/栈桥攻略,https://www.xiaohongshu.com/explore/栈桥拍照', '历史古迹', 4.6, 13450, true);

-- 八大关
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('八大关', '中国', '山东省', '青岛', '市南区', '山东省青岛市市南区武胜关路', 36.055234, 120.352759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Badaguan_2019.jpg/800px-Badaguan_2019.jpg', '万国建筑博览会，红瓦绿树碧海蓝天，青岛最美街区', 0.00, '免费开放，花石楼另收费', '优点：建筑精美，适合拍照，秋季落叶美；缺点：部分建筑需购票进入，旺季人多', 'https://www.xiaohongshu.com/explore/八大关攻略,https://www.xiaohongshu.com/explore/八大关拍照', '文化街区', 4.8, 11230, true);

-- 崂山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('崂山', '中国', '山东省', '青岛', '崂山区', '山东省青岛市崂山区崂山景区', 36.155234, 120.625759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Lao_Shan_2019.jpg/800px-Lao_Shan_2019.jpg', '海上名山第一，道教圣地，山海相连', 90.00, '旺季90元，淡季60元，观光车另付', '优点：山海景观独特，道教文化深厚，太清宫值得看；缺点：景区大需一整天，爬山较累，交通不便', 'https://www.xiaohongshu.com/explore/崂山攻略,https://www.xiaohongshu.com/explore/崂山太清宫', '自然风景', 4.7, 9870, true);

-- 青岛海底世界
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('青岛海底世界', '中国', '山东省', '青岛', '市南区', '山东省青岛市市南区莱阳路2号', 36.058234, 120.335759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6a/Qingdao_Underwater_World_2019.jpg/800px-Qingdao_Underwater_World_2019.jpg', '大型海洋科普展馆，有海底隧道和美人鱼表演', 150.00, '成人票150元，儿童票90元', '优点：海洋生物丰富，海底隧道震撼，表演精彩；缺点：门票较贵，节假日人多，部分区域较小', 'https://www.xiaohongshu.com/explore/青岛海底世界攻略,https://www.xiaohongshu.com/explore/海底世界表演', '主题乐园', 4.4, 7650, true);

-- 金沙滩
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('金沙滩', '中国', '山东省', '青岛', '黄岛区', '山东省青岛市黄岛区金沙滩路', 35.955234, 120.185759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Jinsha_Tan_2019.jpg/800px-Jinsha_Tan_2019.jpg', '青岛最美的海滩之一，沙细如金，海水清澈', 0.00, '免费开放', '优点：沙质细腻，海水清澈，适合游泳；缺点：夏季人多，周边商业配套一般', 'https://www.xiaohongshu.com/explore/金沙滩攻略,https://www.xiaohongshu.com/explore/金沙滩游泳', '自然风景', 4.6, 8920, true);

-- 小鱼山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('小鱼山', '中国', '山东省', '青岛', '市南区', '山东省青岛市市南区福山路', 36.065234, 120.325759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Xiaoyu_Shan_2019.jpg/800px-Xiaoyu_Shan_2019.jpg', '青岛最佳观景点，可俯瞰红瓦绿树碧海蓝天', 15.00, '统一15元/人', '优点：视野开阔，红瓦绿树全景，拍照出片；缺点：山不高，面积小，旺季人多', 'https://www.xiaohongshu.com/explore/小鱼山攻略,https://www.xiaohongshu.com/explore/小鱼山全景', '自然风景', 4.7, 6540, true);

-- 信号山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('信号山', '中国', '山东省', '青岛', '市南区', '山东省青岛市市南区龙山路', 36.063234, 120.323759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Xinhao_Shan_2019.jpg/800px-Xinhao_Shan_2019.jpg', '青岛老城制高点，旋转观景楼可360度俯瞰青岛', 15.00, '统一15元/人', '优点：360度全景，旋转观景楼独特，夜景美；缺点：面积小，旺季人多', 'https://www.xiaohongshu.com/explore/信号山攻略,https://www.xiaohongshu.com/explore/信号山夜景', '自然风景', 4.6, 5890, true);

-- 青岛啤酒博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('青岛啤酒博物馆', '中国', '山东省', '青岛', '市北区', '山东省青岛市市北区登州路56号', 36.075234, 120.345759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6a/Qingdao_Beer_Museum_2019.jpg/800px-Qingdao_Beer_Museum_2019.jpg', '中国唯一的啤酒博物馆，可品尝原浆啤酒', 60.00, '统一60元/人，含品酒', '优点：啤酒文化浓厚，可品尝原浆，建筑有特色；缺点：面积较小，周边商业嘈杂', 'https://www.xiaohongshu.com/explore/啤酒博物馆攻略,https://www.xiaohongshu.com/explore/啤酒博物馆品酒', '博物馆', 4.5, 7230, true);

-- 天主教堂
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('天主教堂', '中国', '山东省', '青岛', '市南区', '山东省青岛市市南区浙江路15号', 36.067234, 120.318759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Qingdao_Catholic_Church_2019.jpg/800px-Qingdao_Catholic_Church_2019.jpg', '青岛著名哥特式建筑，浙江路天主教堂', 10.00, '统一10元/人', '优点：建筑精美，拍照出片，浪漫氛围；缺点：内部较小，旺季人多，周边商业嘈杂', 'https://www.xiaohongshu.com/explore/天主教堂攻略,https://www.xiaohongshu.com/explore/天主教堂拍照', '宗教文化', 4.4, 6780, true);

-- 五四广场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('五四广场', '中国', '山东省', '青岛', '市南区', '山东省青岛市市南区东海西路', 36.058234, 120.385759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/May_Fourth_Square_2019.jpg/800px-May_Fourth_Square_2019.jpg', '青岛新地标，五四运动导火索纪念地', 0.00, '免费开放', '优点：青岛地标，夜景壮观，海景优美；缺点：周边商业嘈杂，节假日人多', 'https://www.xiaohongshu.com/explore/五四广场攻略,https://www.xiaohongshu.com/explore/五四广场夜景', '现代建筑', 4.5, 9870, true);

-- 奥帆中心
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('奥帆中心', '中国', '山东省', '青岛', '市南区', '山东省青岛市市南区浮山湾', 36.055234, 120.395759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Olympic_Sailing_Center_2019.jpg/800px-Olympic_Sailing_Center_2019.jpg', '2008年奥运会帆船比赛场地，青岛新名片', 0.00, '免费开放，游船另收费', '优点：奥运遗产，海景优美，可体验帆船；缺点：周边商业配套少，游船价格高', 'https://www.xiaohongshu.com/explore/奥帆中心攻略,https://www.xiaohongshu.com/explore/奥帆中心帆船', '现代建筑', 4.4, 7650, true);

-- 石老人海水浴场
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('石老人海水浴场', '中国', '山东省', '青岛', '崂山区', '山东省青岛市崂山区石老人海水浴场', 36.075234, 120.455759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6a/Shilaoren_Bathing_Beach_2019.jpg/800px-Shilaoren_Bathing_Beach_2019.jpg', '青岛著名海水浴场，石老人礁石闻名', 0.00, '免费开放', '优点：沙质好，海水清澈，石老人日出美；缺点：夏季人多，周边商业配套一般', 'https://www.xiaohongshu.com/explore/石老人攻略,https://www.xiaohongshu.com/explore/石老人日出', '自然风景', 4.5, 6540, true);

-- 青岛极地海洋世界
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('青岛极地海洋世界', '中国', '山东省', '青岛', '崂山区', '山东省青岛市崂山区东海东路', 36.065234, 120.435759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Qingdao_Polar_Ocean_World_2019.jpg/800px-Qingdao_Polar_Ocean_World_2019.jpg', '大型极地海洋主题公园，有白鲸、海豚表演', 240.00, '成人票240元，儿童票150元', '优点：极地动物丰富，表演精彩，适合亲子；缺点：门票较贵，节假日人多，部分区域较小', 'https://www.xiaohongshu.com/explore/极地海洋世界攻略,https://www.xiaohongshu.com/explore/极地海洋世界表演', '主题乐园', 4.5, 8230, true);

-- 青岛方特梦幻王国
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('青岛方特梦幻王国', '中国', '山东省', '青岛', '城阳区', '山东省青岛市城阳区华强路', 36.225234, 120.285759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Qingdao_Fantawild_2019.jpg/800px-Qingdao_Fantawild_2019.jpg', '大型高科技主题乐园，中国神话主题', 280.00, '标准票280元，小童老人票199元', '优点：项目丰富，适合亲子，表演精彩；缺点：节假日排队时间长，部分项目身高限制', 'https://www.xiaohongshu.com/explore/青岛方特攻略,https://www.xiaohongshu.com/explore/方特梦幻王国', '主题乐园', 4.4, 6780, true);

-- 大珠山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('大珠山', '中国', '山东省', '青岛', '黄岛区', '山东省青岛市黄岛区大珠山镇', 35.785234, 120.085759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Dazhu_Shan_2019.jpg/800px-Dazhu_Shan_2019.jpg', '青岛名山，杜鹃花闻名，春季赏花胜地', 50.00, '统一50元/人', '优点：杜鹃花海美，山势雄伟，空气清新；缺点：位置较远，爬山较累，花期短', 'https://www.xiaohongshu.com/explore/大珠山攻略,https://www.xiaohongshu.com/explore/大珠山杜鹃花', '自然风景', 4.5, 4560, true);

-- 小珠山
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('小珠山', '中国', '山东省', '青岛', '黄岛区', '山东省青岛市黄岛区小珠山', 35.825234, 120.125759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6a/Xiaozhu_Shan_2019.jpg/800px-Xiaozhu_Shan_2019.jpg', '青岛西海岸名山，自然风光秀丽', 40.00, '统一40元/人', '优点：山势险峻，风景秀丽，人少景美；缺点：位置较远，交通不便，设施一般', 'https://www.xiaohongshu.com/explore/小珠山攻略,https://www.xiaohongshu.com/explore/小珠山登山', '自然风景', 4.3, 3450, true);

-- 青岛动物园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('青岛动物园', '中国', '山东省', '青岛', '市南区', '山东省青岛市市南区青岛山', 36.068234, 120.338759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Qingdao_Zoo_2019.jpg/800px-Qingdao_Zoo_2019.jpg', '青岛唯一的专业动物园，动物种类丰富', 20.00, '统一20元/人', '优点：动物种类多，适合亲子，位置便利；缺点：部分场馆老旧，面积较小', 'https://www.xiaohongshu.com/explore/青岛动物园攻略,https://www.xiaohongshu.com/explore/青岛动物园亲子', '亲子游乐', 4.2, 4230, true);

-- 青岛中山公园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('青岛中山公园', '中国', '山东省', '青岛', '市南区', '山东省青岛市市南区文登路', 36.055234, 120.348759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Qingdao_Zhongshan_Park_2019.jpg/800px-Qingdao_Zhongshan_Park_2019.jpg', '青岛最大的综合性公园，樱花闻名', 0.00, '免费开放', '优点：樱花大道美，位置便利，适合休闲；缺点：樱花季人多，部分设施老旧', 'https://www.xiaohongshu.com/explore/中山公园攻略,https://www.xiaohongshu.com/explore/中山公园樱花', '自然风景', 4.5, 5670, true);
