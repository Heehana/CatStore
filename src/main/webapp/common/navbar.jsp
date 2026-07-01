<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

 <%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<%-- 导航栏样式 --%>
<link rel="stylesheet" href="${pageContext.request.contextPath}/styles/navbar.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

<%-- 导航栏组件 --%>
<nav class="main-nav">
    <div class="nav-container">
        <div class="logo">
            <i class="fas fa-paw"></i>
            <span>猫咪专卖店</span>
        </div>
        
        <div class="mobile-toggle" id="mobileToggle">
            <i class="fas fa-bars"></i>
        </div>
        
        <ul class="nav-menu" id="navMenu">
            <li><a href="<c:url value='/' />">首页 <i class="fas fa-caret-down"></i></a></li>
            <li class="dropdown">
                <a href="<c:url value='/catalog' />">商城 <i class="fas fa-caret-down"></i></a>
                <ul class="dropdown-menu">
                    <li><a href="<c:url value='/catalog/cats' />"> <i class="fas fa-cat"></i> 猫咪</a></li>
                    <li><a href="<c:url value='/catalog/products' />"><i class="fas fa-bone"></i>猫咪用品</a></li>
                </ul>
            </li>
            <li class="dropdown">
                <a href="account.jsp" class="${param.activePage == 'account' ? 'active' : ''}">个人中心 <i class="fas fa-caret-down"></i></a>
                <ul class="dropdown-menu">
                    <li><a href="<c:url value='/cart/complete' />"><i class="fas fa-receipt"></i>我的订单</a></li>
                    <li><a href="<c:url value='/email' />"><i class="fas fa-headset"></i>会员注册</a></li>
                    <li><a href="#"><i class="fas fa-sign-out-alt"></i>退出登录</a></li>
                </ul>
            </li>
            <li class="dropdown">
                <a href="help.jsp" class="${param.activePage == 'help' ? 'active' : ''}">帮助中心 <i class="fas fa-caret-down"></i></a>
                <ul class="dropdown-menu">
                    <li><a href="service.jsp"><i class="fas fa-comment-dots"></i>在线客服</a></li>
                    <li><a href="#"><i class="fas fa-comment-alt"></i>意见反馈</a></li>
                </ul>
            </li>
        </ul>
        
        <div class="nav-actions">
            <a href="<c:url value='/cart/cart.jsp' />" class="cart-icon">
                <i class="fas fa-shopping-cart"></i>
                <span class="cart-count">3</span>
            </a>
            <a href="login.jsp" class="user-icon">
                <i class="fas fa-user"></i>
            </a>
        </div>
    </div>
</nav>



<%-- 导航栏脚本 --%>
<script>
    // 移动端菜单切换
    document.getElementById('mobileToggle').addEventListener('click', function() {
        const navMenu = document.getElementById('navMenu');
        navMenu.classList.toggle('show');
    });
    
    // 高亮当前页面
    document.addEventListener('DOMContentLoaded', function() {
        const currentPage = "${param.activePage}";
        if (currentPage) {
            const activeLinks = document.querySelectorAll(`a[href*="${currentPage}"]`);
            activeLinks.forEach(link => {
                link.classList.add('active');
                
                // 确保父级下拉菜单也被激活
                let parent = link.closest('.dropdown');
                while (parent) {
                    const parentLink = parent.querySelector('> a');
                    if (parentLink) {
                        parentLink.classList.add('active');
                    }
                    parent = parent.parentElement.closest('.dropdown');
                }
            });
        }
    });
</script>
</html>