<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%-- /WEB-INF/jsp/common/layout.jsp --%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${pageTitle}"/> - 喵星人用品商城</title>
    
    <%-- 包含通用样式 --%>
    <jsp:include page="/WEB-INF/jsp/common/common-styles.jsp"/>
</head>
<body>
    <%-- 导航栏 --%>
    <jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="${activePage}"/>
    </jsp:include>
    
    <%-- 主要内容区域 --%>
    <main class="content-container">
        <jsp:doBody/>
    </main>
    
    <%-- 页脚 --%>
    <jsp:include page="/common/footer.jsp"/>
    
    <%-- 通用脚本 --%>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="<c:url value='/scripts/common.js'/>"></script>
    
    <%-- 页面特定脚本 --%>
    <c:if test="${not empty pageScripts}">
        <c:forEach items="${pageScripts}" var="script">
            <script src="<c:url value='${script}'/>"></script>
        </c:forEach>
    </c:if>
</body>
</html>