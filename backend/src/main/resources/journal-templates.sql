-- 游记帖子模板数据
-- 包含4篇完整的游记，每篇都有路线、景点、图片和详细描述

-- ==================== 新增路线数据 ====================
-- 北京5日经典游（路线7）
INSERT INTO travel_route (id, user_id, name, description, status, start_date, end_date, total_distance, total_duration) VALUES
(7, 1, '北京5日经典游', '故宫、长城、颐和园、天坛、圆明园', 'finished', '2026-07-01', '2026-07-05', 85000, 14400);

-- 成都美食之旅（路线8）
INSERT INTO travel_route (id, user_id, name, description, status, start_date, end_date, total_distance, total_duration) VALUES
(8, 2, '成都美食之旅', '宽窄巷子、锦里、春熙路、武侯祠、杜甫草堂', 'finished', '2026-06-15', '2026-06-18', 42000, 9000);

-- 上海都市风情（路线9）
INSERT INTO travel_route (id, user_id, name, description, status, start_date, end_date, total_distance, total_duration) VALUES
(9, 3, '上海都市风情', '外滩、东方明珠、迪士尼、南京路、田子坊', 'finished', '2026-06-20', '2026-06-23', 58000, 12000);

-- 西安历史之旅（路线10）
INSERT INTO travel_route (id, user_id, name, description, status, start_date, end_date, total_distance, total_duration) VALUES
(10, 4, '西安历史之旅', '兵马俑、华清池、大雁塔、城墙、回民街', 'finished', '2026-06-10', '2026-06-13', 48000, 10800);

-- ==================== 北京5日经典游 POI ====================
INSERT INTO poi (id, route_id, name, latitude, longitude, address, day_number, order_index, notes, description) VALUES
(13, 7, '故宫博物院', 39.9163, 116.3972, '北京市东城区景山前街4号', 1, 0, '建议游览3-4小时，提前网上购票', '世界五大宫殿之首，明清两代皇家宫殿，占地面积72万平方米，建筑面积15万平方米，有大小宫殿七十多座，房屋九千余间。'),
(14, 7, '八达岭长城', 40.3516, 116.0235, '北京市延庆区G6京藏高速58号出口', 2, 0, '建议早起出发，避开人流高峰', '万里长城最著名的关隘，素有"居庸之险不在关而在八达岭"之称，是中华民族的象征。'),
(15, 7, '颐和园', 39.9994, 116.2762, '北京市海淀区新建宫门路19号', 3, 0, '建议游览半天，昆明湖可泛舟', '中国现存规模最大、保存最完整的皇家园林，被誉为"皇家园林博物馆"。'),
(16, 7, '天坛公园', 39.8821, 116.4065, '北京市东城区天坛内东里7号', 4, 0, '建议购买联票，包含祈年殿等核心景点', '明清两代皇帝祭天祈谷的场所，世界最大的古代祭祀性建筑群。'),
(17, 7, '圆明园遗址公园', 40.0088, 116.2978, '北京市海淀区清华西路28号', 5, 0, '遗址区较小，建议先游览主园区', '清代著名皇家园林，有"万园之园"之称，后遭英法联军焚毁。');

