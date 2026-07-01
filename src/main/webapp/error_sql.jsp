<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Database Connection Error</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/error.css">  
 
</head>
<body>
   <jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/>
    </jsp:include>
    <div class="error-container">
        <div class="error-header">
            <div class="error-icon">
                <i class="fas fa-database"></i>
            </div>
            <h1>Database Connection Error</h1>
        </div>
        
        <div class="error-message">
            <p>You have encountered an error with the CatStore database.</p>
            <p>This could be due to a missing database configuration, incorrect access credentials, or an unavailable database server.</p>
        </div>
        
        
        <div class="error-details">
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
        
        <div class="action-buttons">
            <button onclick="history.back()" class="btn-action btn-back">
                <i class="fas fa-arrow-left"></i> Go Back
            </button>
            <button onclick="location.href='${pageContext.request.contextPath}'" class="btn-action btn-home">
                <i class="fas fa-home"></i> Return Home
            </button>
            <button onclick="location.href='appendixA.html'" class="btn-action btn-docs">
                <i class="fas fa-book"></i> View Appendix A
            </button>
        </div>
        
        <div class="server-icon">
            <i class="fas fa-server"></i>
        </div>
        <div class="db-mascot">
            <i class="fas fa-database"></i>
        </div>
    </div>
    
    <jsp:include page="/common/footer.jsp" />

</body>
</html>