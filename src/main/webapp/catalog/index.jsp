<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html >
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>猫咪商店 - 首页</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main2.css">
 </head>
 <body>
 <jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/>
    </jsp:include>

    <div class="page-header">
        <h1>欢迎光临猫咪商店</h1>
        <p>您的一站式猫咪用品购物天堂</p>
    </div>
    
    <!-- 分类卡片 -->
   <div class="cats-container"> 
    <div class="cats-grid">
        <!-- 猫咪商城卡片 -->
        <div class="horizontal-card">
            <div class="card-image">
                <img src="https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1200&q=80" alt="可爱猫咪">
            </div>
            <div class="card-content">
            
            
                <div>
                    <h2 class="section-title">猫咪商城</h2>
                    <p class="cat-description">探索我们精选的各种猫咪品种，找到您心仪的毛茸茸伙伴。从可爱的幼猫到优雅的成猫，我们提供健康、纯种的猫咪。</p>
                </div>
                <a href="product/cats" class="category-link">
                    <i class="fas fa-paw"></i> 立即选购
                </a>
                
                
            </div>
        </div>
        
        <!-- 猫咪用品商城卡片 -->
        <div class="horizontal-card">
            <div class="card-image">
                <img src="https://images.unsplash.com/photo-1591871937573-74dbba515c4c?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1200&q=80" alt="猫咪用品">
            </div>
            <div class="card-content">
            
            
                <div>
                    <h2 class="section-title">猫咪用品商城</h2>
                    <p class="cat-description">为您爱猫提供最优质的生活用品。从营养食品到舒适窝床，从趣味玩具到健康护理，一站式满足猫咪所有需求。</p>
                </div>
                <a href="product/products" class="category-link">
                    <i class="fas fa-shopping-cart"></i> 立即选购
                </a>
                
                
            </div>
        </div>
 </div>  
 </div>  
    <jsp:include page="/common/footer.jsp" />
</body>
</html>