-- ==================== 成都美食之旅 POI ====================
INSERT INTO poi (id, route_id, name, latitude, longitude, address, day_number, order_index, notes, description) VALUES
(18, 8, '宽窄巷子', 30.6699, 104.0555, '成都市青羊区宽窄巷子', 1, 0, '品尝成都小吃，感受老成都风情', '成都最具代表性的历史文化街区，由宽巷子、窄巷子、井巷子三条平行排列的城市老式街道及其之间的四合院群落组成。'),
(19, 8, '锦里', 30.6456, 104.0483, '成都市武侯区武侯祠大街231号', 2, 0, '夜景很美，适合拍照', '锦里古街充满了三国文化气息，是成都最古老的商业街之一，夜景尤其迷人。'),
(20, 8, '春熙路', 30.6571, 104.0817, '成都市锦江区春熙路', 3, 0, '购物天堂，各种美食和购物', '成都最繁华的商业街，各种美食和购物，是成都的时尚地标。'),
(21, 8, '武侯祠', 30.6456, 104.0483, '成都市武侯区武侯祠大街231号', 3, 1, '三国文化圣地，建议请导游讲解', '中国唯一的君臣合祀祠庙，纪念刘备、诸葛亮等蜀汉英雄人物。'),
(22, 8, '杜甫草堂', 30.6633, 104.0350, '成都市青羊区青华路37号', 4, 0, '文化气息浓厚，适合文艺青年', '唐代大诗人杜甫流寓成都时的故居，是中国现存规模最大、保存最完好、知名度最高的杜甫行踪遗迹馆。');

-- ==================== 上海都市风情 POI ====================
INSERT INTO poi (id, route_id, name, latitude, longitude, address, day_number, order_index, notes, description) VALUES
(23, 9, '外滩', 31.2400, 121.4900, '上海市黄浦区中山东一路', 1, 0, '夜景最佳，建议晚上前往', '上海标志性景点，位于黄浦江畔，周围有52幢风格迥异的古典建筑，被誉为"万国建筑博览群"。'),
(24, 9, '东方明珠', 31.2397, 121.4993, '上海市浦东新区世纪大道1号', 1, 1, '建议提前购票，可选择不同高度的观光层', '上海地标性建筑，高468米，集观光、餐饮、购物、娱乐、会议、展览、历史陈列等多功能于一体。'),
(25, 9, '上海迪士尼乐园', 31.1434, 121.6580, '上海市浦东新区川沙镇', 2, 0, '全天游玩，建议购买快速通行证', '中国大陆第一座迪士尼主题乐园，拥有六大主题园区和众多精彩游乐项目。'),
(26, 9, '南京路步行街', 31.2355, 121.4737, '上海市黄浦区南京东路', 3, 0, '购物天堂，老字号云集', '上海最繁华的商业街之一，百年老字号云集，是上海开埠后最早建立的一条商业街。'),
(27, 9, '田子坊', 31.2155, 121.4671, '上海市黄浦区泰康路210弄', 4, 0, '文艺小清新，适合拍照', '上海最具特色的文艺街区，由老式石库门建筑改造而成，汇聚了众多创意小店、咖啡馆和艺术工作室。');

-- ==================== 西安历史之旅 POI ====================
INSERT INTO poi (id, route_id, name, latitude, longitude, address, day_number, order_index, notes, description) VALUES
(28, 10, '兵马俑', 34.3841, 109.2785, '西安市临潼区秦陵北路', 1, 0, '世界第八大奇迹，建议请导游讲解', '秦始皇兵马俑博物馆，是中国最大的古代军事博物馆，被誉为"世界第八大奇迹"。'),
(29, 10, '华清池', 34.3667, 109.2167, '西安市临潼区华清路38号', 2, 0, '唐代皇家温泉，可观看《长恨歌》演出', '中国著名的温泉胜地，也是唐代帝王的离宫，因唐玄宗与杨贵妃的爱情故事而闻名。'),
(30, 10, '大雁塔', 34.2186, 108.9641, '西安市雁塔区慈恩路1号', 3, 0, '玄奘法师译经处，可登塔俯瞰西安', '大雁塔位于大慈恩寺内，是玄奘法师为珍藏从印度带回的佛经和佛像而建造，是西安的标志性建筑。'),
(31, 10, '西安城墙', 34.2614, 108.9431, '西安市碑林区南大街', 3, 1, '可骑行或步行，建议傍晚前往', '中国现存规模最大、保存最完整的古代城垣，是明代初年在唐长安城皇城的基础上建造起来的。'),
(32, 10, '回民街', 34.2653, 108.9431, '西安市莲湖区北院门', 4, 0, '美食聚集地，品尝西安特色小吃', '西安著名的美食文化街区，聚集了各种西安特色小吃，如肉夹馍、羊肉泡馍、凉皮等。');

