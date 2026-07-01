<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Java Exception</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
       <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/error.css">  
   
</head>
<body>
 <jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/></jsp:include>
        
        
    <div class="error-container">
        <div class="error-header">
            <div class="error-icon">
                <i class="fas fa-bug"></i>
            </div>
            <h1>Java Runtime Error</h1>
        </div>
        
        <div class="error-message">
            <p>We're sorry, but the application encountered an unexpected error. Our team has been notified and we're working to resolve the issue.</p>
            <p>To continue, click the Back button or select a link from this page.</p>
        </div>
        
        <div class="error-details1">
            <h2><i class="fas fa-exclamation-circle"></i> Error Details</h2>
            <div class="error-info">
                <code>${pageContext.errorData.servletName} threw an exception:</code>
                <code><strong>${pageContext.exception}</strong></code>
            </div>
            
            <h2 style="margin-top: 30px;"><i class="fas fa-layer-group"></i> Stack Trace</h2>
            <div class="stack-trace">
                <c:forEach var="line" items="${pageContext.errorData.throwable.stackTrace}">
                    <div>${line}</div>
                </c:forEach>
            </div>
        </div>
        
        <div class="action-buttons1">
            <button onclick="history.back()" class="btn-action btn-back">
                <i class="fas fa-arrow-left"></i> Go Back
            </button>
            <button onclick="location.href='${pageContext.request.contextPath}'" class="btn-action btn-home">
                <i class="fas fa-home"></i> Return Home
            </button>
            <button onclick="location.href='mailto:1720613176@qq.com?subject=Java Exception Report&body=Error details:${pageContext.exception}'" class="btn-action btn-developer">
                <i class="fas fa-bug"></i> Report Error
            </button>
        </div>
        
        <div class="cat-mascot">
            <i class="fas fa-cat"></i>
        </div>
    </div>
    
    <jsp:include page="/common/footer.jsp" />
    
</body>
</html>