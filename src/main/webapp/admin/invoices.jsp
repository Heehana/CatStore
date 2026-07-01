<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>发票管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/report.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">

</head>
<body>
    <div class="page-header">
        <h1><i class="fas fa-file-invoice"></i>发票管理</h1>
    </div>
    
    <div class="reports-container">
        <div class="reports-intro">
            <h1><i class="fas fa-tasks"></i> 待处理的发票</h1>
            <p>以下是所有需要您关注的待处理发票 点击“查看详情”以审阅每张发票</p>
        </div>
        
        <c:choose>
            <c:when test="${unprocessedInvoices == null}">
                <div class="no-invoices">
                    <i class="fas fa-check-circle"></i>
                    <p>目前没有需要处理的发票</p>
                </div>
            </c:when>
            
            <c:otherwise>
                <div class="invoices-grid">
                    <c:forEach var="invoice" items="${unprocessedInvoices}">
                        <div class="invoice-card">
                            <div class="invoice-header">
                                <div class="invoice-icon">
                                    <i class="fas fa-file-invoice"></i>
                                </div>
                                <div class="invoice-title">
                                    Invoice #${invoice.invoiceNumber}
                                </div>
                            </div>
                            
                            <div class="invoice-info">
                                <p><i class="fas fa-user"></i> ${invoice.user.firstName} ${invoice.user.lastName}</p>
                                <p><i class="fas fa-calendar"></i> ${invoice.invoiceDateDefaultFormat}</p>
                            </div>
                            
                            <div class="invoice-actions">
                                <a href="displayInvoice?invoiceNumber=${invoice.invoiceNumber}" class="btn-report">
                                    <i class="fas fa-eye"></i> 查看详情
                                </a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
        
        
            <form action="<c:url value='/admin'/>" method="post">
                <button type="submit" class="btn-report">
                    <i class="fas fa-arrow-left"></i> 返回管理员菜单
                </button>
            </form>
       
        
        <div class="cat-mascot">
            <i class="fas fa-cat"></i>
        </div>
    </div>

    <jsp:include page="/common/footer.jsp" />
    
    <script>
        // 添加简单的动画效果增强用户体验
        document.addEventListener('DOMContentLoaded', function() {
            // 卡片加载动画
            const cards = document.querySelectorAll('.invoice-card');
            cards.forEach((card, index) => {
                card.style.opacity = '0';
                card.style.transform = 'translateY(20px)';
                
                setTimeout(() => {
                    card.style.transition = 'opacity 0.5s, transform 0.5s';
                    card.style.opacity = '1';
                    card.style.transform = 'translateY(0)';
                }, index * 100);
            });
        });
    </script>
</body>
</html>