-- ==================== 游记数据 ====================
-- 北京5日经典游游记
INSERT INTO travel_journal (id, route_id, user_id, title, content, is_public, tags, like_count, collect_count, status) VALUES
(5, 7, 1, '北京5日经典游 | 穿越古今，感受帝都魅力', 
'这次北京之行让我深深感受到了这座古都的魅力。从故宫的恢弘到长城的雄伟，从颐和园的精致到天坛的神圣，每一处都让人叹为观止。

Day 1 - 故宫博物院：
早上8点就到达了故宫，虽然提前网上购票，但还是排了半小时的队。进入午门后，眼前的景象让我震撼——太和殿的宏伟、乾清宫的庄严、御花园的精致，每一处都彰显着皇家气派。建议游览3-4小时，我们足足走了5小时才看完主要宫殿。午餐在故宫内的餐厅解决，价格略贵但味道还不错。

Day 2 - 八达岭长城：
为了避开人流，我们早上6点就出发了。从市区到长城大约需要1.5小时车程。到达后，眼前的长城如巨龙般蜿蜒在崇山峻岭之间，壮观无比。我们选择了北线，虽然坡度较陡，但风景更好。爬了大约3个小时，到达了好汉坡，真正体会到了"不到长城非好汉"的感觉。

Day 3 - 颐和园：
颐和园是中国现存规模最大的皇家园林，昆明湖波光粼粼，万寿山郁郁葱葱。我们租了脚踏船在湖上泛舟，从湖上欣赏长廊、佛香阁，别有一番风味。下午游览了苏州街、谐趣园，每一处都体现了皇家园林的精致。

Day 4 - 天坛公园：
天坛是明清两代皇帝祭天的场所，祈年殿的建筑工艺令人惊叹，完全用木头榫卯结构，没有用一根钉子。回音壁和三音石也很有趣，体验了古代声学的神奇。

Day 5 - 圆明园遗址公园：
圆明园虽然只剩下遗址，但依然能想象出当年"万园之园"的辉煌。西洋楼遗址的大水法残垣断壁，让人不禁感叹历史的沧桑。

这次北京之行，不仅让我领略了古都的魅力，更让我感受到了中华文明的博大精深。强烈推荐大家来北京感受一下！', 
TRUE, '北京,故宫,长城,历史文化,自由行', 156, 89, 'published');

-- 成都美食之旅游记
INSERT INTO travel_journal (id, route_id, user_id, title, content, is_public, tags, like_count, collect_count, status) VALUES
(6, 8, 2, '成都美食之旅 | 舌尖上的天府之国', 
'成都，一座来了就不想走的城市。这次成都之行，让我彻底爱上了川菜，爱上了这座悠闲的城市。

Day 1 - 宽窄巷子：
宽窄巷子是成都最具代表性的历史文化街区，由宽巷子、窄巷子、井巷子三条街组成。这里汇聚了各种成都小吃：龙抄手、赖汤圆、钟水饺、担担面...每一样都让人回味无穷。我最喜欢的是三大炮，不仅好吃，表演过程也很有趣。

Day 2 - 锦里：
锦里古街充满了三国文化气息，是成都最古老的商业街之一。夜景尤其迷人，红灯笼高挂，古色古香的建筑在灯光的映衬下更显韵味。在这里品尝了张飞牛肉、诸葛饼等特色小吃，还买了些蜀绣作为纪念。

Day 3 - 春熙路 & 武侯祠：
春熙路是成都最繁华的商业街，各种品牌云集，也是美食的天堂。在这里吃了正宗的成都火锅，麻辣鲜香，让人欲罢不能。下午游览了武侯祠，这是中国唯一的君臣合祀祠庙，纪念刘备、诸葛亮等蜀汉英雄人物。

Day 4 - 杜甫草堂：
杜甫草堂是唐代大诗人杜甫流寓成都时的故居，环境清幽，文化气息浓厚。在这里感受到了诗圣的生活轨迹，也欣赏到了许多珍贵的文物和书画。

成都的美食真的太多了，除了上述小吃，还有串串香、冒菜、兔头、甜水面...每一样都让人流连忘返。强烈推荐大家来成都，不仅要看美景，更要品美食！', 
TRUE, '成都,美食,火锅,川菜,自由行', 203, 127, 'published');

