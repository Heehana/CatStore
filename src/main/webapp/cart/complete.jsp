<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>   
    <jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/> </jsp:include>
<!DOCTYPE html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>A special cat store</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main2.css">
   <style>
   .text{
   			text-align: center;
            padding: 70px 30px 50px;
   }
     
   </style>
</head>
<body>
 <!-- 页面标题 -->
    <div class="page-header">
        <h1>猫咪商店</h1>
        <p>为您提供最优质的猫咪用品和服务</p>
    </div>
    
    <!-- 订单确认内容 -->
    <div class="cats-container">
        <div class="horizontal-card">
            <div class="card-content">
                <div class="cat-header">
                    <div class="cat-breed">订单确认</div>
                    <h1 class="text">感谢您，${user.firstName}
                     <br>您的订单已提交。<br>我们将立即开始处理您的订单。
                    <br>如果您对订单有任何疑问，请随时通过以下方式联系我们：<br>
                        <a href="mailto:${custServEmail}" class="email-link">
                            <i class="fas fa-envelope"></i> ${custServEmail}
                        </a>
                    </h1>
                   
                    
                  
                </div>
                </div>
                <div style="text-align: center; margin-top: 40px;">
                    <a href="<c:url value='/' />" class="submit-btn">
                        <i class="fas fa-paw"></i> 返回首页
                    </a>
                </div>
            </div>
        </div>

<!-- end middle column -->
   <jsp:include page="/common/footer.jsp" />
   <script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
   </body>
   </html>
