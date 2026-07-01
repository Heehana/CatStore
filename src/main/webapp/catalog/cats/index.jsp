<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
   <%@ taglib prefix="c" uri="jakarta.tags.core" %> <!--标签库指令 -->

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>猫咪商城</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main2.css">
</head>
<body>
 <%-- 包含导航栏 --%>
    <jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/>
    </jsp:include>
    
    <!-- 页面标题 -->
    <div class="page-header">
        <h1>寻找您的完美猫咪伴侣</h1>
        <p>我们提供健康、纯种的猫咪，每只都经过专业兽医检查，确保它们健康快乐地加入您的新家</p>
    </div>
    
    <!-- 分类筛选 -->
    <div class="categories">
        <div class="filter-bar">
            <button class="filter-btn active">全部品种</button>
            <button class="filter-btn">短毛猫</button>
            <button class="filter-btn">长毛猫</button>
            <button class="filter-btn">幼猫</button>
            <button class="filter-btn">成年猫</button>
            <button class="filter-btn">特价猫</button>
        </div>
    </div>
    
    <!-- 猫咪展示区域 -->
    <div class="cats-container">
        <div class="section-title">
            <h2>精选猫咪伙伴</h2>
        </div>
        
        <div class="cats-grid">
            <!-- 暹罗猫卡片  -->
            <div class="horizontal-card">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1592194996308-7b43878e84a6?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80" alt="暹罗猫">
                    <div class="favorite-icon">
                        <i class="far fa-heart"></i>
                    </div>
                </div>
                <div class="card-content">
                    <div>
                        <div class="cat-header">
                            <div class="cat-breed">暹罗猫</div>
                            <h3 class="cat-name">蓝眼睛王子</h3>
                        </div>
                        <div class="cat-details">
                            <span><i class="fas fa-birthday-cake"></i> 4个月</span>
                            <span><i class="fas fa-venus"></i> 公</span>
                            <span><i class="fas fa-syringe"></i> 已接种疫苗</span>
                        </div>
                        <p class="cat-description">这只暹罗猫拥有标志性的蓝眼睛和奶油色的毛发。它们聪明活泼，喜欢与人互动，叫声独特而悦耳。非常适合喜欢与猫咪互动的家庭。</p>
                    </div>
                    <div class="card-footer">
                        <div class="price">
                            <span class="original-price">¥7,500</span>
                            ¥6,200
                        </div>
                            <form method="post" action="<c:url value='/order/addItem'/>">
                        <input type="hidden" name="productCode" value="C001">
                        <button type="submit" class="add-to-cart-btn" >
                            <i class="fas fa-cart-plus"></i> 加入购物车
                        </button>
                    </form>
		                
                    </div>
                </div>
            </div>
            
            <!-- 短毛猫卡片 -->
            <div class="horizontal-card">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1543852786-1cf6624b9987?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80" alt="美国短毛猫">
                    <div class="favorite-icon">
                        <i class="far fa-heart"></i>
                    </div>
                </div>
                <div class="card-content">
                    <div>
                        <div class="cat-header">
                            <div class="cat-breed">美国短毛猫</div>
                            <h3 class="cat-name">虎斑小勇士</h3>
                        </div>
                        <div class="cat-details">
                            <span><i class="fas fa-birthday-cake"></i> 5个月</span>
                            <span><i class="fas fa-mars"></i> 公</span>
                            <span><i class="fas fa-syringe"></i> 已接种疫苗</span>
                        </div>
                        <p class="cat-description">这只美国短毛猫拥有独特的虎斑纹和强健的体格。性格温和而友善，好奇心强但不会过于调皮。非常适合有儿童的家庭。</p>
                    </div>
                    <div class="card-footer">
                        <div class="price">
                            <span class="original-price">¥5,500</span>
                            ¥4,800
                        </div>
                              <form method="post" action="<c:url value='/order/addItem'/>">
                        <input type="hidden" name="productCode" value="C002">
                        <button type="submit" class="add-to-cart-btn" >
                            <i class="fas fa-cart-plus"></i> 加入购物车
                        </button>
                    </form>
		                
                    </div>
                </div>
            </div>
            
            <!-- 波斯猫卡片 -->
            <div class="horizontal-card">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1491485880348-85d48a9e5312?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80" alt="波斯猫">
                    <div class="favorite-icon">
                        <i class="far fa-heart"></i>
                    </div>
                </div>
                <div class="card-content">
                    <div>
                        <div class="cat-header">
                            <div class="cat-breed">波斯猫</div>
                            <h3 class="cat-name">贵族公主</h3>
                        </div>
                        <div class="cat-details">
                            <span><i class="fas fa-birthday-cake"></i> 6个月</span>
                            <span><i class="fas fa-venus"></i> 母</span>
                            <span><i class="fas fa-syringe"></i> 已接种疫苗</span>
                            <span><i class="fas fa-cut"></i> 已做美容</span>
                        </div>
                        <p class="cat-description">这只纯种波斯猫有着丝滑的长毛和优雅的气质。性格温顺安静，喜欢被温柔地对待。需要定期梳理毛发，适合精致的主人。</p>
                    </div>
                    <div class="card-footer">
                        <div class="price">
                            <span class="original-price">¥12,000</span>
                            ¥10,500
                        </div>
                           <form method="post" action="<c:url value='/order/addItem'/>">
                        <input type="hidden" name="productCode" value="C003">
                        <button type="submit" class="add-to-cart-btn" >
                            <i class="fas fa-cart-plus"></i> 加入购物车
                        </button>
                    </form>
		                
                    </div>
                </div>
            </div>
            
            <!-- 折耳猫卡片 -->
            <div class="horizontal-card">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1573865526739-10659fec78a5?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=80" alt="苏格兰折耳猫">
                    <div class="favorite-icon">
                        <i class="fas fa-heart" style="color: #FF8080;"></i>
                    </div>
                </div>
                <div class="card-content">
                    <div>
                        <div class="cat-header">
                            <div class="cat-breed">苏格兰折耳猫</div>
                            <h3 class="cat-name">折耳小天使</h3>
                        </div>
                        <div class="cat-details">
                            <span><i class="fas fa-birthday-cake"></i> 4个月</span>
                            <span><i class="fas fa-mars"></i> 公</span>
                            <span><i class="fas fa-syringe"></i> 已接种疫苗</span>
                        </div>
                        <p class="cat-description">这只苏格兰折耳猫有着可爱的折耳和圆溜溜的大眼睛。性格温和安静，喜欢蜷缩在主人的腿上。非常适合小户型公寓。</p>
                    </div>
                    <div class="card-footer">
                        <div class="price">
                            <span class="original-price">¥9,000</span>
                            ¥7,800
                        </div>
                    <form method="post" action="<c:url value='/order/addItem'/>">
                        <input type="hidden" name="productCode" value="C004">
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
 <jsp:include page="/common/footer.jsp" />
    
    <!-- 引入jQuery -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
	<script src="${pageContext.request.contextPath}/scripts/common.js"></script>
</body>
</html>