-- 上海都市风情游记
INSERT INTO travel_journal (id, route_id, user_id, title, content, is_public, tags, like_count, collect_count, status) VALUES
(7, 9, 3, '上海都市风情 | 魔都的繁华与浪漫', 
'上海，这座东方明珠，既有现代都市的繁华，又有历史文化的底蕴。这次上海之行，让我感受到了魔都的独特魅力。

Day 1 - 外滩 & 东方明珠：
外滩是上海的标志性景点，周围有52幢风格迥异的古典建筑，被誉为"万国建筑博览群"。晚上华灯初上，黄浦江两岸的灯光交相辉映，美不胜收。东方明珠是上海的地标建筑，高468米，我们选择了263米的观光层，俯瞰整个上海，视野非常震撼。

Day 2 - 上海迪士尼乐园：
迪士尼乐园是此行的重头戏，我们提前购买了快速通行证，省去了很多排队时间。六大主题园区各有特色，我最喜欢的是"创极速光轮"和"加勒比海盗"。晚上的烟花秀更是精彩绝伦，让人仿佛置身于童话世界。

Day 3 - 南京路步行街：
南京路是上海最繁华的商业街之一，百年老字号云集。在这里可以买到各种上海特产，也可以品尝到正宗的上海小吃。推荐沈大成的糕团、第一食品商店的点心。

Day 4 - 田子坊：
田子坊是上海最具特色的文艺街区，由老式石库门建筑改造而成。这里汇聚了众多创意小店、咖啡馆和艺术工作室，每一个角落都充满了文艺气息。在这里喝杯咖啡，逛逛小店，感受上海的慢生活。

上海是一座充满魅力的城市，既有现代都市的繁华，又有历史文化的底蕴。强烈推荐大家来上海感受一下！', 
TRUE, '上海,迪士尼,外滩,都市,自由行', 178, 95, 'published');

-- 西安历史之旅游记
INSERT INTO travel_journal (id, route_id, user_id, title, content, is_public, tags, like_count, collect_count, status) VALUES
(8, 10, 4, '西安历史之旅 | 穿越千年，梦回长安', 
'西安，这座十三朝古都，承载着中华文明的厚重历史。这次西安之行，让我仿佛穿越回了千年前的长安。

Day 1 - 兵马俑：
兵马俑是此行的第一站，也是最重要的一站。秦始皇兵马俑博物馆是中国最大的古代军事博物馆，被誉为"世界第八大奇迹"。三个俑坑中，一号坑规模最大，气势恢宏；二号坑兵种齐全，布局精妙；三号坑是指挥部，规模较小但地位重要。每一个兵马俑都栩栩如生，让人不禁感叹古代工匠的精湛技艺。

Day 2 - 华清池：
华清池是中国著名的温泉胜地，也是唐代帝王的离宫。这里因唐玄宗与杨贵妃的爱情故事而闻名，长恨歌的故事就发生在这里。晚上观看了大型实景演出《长恨歌》，场面宏大，非常震撼。

Day 3 - 大雁塔 & 西安城墙：
大雁塔是玄奘法师为珍藏从印度带回的佛经和佛像而建造，是西安的标志性建筑。我们登塔俯瞰了整个西安城，视野非常开阔。下午游览了西安城墙，这是中国现存规模最大、保存最完整的古代城垣。我们租了自行车在城墙上骑行，感受古城的沧桑。

Day 4 - 回民街：
回民街是西安著名的美食文化街区，聚集了各种西安特色小吃。肉夹馍、羊肉泡馍、凉皮、biangbiang面...每一样都让人回味无穷。特别是老米家的羊肉泡馍，汤浓肉烂，馍筋道，非常正宗。

西安是一座充满历史底蕴的城市，每一处古迹都诉说着千年的故事。强烈推荐大家来西安感受一下！', 
TRUE, '西安,兵马俑,历史文化,古城,自由行', 142, 78, 'published');

