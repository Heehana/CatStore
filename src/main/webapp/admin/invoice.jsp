<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>猫咪商店发票详情</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/register.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="cat-header">
        <h1>猫咪商店 - 发票详情</h1>
        <p>喵~ 订单处理中，请查阅下方详细信息</p>
    </div>

    <div class="form-container">
        <div class="cat-header">
            <h1><i class="fas fa-file-invoice"></i>您的发票</h1>
            <div class="invoice-date">
                <i class="fas fa-calendar-check"></i> ${invoice.invoiceDate}
            </div>
        </div>
        
        <div class="invoice-body">
            <div>
                <h2><i class="fas fa-map-marker-alt"></i> 收货地址</h2>
                <div class="billing-info">
                    ${invoice.user.addressHTMLFormat}
                </div>
            </div>
            
        
        <h2><i class="fas fa-shopping-cart"></i> 订单明细</h2>
        <table class="invoice-table">
            <thead>
                <tr>
                    <th>数量</th>
                    <th>商品描述</th>
                    <th>单价</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${invoice.lineItems}">
                <tr>
                    <td>${item.quantity}</td>
                    <td>${item.product.description}</td>
                    <td>${item.totalCurrencyFormat}</td>
                </tr>
                </c:forEach>
            </tbody>
            <tfoot>
                <tr class="total-row">
                    <td colspan="2"><b>订单总额</b></td>
                    <td><b>${invoice.invoiceTotalCurrencyFormat}</b></td>
                </tr>
            </tfoot>
        </table>
        
        <div class="payment-info">
            <h2><i class="fas fa-credit-card"></i> 支付信息</h2>
            
            <div class="info-row">
                <div class="info-label">
                    <i class="fas fa-credit-card"></i> 支付方式
                </div>
                <div class="info-content">
                    ${invoice.user.creditCardType}: ${invoice.user.creditCardNumber} 
                    (${invoice.user.creditCardExpirationDate})
                </div>
            </div>
            
            <div class="info-row">
                <div class="info-label">
                    <i class="fas fa-envelope"></i> 电子邮箱
                </div>
                <div class="info-content">
                    ${invoice.user.email}
                </div>
            </div>
        </div>
        
        <div class="invoice-actions">
            <form action="processInvoice" method="post">
                <button type="submit" class="btn-invoice">
                    <i class="fas fa-check-circle"></i> 确认处理发票
                </button>
            </form>
            
            <form action="displayInvoices" method="post">
                <button type="submit" class="btn-invoice btn-back">
                    <i class="fas fa-arrow-left"></i> 查看未处理发票
                </button>
            </form>
        </div>
        
        <div class="cat-mascot">
            <i class="fas fa-cat"></i>
        </div>
    </div>
    </div>

    <jsp:include page="/common/footer.jsp" />
</body>
</html>