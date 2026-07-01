USE cat_store;

-- 插入数据到产品表
INSERT INTO Products (id, category, name, image, description, price, originalPrice, discountTag, isFavorited)
VALUES
('P001', '猫粮零食', '天然无谷猫粮', 'styles/images/猫粮.png', '这款天然无谷猫粮采用新鲜三文鱼为主要原料，富含Omega-3脂肪酸，有助于猫咪皮肤健康和毛发亮泽。无人工添加剂，营养均衡全面。', '¥272', '¥320', '-15%', FALSE),
('P002', '猫玩具', '智能激光逗猫玩具', 'styles/images/激光玩具.jpg', '这款智能激光逗猫玩具采用安全激光设计，多种运动模式随机切换，帮助猫咪释放精力。可设置15-30分钟自动关闭，适合忙碌的猫主人。', '¥189', NULL, '新品', FALSE),
('P003', '猫爬架', '豪华多层猫爬架', 'styles/images/猫爬架.jpg', '这款猫爬架采用环保材料制成，包含多个平台、猫窝和抓柱，满足猫咪攀爬、休息和磨爪的需求。稳固结构设计，承重能力强。', '¥699', '¥850', NULL, FALSE),
('P004', '猫窝床垫', '冬季保暖猫窝', 'styles/images/冬季猫窝.jpg', '这款冬季保暖猫窝采用高密度海绵和绒毛内胆，提供温暖舒适的休息环境。防水底面设计，可拆卸清洗，适合各种体型的猫咪。', '¥224', '¥280', '-20%', FALSE);


-- 插入数据到产品细节表
INSERT INTO ProductDetails (product_id, icon, text)
VALUES
('P001', 'fas fa-weight', '5kg'),
('P001', 'fas fa-fish', '三文鱼配方'),
('P001', 'fas fa-star', '全年龄段'),
('P002', 'fas fa-battery-full', 'USB充电'),
('P002', 'fas fa-random', '随机模式'),
('P002', 'fas fa-clock', '定时关闭'),
('P003', 'fas fa-ruler-combined', '高1.8米'),
('P003', 'fas fa-couch', '含猫窝'),
('P003', 'fas fa-cat', '多猫适用'),
('P004', 'fas fa-thermometer-half', '保暖内胆'),
('P004', 'fas fa-ruler', '直径45cm'),
('P004', 'fas fa-snowflake', '可拆洗');


-- 插入猫咪数据
INSERT INTO Cats (id, breed, name, image, description, price, originalPrice, isFavorited) VALUES
('C001', '暹罗猫', '蓝眼睛王子', 'https://images.unsplash.com/photo-1592194996308-7b43878e84a6', '这只暹罗猫拥有标志性的蓝眼睛和奶油色的毛发。它们聪明活泼，喜欢与人互动，叫声独特而悦耳。非常适合喜欢与猫咪互动的家庭。', '¥6,200', '¥7,500', false),
('C002', '美国短毛猫', '虎斑小勇士', 'https://images.unsplash.com/photo-1543852786-1cf6624b9987', '这只美国短毛猫拥有独特的虎斑纹和强健的体格。性格温和而友善，好奇心强但不会过于调皮。非常适合有儿童的家庭。', '¥4,800', '¥5,500', false),
('C003', '波斯猫', '贵族公主', 'https://images.unsplash.com/photo-1543852786-1cf6624b9987', '这只纯种波斯猫有着丝滑的长毛和优雅的气质。性格温顺安静，喜欢被温柔地对待。需要定期梳理毛发，适合精致的主人。', '¥10,500', '¥12,000', false),
('C004', '苏格兰折耳猫', '折耳小天使', 'https://images.unsplash.com/photo-1543852786-1cf6624b9987', '这只苏格兰折耳猫有着可爱的折耳和圆溜溜的大眼睛。性格温和安静，喜欢蜷缩在主人的腿上。非常适合小户型公寓。', '¥7,800', '¥9,000', false);


-- 插入猫咪详情数据
INSERT INTO CatDetails (cat_id, icon, text) VALUES
('C001', 'fas fa-birthday-cake', '4个月'),
('C001', 'fas fa-venus', '公'),
('C001', 'fas fa-syringe', '已接种疫苗'),
('C002', 'fas fa-birthday-cake', '5个月'),
('C002', 'fas fa-mars', '公'),
('C002', 'fas fa-syringe', '已接种疫苗'),
('C003', 'fas fa-birthday-cake', '6个月'),
('C003', 'fas fa-mars', '母'),
('C003', 'fas fa-syringe', '已接种疫苗'),
('C003', 'fas fa-cut', '已做美容'),
('C004', 'fas fa-birthday-cake', '4个月'),
('C004', 'fas fa-mars', '公'),
('C004', 'fas fa-syringe', '已接种疫苗');