-- ==================== 游记图片数据 ====================
-- 北京5日经典游图片
INSERT INTO journal_image (journal_id, poi_id, image_url, description, order_index) VALUES
(5, 13, 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c0/Zijincheng_%28Forbidden_City%29%2C_Beijing_%28149182584%29.jpg/800px-Zijincheng_%28Forbidden_City%29%2C_Beijing_%28149182584%29.jpg', '故宫太和殿，宏伟壮观的皇家宫殿', 0),
(5, 13, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a4/Forbidden_City_Beijing_64.jpg/800px-Forbidden_City_Beijing_64.jpg', '故宫角楼，精美的古建筑', 1),
(5, 14, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/50/Badaling_China_Great-Wall-of-China-01.jpg/800px-Badaling_China_Great-Wall-of-China-01.jpg', '八达岭长城，如巨龙般蜿蜒在崇山峻岭之间', 2),
(5, 14, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Mutianyu_Great_Wall_2019.08.20_10-15-22.jpg/800px-Mutianyu_Great_Wall_2019.08.20_10-15-22.jpg', '长城上的烽火台，历史的见证', 3),
(5, 15, 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e7/%E9%A2%90%E5%92%8C%E5%9B%AD_Y%C3%ADh%C3%A9yu%C3%A1n%29.JPG/800px-%E9%A2%90%E5%92%8C%E5%9B%AD_Y%C3%ADh%C3%A9yu%C3%A1n%29.JPG', '颐和园昆明湖，波光粼粼', 4),
(5, 15, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/96/Summer_Palace_Kunming_Lake.jpg/800px-Summer_Palace_Kunming_Lake.jpg', '颐和园长廊，精美的彩绘', 5),
(5, 16, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/12/%E5%A4%A9%E5%9D%9B%E5%85%AC%E5%9B%AD.jpg/800px-%E5%A4%A9%E5%9D%9B%E5%85%AC%E5%9B%AD.jpg', '天坛祈年殿，精美的建筑工艺', 6),
(5, 17, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/93/Yuanmingyuan_Ruins_of_Dashuifa_2009.jpg/800px-Yuanmingyuan_Ruins_of_Dashuifa_2009.jpg', '圆明园西洋楼遗址，历史的沧桑', 7);

-- 成都美食之旅图片
INSERT INTO journal_image (journal_id, poi_id, image_url, description, order_index) VALUES
(6, 18, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9e/Kuan_Zhai_Xiang_Zi_Chengdu_2018.jpg/800px-Kuan_Zhai_Xiang_Zi_Chengdu_2018.jpg', '宽窄巷子，老成都的风情', 0),
(6, 18, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Chengdu_Kuanzhai_Alley_2018.jpg/800px-Chengdu_Kuanzhai_Alley_2018.jpg', '宽窄巷子的小吃，让人垂涎欲滴', 1),
(6, 19, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Jinli_Street_Chengdu_2018.jpg/800px-Jinli_Street_Chengdu_2018.jpg', '锦里夜景，红灯笼高挂', 2),
(6, 19, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Chengdu_Jinli_Ancient_Street_2018.jpg/800px-Chengdu_Jinli_Ancient_Street_2018.jpg', '锦里古街，三国文化气息浓厚', 3),
(6, 20, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1a/Chunxi_Road_Chengdu_2018.jpg/800px-Chunxi_Road_Chengdu_2018.jpg', '春熙路，成都的时尚地标', 4),
(6, 21, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Wuhou_Shrine_Chengdu_2018.jpg/800px-Wuhou_Shrine_Chengdu_2018.jpg', '武侯祠，三国文化圣地', 5),
(6, 22, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Du_Fu_Thatched_Cottage_Chengdu_2018.jpg/800px-Du_Fu_Thatched_Cottage_Chengdu_2018.jpg', '杜甫草堂，诗圣的故居', 6);

-- 上海都市风情图片
INSERT INTO journal_image (journal_id, poi_id, image_url, description, order_index) VALUES
(7, 23, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Shanghai_Bund_2018.jpg/800px-Shanghai_Bund_2018.jpg', '外滩夜景，万国建筑博览群', 0),
(7, 23, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Shanghai_Bund_Night_View_2018.jpg/800px-Shanghai_Bund_Night_View_2018.jpg', '外滩夜景，黄浦江畔的璀璨灯光', 1),
(7, 24, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Oriental_Pearl_Tower_Shanghai_2018.jpg/800px-Oriental_Pearl_Tower_Shanghai_2018.jpg', '东方明珠，上海的地标建筑', 2),
(7, 25, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Shanghai_Disneyland_2018.jpg/800px-Shanghai_Disneyland_2018.jpg', '上海迪士尼乐园，童话世界', 3),
(7, 25, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Shanghai_Disneyland_Castle_2018.jpg/800px-Shanghai_Disneyland_Castle_2018.jpg', '迪士尼城堡，梦幻的城堡', 4),
(7, 26, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Nanjing_Road_Shanghai_2018.jpg/800px-Nanjing_Road_Shanghai_2018.jpg', '南京路步行街，繁华的商业街', 5),
(7, 27, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Tianzifang_Shanghai_2018.jpg/800px-Tianzifang_Shanghai_2018.jpg', '田子坊，文艺小清新的街区', 6);

-- 西安历史之旅图片
INSERT INTO journal_image (journal_id, poi_id, image_url, description, order_index) VALUES
(8, 28, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Terracotta_Army_Xi%27an_2018.jpg/800px-Terracotta_Army_Xi%27an_2018.jpg', '兵马俑，世界第八大奇迹', 0),
(8, 28, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Terracotta_Warriors_Xi%27an_2018.jpg/800px-Terracotta_Warriors_Xi%27an_2018.jpg', '兵马俑坑，气势恢宏的军阵', 1),
(8, 29, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Huaqing_Palace_Xi%27an_2018.jpg/800px-Huaqing_Palace_Xi%27an_2018.jpg', '华清池，唐代皇家温泉', 2),
(8, 30, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Giant_Wild_Goose_Pagoda_Xi%27an_2018.jpg/800px-Giant_Wild_Goose_Pagoda_Xi%27an_2018.jpg', '大雁塔，西安的标志性建筑', 3),
(8, 31, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Xi%27an_City_Wall_2018.jpg/800px-Xi%27an_City_Wall_2018.jpg', '西安城墙，中国现存最完整的古代城垣', 4),
(8, 31, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Xi%27an_City_Wall_Night_View_2018.jpg/800px-Xi%27an_City_Wall_Night_View_2018.jpg', '西安城墙夜景，古城的沧桑', 5),
(8, 32, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Muslim_Quarter_Xi%27an_2018.jpg/800px-Muslim_Quarter_Xi%27an_2018.jpg', '回民街，西安的美食天堂', 6);

-- ==================== 重置自增序列 ====================
ALTER TABLE travel_route ALTER COLUMN id RESTART WITH 11;
ALTER TABLE poi ALTER COLUMN id RESTART WITH 33;
ALTER TABLE travel_journal ALTER COLUMN id RESTART WITH 9;
ALTER TABLE journal_image ALTER COLUMN id RESTART WITH 29;
