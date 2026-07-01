<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <!--标签库指令 -->
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>喵星人用品商城 - 专业猫咪用品商店</title>
     <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main2.css">
</head>
<body>
     <!-- 导航栏 -->
    <jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/>
    </jsp:include>
    <!-- 页面标题 -->
    <div class="page-header">
        <h1>为您的猫咪提供最好的用品</h1>
        <p>精选优质猫咪用品，让您的爱猫享受舒适健康的生活</p>
    </div>
    
    <!-- 分类筛选 -->
    <div class="categories">
        <div class="filter-bar">
            <button class="filter-btn active">全部商品</button>
            <button class="filter-btn">猫粮零食</button>
            <button class="filter-btn">猫爬架</button>
            <button class="filter-btn">猫玩具</button>
            <button class="filter-btn">猫窝床垫</button>
            <button class="filter-btn">特价商品</button>
        </div>
    </div>
    
    <!-- 猫咪用品展示区域 -->
    <div class="cats-container">
        <div class="section-title">
            <h2>精选猫咪用品</h2>
        </div>
        
        <div class="cats-grid">
            <!-- 猫粮卡片 -->
            <div class="horizontal1-card">
                <div class="card1-image">
                    <img src="<c:url value='/images/猫粮.png' />" alt="天然猫粮">
                    <div class="discount-tag">-15%</div>
                    <div class="favorite-icon">
                        <i class="far fa-heart"></i>
                    </div>
                </div>
                <div class="card-content">
                    <div>
                        <div class="cat-header">
                            <div class="cat-breed">猫粮零食</div>
                            <h3 class="cat-name">天然无谷猫粮</h3>
                        </div>
                        <div class="cat-details">
                            <span><i class="fas fa-weight"></i> 5kg</span>
                            <span><i class="fas fa-fish"></i> 三文鱼配方</span>
                            <span><i class="fas fa-star"></i> 全年龄段</span>
                        </div>
                        <p class="cat-description">这款天然无谷猫粮采用新鲜三文鱼为主要原料，富含Omega-3脂肪酸，有助于猫咪皮肤健康和毛发亮泽。无人工添加剂，营养均衡全面。</p>
                    </div>
                    <div class="cat-footer">
                        <div class="price">
                            <span class="original-price">¥320</span>
                            ¥272
                        </div>
                        <form method="post" action="<c:url value='/order/addItem'/>">
                        <input type="hidden" name="productCode" value="P001">
                        <button type="submit" class="add-to-cart-btn" >
                            <i class="fas fa-cart-plus"></i> 加入购物车
                        </button>
                    </form>
		                
                    </div>
                </div>
            </div>
            
            <!-- 猫玩具卡片 -->
            <div class="horizontal1-card">
                <div class="card1-image">
                    <img src="<c:url value='/images/激光玩具.jpg' />" alt="智能逗猫玩具">
                    <div class="discount-tag">新品</div>
                    <div class="favorite-icon">
                        <i class="far fa-heart"></i>
                    </div>
                </div>
                <div class="card-content">
                    <div>
                        <div class="cat-header">
                            <div class="cat-breed">猫玩具</div>
                            <h3 class="cat-name">智能激光逗猫玩具</h3>
                        </div>
                        <div class="cat-details">
                            <span><i class="fas fa-battery-full"></i> USB充电</span>
                            <span><i class="fas fa-random"></i> 随机模式</span>
                            <span><i class="fas fa-clock"></i> 定时关闭</span>
                        </div>
                        <p class="cat-description">这款智能激光逗猫玩具采用安全激光设计，多种运动模式随机切换，帮助猫咪释放精力。可设置15-30分钟自动关闭，适合忙碌的猫主人。</p>
                    </div>
                    
                    <div class="cat-footer">
                        <div class="price">
                            ¥189
                        </div>
                                <form method="post" action="<c:url value='/order/addItem'/>">
                        <input type="hidden" name="productCode" value="P002">
                        <button type="submit" class="add-to-cart-btn" >
                            <i class="fas fa-cart-plus"></i> 加入购物车
                        </button>
                    </form>
		                
                    </div>
                </div>
            </div>

		 <!-- 猫爬架卡片 -->
            <div class="horizontal1-card">
                <div class="card1-image">
                    <img src="<c:url value='/images/猫爬架.jpg' />" alt="豪华猫爬架">
                    <div class="favorite-icon">
                        <i class="far fa-heart"></i>
                    </div>
                </div>
                <div class="card-content">
                    <div>
                        <div class="cat-header">
                            <div class="cat-breed">猫爬架</div>
                            <h3 class="cat-name">豪华多层猫爬架</h3>
                        </div>
                        <div class="cat-details">
                            <span><i class="fas fa-ruler-combined"></i> 高1.8米</span>
                            <span><i class="fas fa-couch"></i> 含猫窝</span>
                            <span><i class="fas fa-cat"></i> 多猫适用</span>
                        </div>
                        <p class="cat-description">这款猫爬架采用环保材料制成，包含多个平台、猫窝和抓柱，满足猫咪攀爬、休息和磨爪的需求。稳固结构设计，承重能力强。</p>
                    </div>
                    <div class="cat-footer">
                        <div class="price">
                            <span class="original-price">¥850</span>
                            ¥699
                        </div>
                       <form method="post" action="<c:url value='/order/addItem'/>">
                        <input type="hidden" name="productCode" value="P003">
                        <button type="submit" class="add-to-cart-btn" >
                            <i class="fas fa-cart-plus"></i> 加入购物车
                        </button>
                    </form>
		                
                    </div>
                </div>
            </div>
            
            <!-- 猫窝卡片 -->
            <div class="horizontal1-card">
                <div class="card1-image">
                    <img src="<c:url value='/images/冬季猫窝.jpg' />" alt="保暖猫窝">
                    <div class="discount-tag">-20%</div>
                     <div class="favorite-icon">
                        <i class="far fa-heart"></i>
                    </div>
                </div>
                <div class="card-content">
                    <div>
                        <div class="cat-header">
                            <div class="cat-breed">猫窝床垫</div>
                            <h3 class="cat-name">冬季保暖猫窝</h3>
                        </div>
                        <div class="cat-details">
                            <span><i class="fas fa-thermometer-half"></i> 保暖内胆</span>
                            <span><i class="fas fa-ruler"></i> 直径45cm</span>
                            <span><i class="fas fa-snowflake"></i> 可拆洗</span>
                        </div>
                        <p class="cat-description">这款冬季保暖猫窝采用高密度海绵和绒毛内胆，提供温暖舒适的休息环境。防水底面设计，可拆卸清洗，适合各种体型的猫咪。</p>
                    </div>
                    <div class="cat-footer">
                        <div class="price">
                            <span class="original-price">¥280</span>
                            ¥224
                        </div>
                       <form method="post" action="<c:url value='/order/addItem'/>">
                        <input type="hidden" name="productCode" value="P004">
                        <button type="submit" class="add-to-cart-btn" >
                            <i class="fas fa-cart-plus"></i> 加入购物车
                        </button>
                    </form>
		                
                    </div>
                </div>
            </div>
        </div>
       </div>
        
    
