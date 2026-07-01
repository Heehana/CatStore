<%@ tag language="java" pageEncoding="UTF-8"%>
<%-- /WEB-INF/tags/template.tag --%>
<%@ tag description="页面模板" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ attribute name="title" required="true" type="java.lang.String" %>
<%@ attribute name="activePage" required="true" type="java.lang.String" %>
<%@ attribute name="pageStyles" required="false" type="java.lang.String" %>
<%@ attribute name="pageScripts" required="false" type="java.lang.String" %>

<jsp:doBody var="content"/>
    
<c:set var="pageTitle" value="${title}"/>
<c:set var="activePage" value="${activePage}"/>
<c:set var="pageStyles" value="${pageStyles}"/>
<c:set var="pageScripts" value="${pageScripts}"/>

<jsp:include page="/WEB-INF/jsp/common/layout.jsp">
    <jsp:param name="content" value="${content}"/>
</jsp:include>