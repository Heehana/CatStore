<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/>
    </jsp:include>

<%-- Use the following left column instead after you configure a 
     secure connection as described in chapter 15.
<jsp:include page="/includes/column_left_all_absolute.jsp" />
--%>

<!-- begin middle column -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main2.css">
<section class="cart">
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

  <!-- 页面标题 -->
    <div class="page-header">
        <h1>猫咪商店</h1>
        <p>您的专属猫咪用品专家</p>
    </div>
    
    <!-- 发票内容 -->
    <section class="cart">
        <div class="section-title">
            <h2>您的发票</h2>
        </div>
        
        <div class="cats-container">
            <div class="horizontal-card">
                <div class="card-content" style="width: 100%;">
                    <div>
                        <div class="cat-header">
                            <div class="cat-breed">订单详情</div>
                            <h3 class="cat-name">发票号 #${invoice.invoiceNumber}</h3>
                        </div>
                        
                        <table style="width: 100%; border-collapse: collapse; margin-bottom: 20px;">
                            <tr>
                                <th style="text-align: left; padding: 12px 0; font-size: 18px;">日期</th>
                                <td style="padding: 12px 0; font-size: 18px;">${invoice.invoiceDateDefaultFormat}</td>
                                <td></td>
                            </tr>
                            <tr>
                                <th class="top" style="text-align: left; padding: 12px 0; font-size: 18px; vertical-align: top;">收货地址</th>
                                <td style="padding: 12px 0; font-size: 18px; line-height: 1.6;">${user.addressHTMLFormat}</td>
                                <td></td>
                            </tr>
                            <tr>
                                <td colspan="3" style="padding: 10px 0;"><hr style="border: 0; height: 1px; background: #e9ecef;"></td>
                            </tr>
                            <tr>
                                <th style="text-align: left; padding: 15px 0; font-size: 20px;">数量</th>
                                <th style="text-align: left; padding: 15px 0; font-size: 20px;">商品描述</th>
                                <th style="text-align: left; padding: 15px 0; font-size: 20px;">价格</th>
                            </tr>
        
                            <c:forEach var="item" items="${invoice.lineItems}">
                            <tr>
                                <td style="padding: 12px 0; font-size: 18px;">${item.quantity}</td>
                                <td style="padding: 12px 0; font-size: 18px;">${item.product.description}</td>
                                <td style="padding: 12px 0; font-size: 18px;">${item.totalCurrencyFormat}</td>
                            </tr>
                            </c:forEach>
        
                            <tr>
                                <th style="text-align: left; padding: 15px 0; font-size: 22px; border-top: 1px solid #e9ecef;">总计:</th>
                                <td style="padding: 15px 0; border-top: 1px solid #e9ecef;"></td>
                                <td style="padding: 15px 0; font-size: 22px; font-weight: 800; border-top: 1px solid #e9ecef; color: #E8D231;">${invoice.invoiceTotalCurrencyFormat}</td>
                            </tr>
                        </table>
        
                        <div class="card-footer" style="border-top: 0; padding-top: 0;">
                            <form action="<c:url value='/order/displayUser' />" method="post" style="margin-right: 15px;">
                                <input type="submit" class="add-to-cart-btn" value="修改地址" style="background: #868e96;">
                            </form>
                            
                            <form action="<c:url value='/order/displayCreditCard' />" method="post">
                                <input type="submit" class="add-to-cart-btn" value="继续支付">
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
<!-- end middle column -->

<jsp:include page="/common/footer.jsp" />