-- 杭州景点初始数据
-- 包含18个杭州热门景点,含国家/城市/地区、位置、图片、描述、门票、小红书总结及链接

-- 西湖
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('西湖', '中国', '浙江省', '杭州', '西湖区', '浙江省杭州市西湖区龙井路1号', 30.242234, 120.148759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1e/West_Lake_IMG_8756_hangzhou_panorama.jpg/800px-West_Lake_IMG_8756_hangzhou_panorama.jpg', '世界文化遗产,中国十大风景名胜之一,素有"人间天堂"美誉', 0.00, '免费开放,部分景点收费', '优点:湖光山色绝美,四季皆宜,免费;缺点:节假日人多,面积大需体力', 'https://www.xiaohongshu.com/explore/西湖攻略,https://www.xiaohongshu.com/explore/西湖拍照', '自然风景', 4.9, 15230, true);

-- 灵隐寺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('灵隐寺', '中国', '浙江省', '杭州', '西湖区', '浙江省杭州市西湖区法云弄1号', 30.240234, 120.100759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ab/Lingyin_Temple%2C_2020-11-29_16.jpg/800px-Lingyin_Temple%2C_2020-11-29_16.jpg', '中国佛教禅宗十大古刹之一,始建于东晋,香火旺盛', 75.00, '飞来峰45元+灵隐寺30元', '优点:历史悠久,环境清幽,香火旺;缺点:需购买两道门票,旺季人多', 'https://www.xiaohongshu.com/explore/灵隐寺攻略,https://www.xiaohongshu.com/explore/灵隐寺祈福', '宗教文化', 4.7, 12340, true);

-- 千岛湖
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('千岛湖', '中国', '浙江省', '杭州', '淳安县', '浙江省杭州市淳安县千岛湖镇', 29.592234, 118.958759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6f/Thousand_Island_Lake.JPG/800px-Thousand_Island_Lake.JPG', '天下第一秀水,1078个岛屿星罗棋布,水质极佳', 150.00, '中心湖区150元/东南湖区130元', '优点:湖景壮观,水质清澈,岛屿众多;缺点:位置较远,需一整天,消费较高', 'https://www.xiaohongshu.com/explore/千岛湖攻略,https://www.xiaohongshu.com/explore/千岛湖拍照', '自然风景', 4.8, 10890, true);

-- 西溪湿地
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('西溪湿地', '中国', '浙江省', '杭州', '西湖区', '浙江省杭州市西湖区天目山路518号', 30.268234, 120.058759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/20/Xixi_Wetland_Park%2C_Hangzhou%2C_China.jpg/800px-Xixi_Wetland_Park%2C_Hangzhou%2C_China.jpg', '中国首个国家湿地公园,城市中的天然湿地,《非诚勿扰》取景地', 60.00, '门票60元/电瓶船60元', '优点:生态环境好,摇橹船体验佳,秋季芦苇美;缺点:面积大需坐船,旺季人多', 'https://www.xiaohongshu.com/explore/西溪湿地攻略,https://www.xiaohongshu.com/explore/西溪湿地摇橹船', '自然风景', 4.6, 9870, true);

-- 宋城
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('宋城', '中国', '浙江省', '杭州', '西湖区', '浙江省杭州市西湖区之江路148号', 30.185234, 120.168759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/47/Night_in_%22SongCheng%22%2C_Hang_Zhou%2C_China.jpg/800px-Night_in_%22SongCheng%22%2C_Hang_Zhou%2C_China.jpg', '大型宋文化主题乐园,《宋城千古情》演出闻名', 290.00, '含演出票290元起', '优点:演出震撼,宋代风情浓,适合亲子;缺点:门票贵,节假日人多,演出需排队', 'https://www.xiaohongshu.com/explore/宋城攻略,https://www.xiaohongshu.com/explore/宋城千古情', '主题乐园', 4.6, 11230, true);

-- 雷峰塔
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('雷峰塔', '中国', '浙江省', '杭州', '西湖区', '浙江省杭州市西湖区南山路15号', 30.231234, 120.148759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/50/Leifeng_Pagoda_at_Dusk.jpg/800px-Leifeng_Pagoda_at_Dusk.jpg', '西湖十景之一,因白蛇传说闻名,登塔可俯瞰西湖全景', 40.00, '统一40元/人', '优点:白蛇传说,登塔观景,西湖地标;缺点:旺季人多,塔内电梯需排队', 'https://www.xiaohongshu.com/explore/雷峰塔攻略,https://www.xiaohongshu.com/explore/雷峰塔白蛇传', '历史古迹', 4.5, 10560, true);

-- 断桥残雪
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('断桥残雪', '中国', '浙江省', '杭州', '西湖区', '浙江省杭州市西湖区白堤', 30.259234, 120.153759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/99/Duanqiaocanxue_1.jpg/800px-Duanqiaocanxue_1.jpg', '西湖十景之一,白娘子与许仙相会之地,冬季雪景最美', 0.00, '免费开放', '优点:白蛇传说,冬季雪景美,免费;缺点:夏季景色一般,节假日人多', 'https://www.xiaohongshu.com/explore/断桥残雪攻略,https://www.xiaohongshu.com/explore/断桥残雪拍照', '自然风景', 4.6, 9870, true);

-- 苏堤春晓
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('苏堤春晓', '中国', '浙江省', '杭州', '西湖区', '浙江省杭州市西湖区苏堤', 30.245234, 120.138759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/fe/Su_Causeway%2C_West_Lake.jpg/800px-Su_Causeway%2C_West_Lake.jpg', '西湖十景之首,苏东坡任杭州知州时修建,春季桃柳夹岸', 0.00, '免费开放', '优点:春季最美,桃红柳绿,适合漫步;缺点:较长需体力,夏季较热', 'https://www.xiaohongshu.com/explore/苏堤春晓攻略,https://www.xiaohongshu.com/explore/苏堤春晓拍照', '自然风景', 4.7, 8760, true);

-- 花港观鱼
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('花港观鱼', '中国', '浙江省', '杭州', '西湖区', '浙江省杭州市西湖区杨公堤', 30.235234, 120.128759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/%E8%8A%B1%E6%B8%AF%E8%A7%82%E9%B1%BC.jpg/800px-%E8%8A%B1%E6%B8%AF%E8%A7%82%E9%B1%BC.jpg', '西湖十景之一,以花木繁茂和红鱼池闻名', 0.00, '免费开放', '优点:花卉美丽,红鱼池有趣,适合亲子;缺点:面积较小,旺季人多', 'https://www.xiaohongshu.com/explore/花港观鱼攻略,https://www.xiaohongshu.com/explore/花港观鱼拍照', '自然风景', 4.5, 7890, true);

-- 曲院风荷
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('曲院风荷', '中国', '浙江省', '杭州', '西湖区', '浙江省杭州市西湖区北山街84号', 30.259234, 120.138759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d0/Remote_view_of_a_bridge_crossing_the_West_Lake_near_-Lotus_in_the_Breeze-_20120529_1.jpg/800px-Remote_view_of_a_bridge_crossing_the_West_Lake_near_-Lotus_in_the_Breeze-_20120529_1.jpg', '西湖十景之一,夏季赏荷最佳去处', 0.00, '免费开放', '优点:夏季荷花美,拍照出片,免费;缺点:仅夏季最美,冬季景色萧瑟', 'https://www.xiaohongshu.com/explore/曲院风荷攻略,https://www.xiaohongshu.com/explore/曲院风荷荷花', '自然风景', 4.6, 8230, true);

-- 柳浪闻莺
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('柳浪闻莺', '中国', '浙江省', '杭州', '上城区', '浙江省杭州市上城区南山路', 30.242234, 120.163759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d8/Orioles_Singing_in_the_Willows.jpg/800px-Orioles_Singing_in_the_Willows.jpg', '西湖十景之一,柳树成荫,莺声悦耳', 0.00, '免费开放', '优点:柳树成荫,环境清幽,适合漫步;缺点:面积较小,旺季人多', 'https://www.xiaohongshu.com/explore/柳浪闻莺攻略,https://www.xiaohongshu.com/explore/柳浪闻莺拍照', '自然风景', 4.5, 7650, true);

-- 三潭印月
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('三潭印月', '中国', '浙江省', '杭州', '西湖区', '浙江省杭州市西湖区西湖中央', 30.238234, 120.143759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/21/2014.11.21.110937_Three_Pools_Mirroring_the_Moon_Xihu_Hangzhou.jpg/800px-2014.11.21.110937_Three_Pools_Mirroring_the_Moon_Xihu_Hangzhou.jpg', '西湖十景之一,西湖中最大的岛屿,需乘船前往', 55.00, '含船票55元/人', '优点:湖中岛屿,景色独特,一元纸币背面;缺点:需乘船,旺季排队时间长', 'https://www.xiaohongshu.com/explore/三潭印月攻略,https://www.xiaohongshu.com/explore/三潭印月拍照', '自然风景', 4.7, 9450, true);

-- 杭州乐园
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('杭州乐园', '中国', '浙江省', '杭州', '萧山区', '浙江省杭州市萧山区风情大道2555号', 30.175234, 120.268759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b6/20210328%E6%9D%AD%E5%B7%9E%E4%B9%90%E5%9B%AD%E9%B8%9F%E7%9E%B0.jpg/800px-20210328%E6%9D%AD%E5%B7%9E%E4%B9%90%E5%9B%AD%E9%B8%9F%E7%9E%B0.jpg', '华东地区大型主题乐园,拥有众多刺激游乐设施', 160.00, '门票160元起', '优点:项目丰富,适合亲子和年轻人;缺点:位置较偏,节假日人多,消费较高', 'https://www.xiaohongshu.com/explore/杭州乐园攻略,https://www.xiaohongshu.com/explore/杭州乐园项目', '主题乐园', 4.3, 6780, true);

-- 浙江博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('浙江博物馆', '中国', '浙江省', '杭州', '西湖区', '浙江省杭州市西湖区孤山路25号', 30.256234, 120.143759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Main_Hall_of_Zhejiang_Museum_Gushan_Branch_2012.JPG/800px-Main_Hall_of_Zhejiang_Museum_Gushan_Branch_2012.JPG', '浙江省最大的综合性博物馆,馆藏丰富,位于西湖孤山', 0.00, '免费,需预约', '优点:馆藏丰富,免费参观,位置好;缺点:需提前预约,周一闭馆', 'https://www.xiaohongshu.com/explore/浙博攻略,https://www.xiaohongshu.com/explore/浙博展览', '博物馆', 4.7, 7890, true);

-- 中国丝绸博物馆
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('中国丝绸博物馆', '中国', '浙江省', '杭州', '西湖区', '浙江省杭州市西湖区玉皇山路73-1号', 30.228234, 120.158759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7b/Lismete_by_Mascha_Mioni_at_the_China_National_SIlk_Museum%2C_Hangzhou.jpg/800px-Lismete_by_Mascha_Mioni_at_the_China_National_SIlk_Museum%2C_Hangzhou.jpg', '中国最大的丝绸专业博物馆,展示丝绸文化和工艺', 0.00, '免费开放', '优点:丝绸文化丰富,展览精美,免费;缺点:面积较小,周一闭馆', 'https://www.xiaohongshu.com/explore/丝绸博物馆攻略,https://www.xiaohongshu.com/explore/丝绸博物馆展览', '博物馆', 4.5, 5670, true);

-- 河坊街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('河坊街', '中国', '浙江省', '杭州', '上城区', '浙江省杭州市上城区河坊街', 30.247234, 120.168759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/ba/Hefang_Street_20240729.jpg/800px-Hefang_Street_20240729.jpg', '杭州最著名的历史文化街区,明清风格商业街', 0.00, '免费开放', '优点:古街风情,美食众多,手工艺品丰富;缺点:商业化严重,节假日拥挤', 'https://www.xiaohongshu.com/explore/河坊街攻略,https://www.xiaohongshu.com/explore/河坊街美食', '文化街区', 4.4, 9870, true);

-- 南宋御街
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('南宋御街', '中国', '浙江省', '杭州', '上城区', '浙江省杭州市上城区中山中路', 30.252234, 120.168759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ad/%E5%8D%97%E5%AE%8B%E5%BE%A1%E8%A1%97%EF%BC%88%E4%B8%AD%E5%B1%B1%E5%8D%97%E8%B7%AF%EF%BC%89.png/800px-%E5%8D%97%E5%AE%8B%E5%BE%A1%E8%A1%97%EF%BC%88%E4%B8%AD%E5%B1%B1%E5%8D%97%E8%B7%AF%EF%BC%89.png', '南宋皇帝走过的街道,保存完好的历史街区', 0.00, '免费开放', '优点:历史底蕴深,建筑精美,适合漫步;缺点:商业化,部分店铺价格高', 'https://www.xiaohongshu.com/explore/南宋御街攻略,https://www.xiaohongshu.com/explore/南宋御街拍照', '文化街区', 4.5, 8230, true);

-- 九溪烟树
INSERT INTO attraction (name, country, province, city, district, address, latitude, longitude, image_url, description, ticket_price, ticket_note, xiaohongshu_summary, xiaohongshu_links, category, rating, visit_count, is_popular) VALUES
('九溪烟树', '中国', '浙江省', '杭州', '西湖区', '浙江省杭州市西湖区九溪路', 30.215234, 120.118759, 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/03/Jiuxiyanshu.JPG/800px-Jiuxiyanshu.JPG', '西湖十景之一,九溪十八涧,溪流潺潺,树木葱郁', 0.00, '免费开放', '优点:溪水清澈,环境清幽,夏季避暑;缺点:路较滑,需穿防滑鞋,旺季人多', 'https://www.xiaohongshu.com/explore/九溪烟树攻略,https://www.xiaohongshu.com/explore/九溪烟树玩水', '自然风景', 4.6, 7890, true);
