<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%-- /WEB-INF/jsp/common/common-styles.jsp --%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%-- 基础样式 --%>
<link rel="stylesheet" href="<c:url value='/styles/main1.css'/>">
<link rel="stylesheet" href="<c:url value='/styles/main2.css'/>">

<%-- 图标库 --%>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

<%-- 导航栏样式 --%>
<link rel="stylesheet" href="<c:url value='/styles/navbar.css'/>">

<%-- 页脚样式 --%>
<link rel="stylesheet" href="<c:url value='/styles/footer.css'/>">

<%-- 产品卡片通用样式 --%>
<link rel="stylesheet" href="<c:url value='/styles/product-card.css'/>">

<%-- 响应式设计 --%>
<link rel="stylesheet" href="<c:url value='/styles/responsive.css'/>">

<%-- 页面特定样式占位符 --%>
<c:if test="${not empty pageStyles}">
    <c:forEach items="${pageStyles}" var="style">
        <link rel="stylesheet" href="<c:url value='${style}'/>">
    </c:forEach>
</c:if>