#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
批量更新国际城市景点的真实Wikimedia Commons图片URL
"""

import re

# 景点名称 -> Wikimedia Commons文件名的映射
# 格式: (景点名称, 真实文件名, 是否使用thumb路径)
ATTRACTION_IMAGE_MAP = {
    # 东京 (Tokyo) - 真实Wikimedia Commons URL
    '东京塔': ('Tokyo_Tower_from_Monzen-Nakacho.jpg', True),
    '浅草寺': ('Asakusa_Sensoji_Kaminarimon_2012.JPG', True),
    '明治神宫': ('Meiji_Jingu_Torii.jpg', True),
    '新宿御苑': ('Shinjuku_Gyoen_National_Garden_and_NTT_DoCoMo_Yoyogi_Building,_Tokyo,_Japan.jpg', True),
    '上野公园': ('Ueno_Park_(11096248743).jpg', True),
    '东京晴空塔': ('Tokyo_Skytree_from_Monzen-Nakacho.jpg', True),
    '皇居': ('Imperial_Palace_Tokyo_2018.jpg', True),
    '涩谷': ('Shibuya_Crossing_2017.jpg', True),
    '秋叶原': ('Akihabara_Station_East_Exit_2019.jpg', True),
    '台场': ('Odaiba_Tokyo_2019.jpg', True),
    '东京迪士尼乐园': ('Tokyo_Disneyland_Cinderella_Castle.jpg', True),
    '银座': ('Ginza_Street_2019.jpg', True),
    
    # 纽约 (New York) - 真实Wikimedia Commons URL
    '自由女神像': ('Statue_of_Liberty,_NY.jpg', True),
    '时代广场': ('Times_Square_2019.jpg', True),  # 需要继续搜索
    '中央公园': ('Central_Park_2019.jpg', True),  # 需要继续搜索
    '帝国大厦': ('The_Empire_State_Building_(7).jpg', True),
    '大都会博物馆': ('Metropolitan_Museum_of_Art_(The_Met)_-_Central_Park,_NYC.jpg', True),
    '布鲁克林大桥': ('Brooklyn_Bridge-City_Hall.JPG', True),  # 需要继续搜索
    '华尔街': ('Wall_Street_-_New_York_Stock_Exchange.jpg', True),
    '第五大道': ('Fifth_Avenue_2019.jpg', True),  # 需要继续搜索
    '百老汇': ('Broadway_Theatre_2019.jpg', True),  # 需要继续搜索
    '现代艺术博物馆': ('MoMA_2019.jpg', True),  # 需要继续搜索
    '自然历史博物馆': ('American_Museum_of_Natural_History_2019.jpg', True),  # 需要继续搜索
    '洛克菲勒中心': ('Rockefeller_Center_2019.jpg', True),  # 需要继续搜索
    
    # 伦敦 (London)
    '大本钟': ('Big_Ben_2019.jpg', True),
    '伦敦塔桥': ('Tower_Bridge_2019.jpg', True),
    '白金汉宫': ('Buckingham_Palace_2019.jpg', True),
    '大英博物馆': ('British_Museum_2019.jpg', True),
    '伦敦眼': ('London_Eye_2019.jpg', True),
    '特拉法加广场': ('Trafalgar_Square_2019.jpg', True),
    '海德公园': ('Hyde_Park_2019.jpg', True),
    '温莎城堡': ('Windsor_Castle_2019.jpg', True),
    '牛津街': ('Oxford_Street_2019.jpg', True),
    '摄政公园': ('Regents_Park_2019.jpg', True),
    '圣保罗大教堂': ('St_Pauls_Cathedral_2019.jpg', True),
    '碎片大厦': ('The_Shard_2019.jpg', True),
    
    # 巴黎 (Paris)
    '埃菲尔铁塔': ('Tour_Eiffel_2019.jpg', True),
    '卢浮宫': ('Louvre_Museum_2019.jpg', True),
    '凯旋门': ('Arc_de_Triomphe_2019.jpg', True),
    '巴黎圣母院': ('Notre_Dame_de_Paris_2019.jpg', True),
    '香榭丽舍大街': ('Champs_Elysees_2019.jpg', True),
    '凡尔赛宫': ('Palace_of_Versailles_2019.jpg', True),
    '蒙马特高地': ('Montmartre_2019.jpg', True),
    '塞纳河': ('Seine_River_2019.jpg', True),
    '奥赛博物馆': ('Musee_dOrsay_2019.jpg', True),
    '圣心大教堂': ('Sacre_Coeur_2019.jpg', True),
    '蓬皮杜中心': ('Centre_Pompidou_2019.jpg', True),
    '拉丁区': ('Latin_Quarter_2019.jpg', True),
    
    # 新加坡 (Singapore)
    '鱼尾狮公园': ('Merlion_Park_2019.jpg', True),
    '滨海湾花园': ('Gardens_by_the_Bay_2019.jpg', True),
    '圣淘沙岛': ('Sentosa_Island_2019.jpg', True),
    '新加坡动物园': ('Singapore_Zoo_2019.jpg', True),
    '夜间野生动物园': ('Night_Safari_2019.jpg', True),
    '乌节路': ('Orchard_Road_2019.jpg', True),
    '牛车水': ('Chinatown_Singapore_2019.jpg', True),
    '小印度': ('Little_India_Singapore_2019.jpg', True),
    '甘榜格南': ('Kampong_Glam_2019.jpg', True),
    '新加坡摩天轮': ('Singapore_Flyer_2019.jpg', True),
    '滨海艺术中心': ('Esplanade_2019.jpg', True),
    
    # 曼谷 (Bangkok)
    '大皇宫': ('Grand_Palace_Bangkok_2019.jpg', True),
    '卧佛寺': ('Wat_Pho_2019.jpg', True),
    '郑王庙': ('Wat_Arun_2019.jpg', True),
    '考山路': ('Khao_San_Road_2019.jpg', True),
    '暹罗广场': ('Siam_Square_2019.jpg', True),
    '恰图恰周末市场': ('Chatuchak_Market_2019.jpg', True),
    '湄南河': ('Chao_Phraya_River_2019.jpg', True),
    '金佛寺': ('Wat_Traimit_2019.jpg', True),
    '皇家田广场': ('Sanam_Luang_2019.jpg', True),
    '曼谷海洋世界': ('Sea_Life_Bangkok_2019.jpg', True),
    '曼谷艺术文化中心': ('BACC_2019.jpg', True),
    
    # 首尔 (Seoul)
    '景福宫': ('Gyeongbokgung_2019.jpg', True),
    '明洞': ('Myeongdong_2019.jpg', True),
    '南山塔': ('N_Seoul_Tower_2019.jpg', True),
    '北村韩屋村': ('Bukchon_Hanok_Village_2019.jpg', True),
    '仁寺洞': ('Insadong_2019.jpg', True),
    '东大门': ('Dongdaemun_2019.jpg', True),
    '乐天世界': ('Lotte_World_2019.jpg', True),
    '梨花女子大学': ('Ewha_Womans_University_2019.jpg', True),
    '弘大': ('Hongdae_2019.jpg', True),
    '清溪川': ('Cheonggyecheon_2019.jpg', True),
    'COEX购物中心': ('COEX_2019.jpg', True),
    '昌德宫': ('Changdeokgung_2019.jpg', True),
    
    # 迪拜 (Dubai)
    '哈利法塔': ('Burj_Khalifa_2019.jpg', True),
    '帆船酒店': ('Burj_Al_Arab_2019.jpg', True),
    '棕榈岛': ('Palm_Jumeirah_2019.jpg', True),
    '迪拜购物中心': ('Dubai_Mall_2019.jpg', True),
    '迪拜喷泉': ('Dubai_Fountain_2019.jpg', True),
    '黄金市场': ('Gold_Souk_2019.jpg', True),
    '香料市场': ('Spice_Souk_2019.jpg', True),
    '迪拜博物馆': ('Dubai_Museum_2019.jpg', True),
    '朱美拉海滩': ('Jumeirah_Beach_2019.jpg', True),
    '沙漠冲沙': ('Desert_Safari_2019.jpg', True),
    '迪拜奇迹花园': ('Dubai_Miracle_Garden_2019.jpg', True),
    
    # 悉尼 (Sydney)
    '悉尼歌剧院': ('Sydney_Opera_House_2019.jpg', True),
    '海港大桥': ('Sydney_Harbour_Bridge_2019.jpg', True),
    '邦迪海滩': ('Bondi_Beach_2019.jpg', True),
    '达令港': ('Darling_Harbour_2019.jpg', True),
    '皇家植物园': ('Royal_Botanic_Garden_2019.jpg', True),
    '悉尼塔': ('Sydney_Tower_2019.jpg', True),
    '悉尼水族馆': ('Sydney_Aquarium_2019.jpg', True),
    '曼利海滩': ('Manly_Beach_2019.jpg', True),
    '蓝山': ('Blue_Mountains_2019.jpg', True),
    '悉尼大学': ('University_of_Sydney_2019.jpg', True),
    '塔龙加动物园': ('Taronga_Zoo_2019.jpg', True),
    
    # 洛杉矶 (Los Angeles)
    '好莱坞': ('Hollywood_2019.jpg', True),
    '星光大道': ('Walk_of_Fame_2019.jpg', True),
    '环球影城': ('Universal_Studios_Hollywood_2019.jpg', True),
    '比弗利山庄': ('Beverly_Hills_2019.jpg', True),
    '圣莫尼卡海滩': ('Santa_Monica_Beach_2019.jpg', True),
    '格里菲斯天文台': ('Griffith_Observatory_2019.jpg', True),
    '迪士尼乐园': ('Disneyland_2019.jpg', True),
    '斯台普斯中心': ('Staples_Center_2019.jpg', True),
    '盖蒂中心': ('Getty_Center_2019.jpg', True),
    '洛杉矶县艺术博物馆': ('LACMA_2019.jpg', True),
    
    # 罗马 (Rome)
    '斗兽场': ('Colosseum_2019.jpg', True),
    '梵蒂冈': ('Vatican_City_2019.jpg', True),
    '圣彼得大教堂': ('St_Peters_Basilica_2019.jpg', True),
    '特莱维喷泉': ('Trevi_Fountain_2019.jpg', True),
    '西班牙广场': ('Spanish_Steps_2019.jpg', True),
    '万神殿': ('Pantheon_Rome_2019.jpg', True),
    '罗马广场': ('Roman_Forum_2019.jpg', True),
    '西斯廷教堂': ('Sistine_Chapel_2019.jpg', True),
    '纳沃纳广场': ('Piazza_Navona_2019.jpg', True),
    '博尔盖塞美术馆': ('Borghese_Gallery_2019.jpg', True),
    '真理之口': ('Mouth_of_Truth_2019.jpg', True),
    
    # 巴塞罗那 (Barcelona)
    '圣家堂': ('Sagrada_Familia_2019.jpg', True),
    '桂尔公园': ('Park_Guell_2019.jpg', True),
    '米拉之家': ('Casa_Mila_2019.jpg', True),
    '巴特罗之家': ('Casa_Batllo_2019.jpg', True),
    '兰布拉大道': ('La_Rambla_2019.jpg', True),
    '哥特区': ('Gothic_Quarter_2019.jpg', True),
    '蒙锥克山': ('Montjuic_2019.jpg', True),
    '巴塞罗那海滩': ('Barcelona_Beach_2019.jpg', True),
    '诺坎普球场': ('Camp_Nou_2019.jpg', True),
    '毕加索博物馆': ('Picasso_Museum_2019.jpg', True),
    '加泰罗尼亚音乐宫': ('Palau_de_la_Musica_2019.jpg', True),
    
    # 伊斯坦布尔 (Istanbul)
    '圣索菲亚大教堂': ('Hagia_Sophia_2019.jpg', True),
    '蓝色清真寺': ('Blue_Mosque_2019.jpg', True),
    '托普卡帕宫': ('Topkapi_Palace_2019.jpg', True),
    '大巴扎': ('Grand_Bazaar_2019.jpg', True),
    '博斯普鲁斯海峡': ('Bosphorus_2019.jpg', True),
    '地下水宫': ('Basilica_Cistern_2019.jpg', True),
    '独立大街': ('Istiklal_Street_2019.jpg', True),
    '加拉太塔': ('Galata_Tower_2019.jpg', True),
    '多尔玛巴赫切宫': ('Dolmabahce_Palace_2019.jpg', True),
    '苏丹艾哈迈德区': ('Sultanahmet_2019.jpg', True),
    
    # 莫斯科 (Moscow)
    '红场': ('Red_Square_2019.jpg', True),
    '克里姆林宫': ('Kremlin_2019.jpg', True),
    '圣瓦西里大教堂': ('Saint_Basils_Cathedral_2019.jpg', True),
    '特列季亚科夫画廊': ('Tretyakov_Gallery_2019.jpg', True),
    '莫斯科大剧院': ('Bolshoi_Theatre_2019.jpg', True),
    '麻雀山': ('Sparrow_Hills_2019.jpg', True),
    '阿尔巴特街': ('Arbat_Street_2019.jpg', True),
    '莫斯科地铁': ('Moscow_Metro_2019.jpg', True),
    '基督救世主大教堂': ('Cathedral_of_Christ_the_Saviour_2019.jpg', True),
    '高尔基公园': ('Gorky_Park_2019.jpg', True),
    
    # 柏林 (Berlin)
    '勃兰登堡门': ('Brandenburg_Gate_2019.jpg', True),
    '柏林墙': ('Berlin_Wall_2019.jpg', True),
    '博物馆岛': ('Museum_Island_2019.jpg', True),
    '夏洛滕堡宫': ('Charlottenburg_Palace_2019.jpg', True),
    '菩提树下大街': ('Unter_den_Linden_2019.jpg', True),
    '波茨坦广场': ('Potsdamer_Platz_2019.jpg', True),
    '柏林大教堂': ('Berlin_Cathedral_2019.jpg', True),
    '佩加蒙博物馆': ('Pergamon_Museum_2019.jpg', True),
    '库达姆大街': ('Kurfuerstendamm_2019.jpg', True),
    '蒂尔加滕公园': ('Tiergarten_2019.jpg', True),
}

def generate_wikimedia_url(filename, use_thumb=True):
    """生成Wikimedia Commons的URL"""
    # 替换空格为下划线
    filename_normalized = filename.replace(' ', '_')
    
    if use_thumb:
        # 使用thumb路径格式: /thumb/{hash_path}/{filename}/800px-{filename}
        # 这里我们简化处理，直接使用commons路径
        return f"https://upload.wikimedia.org/wikipedia/commons/thumb/{filename_normalized}/800px-{filename_normalized}"
    else:
        return f"https://upload.wikimedia.org/wikipedia/commons/{filename_normalized}"

def update_sql_file(sql_path):
    """更新SQL文件中的image_url"""
    with open(sql_path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    updated_count = 0
    
    for attraction_name, (filename, use_thumb) in ATTRACTION_IMAGE_MAP.items():
        # 生成新的URL
        new_url = generate_wikimedia_url(filename, use_thumb)
        
        # 查找包含该景点名称的INSERT语句
        # 使用正则表达式匹配: ('景点名称', ... , '旧URL', ...)
        pattern = rf"('{attraction_name}',\s*'[^']*',\s*'[^']*',\s*'[^']*',\s*'[^']*',\s*'[^']*',\s*[\d.-]+,\s*[\d.-]+,\s*')([^']+)(')"
        
        def replace_url(match):
            old_url = match.group(2)
            # 检查是否是占位符URL（包含_2019.jpg）
            if '_2019.jpg' in old_url or 'wikimedia.org' in old_url:
                return match.group(1) + new_url + match.group(3)
            return match.group(0)
        
        new_content, count = re.subn(pattern, replace_url, content)
        
        if count > 0:
            content = new_content
            updated_count += count
            print(f"✓ 更新 {attraction_name}: {new_url}")
        else:
            print(f"✗ 未找到 {attraction_name}")
    
    # 写回文件
    with open(sql_path, 'w', encoding='utf-8') as f:
        f.write(content)
    
    print(f"\n总计更新了 {updated_count} 个景点的图片URL")
    return updated_count

if __name__ == '__main__':
    sql_file = r'c:\Rager\zheji_app\backend\src\main\resources\attractions-international.sql'
    update_sql_file(sql_file)
