<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/common/navbar.jsp">
    <jsp:param name="activePage" value="home"/>
</jsp:include>

<link rel="stylesheet" href="${pageContext.request.contextPath}/styles/base.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/styles/thanks.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

<div class="page-header">
    <h1>猫咪专卖店</h1>
    <p>感谢您成为会员，专为猫咪爱好者设计的购物天堂！</p>
</div>

<div class="container">
        <div class="cat-icon bounce">
            <i class="fas fa-cat"></i>
        </div>
        
        <div class="box">
            <section>   
                <h2>感谢您成为会员！</h2>
                <p>以下是你输入的信息:</p>
                <label >邮箱</label>
                <span>${user.email}</span><br>
                <label >名字</label>
                <span>${user.firstName}</span><br>
                <label >姓氏</label>
                <span>${user.lastName}</span><br>
            </section>
            <p>尊敬的会员，感谢您选择加入猫咪专卖店的大家庭！您的支持是对我们最大的鼓励。</p>
            
            <div class="thank-benefits">
                <h3><i class="fas fa-paw"></i> 会员专属权益</h3>
                <ul>
                    <li><i class="fas fa-check-circle"></i> 新会员专属礼包与优惠券</li>
                    <li><i class="fas fa-check-circle"></i> 每笔消费可享9折优惠</li>
                    <li><i class="fas fa-check-circle"></i> 每月专属会员日活动</li>
                    <li><i class="fas fa-check-circle"></i> 新品优先体验与购买权</li>
                    <li><i class="fas fa-check-circle"></i> 生日惊喜好礼与专享优惠</li>
                </ul>
            </div>
            <div class="action-buttons">
                <a href="webapp/index1.jsp" class="btn btn-primary"><i class="fas fa-shopping-cart"></i> 立即购物</a>
                <a href="#" class="btn btn-outline"><i class="fas fa-user-circle"></i> 查看会员中心</a>
            </div>
        </div>
    </div>


<jsp:include page="/common/footer.jsp" />