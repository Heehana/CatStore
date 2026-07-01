<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>猫咪商店 - 添加商品</title>
	<link rel="stylesheet" href="${pageContext.request.contextPath}/styles/register.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
</head>
<body>
    <!-- 猫咪页眉 -->
    <div class="cat-header">
        <h1><i class="fas fa-paw"></i> 猫咪商店后台管理 <i class="fas fa-paw"></i></h1>
        <p>为我们的猫咪朋友们带来最好的商品</p>
    </div>
    
    <!-- 主表单容器 -->
    <div class="form-container">
        <div class="form-intro">
            <h1><i class="fas fa-plus-circle"></i> 添加新商品</h1>
            <p>填满猫咪的小碗（表单），添加新商品到我们的店铺，为可爱的小猫咪们带来更多选择！</p>
        </div>
        
        <div class="cat-icon">
            <i class="fas fa-cat"></i>
        </div>
        
        <!-- 错误提示区域 -->
        <div class="error-tip" style="display: none;">
            <i class="fas fa-exclamation-circle"></i>
            <p id="error-message">请检查所有必填项是否已填写！</p>
        </div>
        
        <!-- 有趣的猫咪小知识 -->
        <div class="cat-fact">
            <p>你知道吗？猫咪每天要花14-16个小时睡觉，相当于它们三分之二的生命在打盹中度过！</p>
        </div>
        
        <!-- 主表单 -->
        <form class="register-form" action="<c:url value='/adminController/addProduct'/>" method="post" enctype="multipart/form-data">
            <div class="form-group">
                <label for="ProductCode"><i class="fas fa-barcode"></i> 商品编号</label>
                <input type="text" id="ProductCode" name="ProductCode" class="form-control" placeholder="如: CAT-001" required>
            </div>
            
            <div class="form-group">
                <label for="category"><i class="fas fa-layer-group"></i> 商品分类</label>
                <input type="text" id="category" name="category" class="form-control" placeholder="如: 猫咪品种" required>
            </div>
            
            <div class="form-group">
                <label for="name"><i class="fas fa-heading"></i> 商品名称</label>
                <input type="text" id="name" name="name" class="form-control" placeholder="如: 猫咪逗猫棒" required>
            </div>
               
            <div class="form-group">
                <label for="image"><i class="fas fa-camera"></i> 商品图片</label>
                <input type="file" id="image" name="image" class="form-control" accept="image/jpeg, image/png">
                <p style="color: #FF9966; margin-top: 8px; font-size: 14px;"><i class="fas fa-info-circle"></i> 图片格式必须为 JPG 或 PNG，且大小不能超过 2MB</p>
            </div>
            
              <div class="form-group">
                <label for="description"><i class="fas fa-align-left"></i> 商品描述</label>
                <textarea id="description" name="description" class="form-control" placeholder="描述商品详情..." rows="4"></textarea>
            </div>
            
            <div class="form-group">
                <label for="price"><i class="fas fa-tag"></i> 售价</label>
                <input type="number" step="0.01" id="price" name="price" class="form-control" placeholder="如: 39.99" min="0" required>
            </div>
            
            <div class="form-group">
                <label for="originalPrice"><i class="fas fa-tags"></i> 原价</label>
                <input type="number" step="0.01" id="originalPrice" name="originalPrice" class="form-control" placeholder="如: 49.99" min="0" required>
            </div>
            
            <div class="form-group">
                <label for="discountTag"><i class="fas fa-percentage"></i> 折扣标签</label>
                <input type="text" id="discountTag" name="discountTag" class="form-control" placeholder="如: 限时特惠">
            </div>
            
          
            
         
            <button type="submit" class="btn-cat"><i class="fas fa-plus"></i> 添加商品</button>
        </form>
    </div>
    
    <!-- 页脚 -->
   <jsp:include page="/common/footer.jsp" />
   
    
    <!-- 添加一些随机的漂浮爪印 -->
    <div class="cat-paw" style="left: 10%; top: 25%;">
        <i class="fas fa-paw"></i>
    </div>
    <div class="cat-paw" style="left: 90%; top: 40%; animation-delay: -2s;">
        <i class="fas fa-paw"></i>
    </div>
    <div class="cat-paw" style="left: 25%; top: 80%; animation-delay: -5s;">
        <i class="fas fa-paw"></i>
    </div>
    <div class="cat-paw" style="left: 75%; top: 60%; animation-delay: -7s;">
        <i class="fas fa-paw"></i>
    </div>
</body>
</html>