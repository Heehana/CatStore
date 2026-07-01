<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

 <jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/>
    </jsp:include>
      <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css"> 
   <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/base.css">

<!-- start the middle column -->

<div class="page-header">
    <h1>成为我们的会员</h1>
    <p>成为新会员每月可享受专属礼包与优惠券！</p>
</div>

<div class="container">
    <form class="login-form" action="<c:url value='/user/subscribeToEmail'/>" method="post">
        <div class="form-group">
            <label for="email">邮箱</label>
            <div class="input-with-icon">
                <i class="fas fa-envelope"></i>
                <input type="email" name="email" id="email" required>
            </div>
        </div>
        
        <div class="form-group">
            <label for="firstName">名字</label>
            <div class="input-with-icon">
                <i class="fas fa-user"></i>
                <input type="text" name="firstName" id="firstName" required>
            </div>
        </div>
        
        <div class="form-group">
            <label for="lastName">姓氏</label>
            <div class="input-with-icon">
                <i class="fas fa-user"></i>
                <input type="text" name="lastName" id="lastName" required>
            </div>
        </div>

        <div class="form-group">
            <input type="submit" value="Join Now" id="submit" class="btn btn-primary">
        </div>
    </form>
</div>
<!-- end the middle column -->
<jsp:include page="/common/footer.jsp" />