<!-- 角标 -->
 <jsp:include page="/common/footer2.jsp" />
    
    
    <!-- 引入jQuery -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    
    <script>
        $(document).ready(function() {
            // 添加购物车功能
            $('.add-to-cart').click(function() {
                const productCard = $(this).closest('.product-card');
                const productName = productCard.find('.product-name').text();
                const price = productCard.find('.price').text();
                
                // 更新购物车数量
                const cartCount = $('.cart-count');
                let count = parseInt(cartCount.text());
                count++;
                cartCount.text(count);
                
                // 显示添加成功消息
                $(this).html('<i class="fas fa-check"></i> 已添加');
                $(this).css('background', '#28a745');
                
                // 恢复按钮状态
                setTimeout(() => {
                    $(this).html('<i class="fas fa-cart-plus"></i> 加入购物车');
                    $(this).css('background', '#000');
                }, 2000);
                
                // 这里可以添加将商品添加到购物车的逻辑
                console.log(`已添加 ${productName} 到购物车，价格: ${price}`);
            });
            
            // 分类过滤功能
            $('.filter-btn').click(function() {
                $('.filter-btn').removeClass('active');
                $(this).addClass('active');
                // 实际过滤逻辑可以在这里实现
            });
            
            // 导航栏滚动效果
            $(window).scroll(function() {
                if ($(this).scrollTop() > 100) {
                    $('nav').css('background', 'rgba(0, 0, 0, 0.95)');
                } else {
                    $('nav').css('background', '#000');
                }
            });
        });
    </script>
</body>
</html>