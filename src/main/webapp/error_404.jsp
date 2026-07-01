<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>404 Page Not Found</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
     <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/error.css">      
</head>
<body>
    <jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/></jsp:include>
    
    <div class="error-container">
        <div class="error-icon">
            <i class="fas fa-map-signs"></i>
        </div>
        
        <div class="error-header">
            <h1>404 Error - Page Not Found</h1>
        </div>
        
        <div class="error-message">
            <p>我们无法找到您正在寻找的页面。<br>它可能已被移动、删除，或者您输入了错误的 URL。</p>
        </div>
        
        <div class="error-details">
            <h2><i class="fas fa-search"></i> Detailed Error Information</h2>
            <p><i class="fas fa-globe"></i> Requested URL: <strong>${pageContext.errorData.requestURI}</strong></p>
            <p><i class="fas fa-server"></i> Error Code: <strong>404 (Page Not Found)</strong></p>
            <p><i class="fas fa-info-circle"></i> <strong>What to do next?</strong> Check the URL for typos, go back to the previous page, or navigate to our homepage.</p>
        </div>
        
        <div class="action-buttons">
            <a href="javascript:history.back()" class="btn-action btn-back">
                <i class="fas fa-arrow-left"></i> Go Back
            </a>
            <a href="${pageContext.request.contextPath}" class="btn-action btn-home">
                <i class="fas fa-home"></i> Return Home
            </a>
            <a href="mailto:support@yourdomain.com" class="btn-action btn-report">
                <i class="fas fa-life-ring"></i> Report Issue
            </a>
        </div>
        
        <div class="lost-man">
            <i class="fas fa-hiking"></i>
        </div>
        <div class="cat-mascot">
            <i class="fas fa-cat"></i>
        </div>
    </div>
    
    <jsp:include page="/common/footer.jsp" />
    
    <script>
        // 添加简单的动画效果增强用户体验
        document.addEventListener('DOMContentLoaded', function() {
            // 添加错误图标浮动效果
            const icon = document.querySelector('.error-icon');
            setInterval(() => {
                icon.classList.toggle('bounce');
            }, 3000);
            
            // 添加随机漂浮形状
            const container = document.querySelector('.error-container');
            for(let i = 0; i < 8; i++) {
                const shape = document.createElement('div');
                shape.style.position = 'absolute';
                shape.style.width = Math.random() * 40 + 20 + 'px';
                shape.style.height = shape.style.width;
                shape.style.background = `rgba(255, ${Math.floor(150 + Math.random()*105)}, ${Math.floor(100 + Math.random()*100)}, 0.1)`;
                shape.style.borderRadius = Math.random() > 0.5 ? '50%' : '10%';
                shape.style.top = Math.random() * 100 + '%';
                shape.style.left = Math.random() * 100 + '%';
                shape.style.zIndex = '-1';
                shape.style.transform = `rotate(${Math.random() * 360}deg)`;
                
                container.appendChild(shape);
                
                // 添加轻微的浮动动画
                animateShape(shape);
            }
            
            function animateShape(element) {
                let posX = parseFloat(element.style.left) || 0;
                let posY = parseFloat(element.style.top) || 0;
                let speedX = (Math.random() * 0.3 - 0.15);
                let speedY = (Math.random() * 0.3 - 0.15);
                
                function updatePosition() {
                    posX += speedX;
                    posY += speedY;
                    
                    // 边界检查
                    if (posX < 0 || posX > 100) speedX *= -1;
                    if (posY < 0 || posY > 100) speedY *= -1;
                    
                    element.style.left = posX + '%';
                    element.style.top = posY + '%';
                    
                    requestAnimationFrame(updatePosition);
                }
                
                updatePosition();
            }
        });
    </script>
</body>
</html>