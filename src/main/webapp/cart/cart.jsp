 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
   <%@ taglib prefix="c" uri="jakarta.tags.core" %> <!-- 标签库 -->

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>购物车 - 猫咪商店</title>
     <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/main2.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"><!--外部Font Awesome图标库-->
</head>
<body>
    <!-- 导航栏 -->
    <jsp:include page="/common/navbar.jsp">
        <jsp:param name="activePage" value="home"/>
    </jsp:include>
    
    <!-- 页面标题 -->
    <div class="page-header">
        <h1>猫咪商店</h1>
        <p>您的一站式猫咪用品购物天堂</p>
    </div>
    
    <!-- 购物车内容 -->
    <section class="cart">
        <div class="cart-container">
            <div class="cart-card">
                <div class="cart-title">
                    <h1><i class="fas fa-shopping-cart"></i> 你的购物车</h1>
                </div>
                
                <c:choose>
                    <c:when test="${emptyCart != null }">
                        <div class="empty-cart">
                            <i class="fas fa-shopping-cart"></i>
                            <p>你的购物车是空的</p>
                            <a href="<c:url value='/catalog'/>" class="btn btn-large  btn-continue">
                                <i class="fas fa-paw"></i> 继续购物
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table class="cart-table">
                            <thead>
                                <tr>
                                    <th>数量</th>
                                    <th>描述</th>
                                    <th>价格</th>
                                    <th>总计</th>
                                    <th>操作</th>
                                </tr>
                            </thead>
                            <tbody>
                               <c:forEach var="item" items="${cart.items}">
                                   <tr class="cart_row">
                                       <td>
                                           <form class="quantity-form" action="<c:url value='/order/updateItem'/>" method="post">
                                               <input type="hidden" name="productCode" 
                                                   value="<c:out value='${item.product.code}'/>">
                                               <input type="number" name="quantity" 
                                                   value="<c:out value='${item.quantity}'/>" id="quantity" min="1">
                                               <button type="submit" class="btn">
                                                   <i class="fas fa-sync-alt"></i>
                                               </button>
                                           </form>                  
                                       </td>
                      
                                       <td>${item.product.description}</td>
                                       <td>${item.product.priceCurrencyFormat}</td>
                                       <td>${item.totalCurrencyFormat}</td>
                                       <td>
                                           <form action="<c:url value='/order/removeItem'/>" method="post">
                                               <input type="hidden" name="productCode" 
                                                   value="<c:out value='${item.product.code}'/>">  <!-- 从名为"item"的对象中，获取其product属性，再从product对象中获取code属性值 -->
                                               <button type="submit" class="btn btn-remove">
                                                   <i class="fas fa-trash-alt"></i> 
                                               </button>
                                           </form>                  
                                       </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
 		<!-- 按钮 -->   
                        <div class="cart-actions">
                            <a href="<c:url value='/catalog'/>" class="btn btn-large btn-continue">
                                <i class="fas fa-arrow-left"></i> 继续购物
                            </a>
                            
                            <form action="<c:url value='/order/checkUser'/>" method="post">
                                <button type="submit" class="btn btn-large btn-checkout">
                                    <i class="fas fa-check-circle"></i> 结算
                                </button>
                            </form>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </section>

    <jsp:include page="/common/footer.jsp" />
</body>
</html>