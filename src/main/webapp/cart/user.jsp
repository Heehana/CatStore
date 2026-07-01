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
 <div class="page-header">
                  <h1>输入你的姓名及联系方式</h1>
                <p>请填写以下信息以完成订单，带<span style="color:#FF8080">*</span>号为必填项</p>
            </div>
   <section class="form-container">
     
        <div class="form-card">
       
            <form class="user-form" action="<c:url value='/order/processUser' />" method="post">
                <!-- 第一列 -->
                <div class="form-group">
                    <label class="required">名字</label>
                    <input type="text" name="firstName" maxlength="20" value="${user.firstName}" required>
                </div>
                
                <div class="form-group">
                    <label class="required">姓氏</label>
                    <input type="text" name="lastName" value="${user.lastName}" required>
                </div>
                
                <div class="form-group">
                    <label class="required">邮箱地址</label>
                    <input type="email" name="email" value="${user.email}" required>
                </div>
                
                <div class="form-group">
                    <label>公司</label>
                    <input type="text" name="companyName" value="${user.companyName}">
                </div>
                
                <!-- 第二列 -->
                <div class="form-group">
                    <label class="required">地址1</label>
                    <input type="text" name="address1" value="${user.address1}" required>
                </div>
                
                <div class="form-group">
                    <label>地址2</label>
                    <input type="text" name="address2" value="${user.address2}">
                </div>
                
                <div class="form-group">
                    <label class="required">城市</label>
                    <input type="text" name="city" value="${user.city}" required>
                </div>
                
                <div class="form-group">
                    <label class="required">州</label>
                    <input type="text" name="state" value="${user.state}" required>
                </div>
                
                <!-- 全宽度字段 -->
                <div class="form-group full-width">
                    <label class="required">邮政编码</label>
                    <input type="text" name="zip" value="${user.zip}" required>
                </div>
                
                <div class="form-group full-width">
                    <label class="required">国家</label>
                    <input type="text" name="country" value="${user.country}" required>
                </div>

                <button type="submit" class="submit-btn">
                    <i class="fas fa-paw"></i> 继续下一步
                </button>
            </form>
        </div>
    </section>

<!-- end middle column -->

<jsp:include page="/common/footer.jsp" />