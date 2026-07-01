<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>猫咪商店报表中心</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/report.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

</head>
<body>
    <div class="page-header">
        <h1>猫咪商店报表中心</h1>
        <p>喵~ 重要商业洞察一目了然</p>
    </div>

    <div class="reports-container">
        <div class="reports-intro">
            <h1>
                <i class="fas fa-chart-line"></i>
                报表列表
            </h1>
        </div>
        
        <div class="reports-grid">
            <div class="report-card">
                <div class="download-count">
                    <i class="fas fa-star"></i> 热门报告
                </div>
                
                <div class="report-header">
                    <div class="report-icon">
                        <i class="fas fa-envelope"></i>
                    </div>
                    <h2 class="report-title">用户邮件报表</h2>
                </div>
                
                <div class="report-description">
                    详细分析所有用户的电子邮件信息和地址，
                    帮助您了解客户以及与客户沟通。
                </div>
                
                <div class="report-tip">
                    <i class="fas fa-lightbulb"></i> 
                    此报告可用于查看用户信息
                </div>
      <!-- 核心 -->          
                <form action="<c:url value='/adminController/displayReport'/>" method="post">
                    <input type="hidden" name="reportName" value="userEmail">
                    <input type="hidden" name="reportTitle" value="用户邮件报告">
                    <button type="submit" class="btn-report">
                        <i class="fas fa-eye"></i> 查看邮件报告
                    </button>
                </form>
            </div>
            
            <div class="report-card">
                <div class="report-header">
                    <div class="report-icon">
                        <i class="fas fa-download"></i>
                    </div>
                    <h2 class="report-title">销量统计报表</h2>
                </div>
                
                <div class="report-description">
                    全面展示网站商品情况，包括点击量、热门商品和用户分布，
                    帮助您了解商品受欢迎程度和用户访问模式。
                </div>
                
                <div class="report-tip">
                    <i class="fas fa-lightbulb"></i> 
                    此报告可用于查看商品销量情况
                </div>
                
                <form action="parameters.jsp" method="post">
                    <input type="hidden" name="reportName" value="downloadDetail">
                    <input type="hidden" name="reportTitle" value="下载统计报告">
                    <button type="submit" class="btn-report">
                        <i class="fas fa-eye"></i> 查看商品报告
                    </button>
                </form>
            </div>
        </div>
        
        <div class="cat-mascot">
            <i class="fas fa-cat"></i>
        </div>
    </div>

    <jsp:include page="/common/footer.jsp" />
</body>
</html>