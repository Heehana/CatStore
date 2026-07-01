<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/>
    </jsp:include>
<link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main2.css">

<!-- begin middle column -->
<section class="cart">
    <div class="page-header">
        <h1>信用卡信息输入</h1>
        <p>请填写您的信用卡信息以完成订单</p>
    </div>
 
    <form action="<c:url value='/order/completeOrder' />" method="post">
    <div class="cats-container">
            <div class="horizontal-card">
                <div class="card-content" style="width: 100%;">
        <div class="form-card">
            <div class="form-title">
                <h1>信用卡信息</h1>
                <p>填写以下信息以完成支付：</p>
            </div>

            <div class="form-group">
                <label class="required">信用卡类型</label>
                <select name="creditCardType" required>
                    <option value="Visa">Visa</option>
                    <option value="Mastercard">Mastercard</option>
                    <option value="AmEx">American Express</option>
                </select>
            </div>

            <div class="form-group">
                <label class="required">卡号</label>
                <input type="text" name="creditCardNumber" maxlength="25" required>
            </div>

            <div class="form-group">
                <label class="required">有效期 (mm/yyyy)</label>
                <div class="expiration-date">
                    <select name="creditCardExpirationMonth" required>
                        <option value="01">01</option>
                        <option value="02">02</option>
                        <option value="03">03</option>
                        <option value="04">04</option>
                        <option value="05">05</option>
                        <option value="06">06</option>
                        <option value="07">07</option>
                        <option value="08">08</option>
                        <option value="09">09</option>
                        <option value="10">10</option>
                        <option value="11">11</option>
                        <option value="12">12</option>
                    </select>
                    /
                    <select name="creditCardExpirationYear" required>
                        <c:forEach var="year" items="${creditCardYears}">
                            <option value="${year}">${year}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>

            <button type="submit" class="submit-btn">
                提交订单
            </button>
        </div>
        </div></div></div>
    </form>
</section>

<!-- end middle column -->

<jsp:include page="/common/footer.jsp" />
