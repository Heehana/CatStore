<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@page import="catstore.data.ProductDB"%>
    <%@page import="catstore.business.Product"%>
    <%@page import="catstore.business.LineItem"%>
    <%@ page import="java.util.List" %>
    <%List<Product> products = new ProductDB().getAllProducts();%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>商品管理</title>

</head>
<body>


<table class="table">
    <tr>
       			<th>ID</th>
                <th>商品名称</th>
                <th>价格</th>
                <th>原价</th>
                <th>折扣标签</th>
                <th>描述</th>
                <th>状态</th>
                <th>操作</th>
    </tr>
    <% for(Product p : products) { %>
    <tr>
        <td><%= p.getCode() %></td>
        <td><%= p.getName() %></td>
        <td>¥<%= String.format("%.2f", p.getPrice()) %></td>
         <td>¥<%= String.format("%.2f", p.getOriginalPrice()) %></td>
         <td><%= p.getDiscountTag() != null ? p.getDiscountTag() : "无" %></td>
        <td><%= p.getDescription() %></td>
        <td><%= p.isActive() ? "上架中" : "已下架" %></td>
        <td>
            <a href="EditProductServlet?id=<%= p.getCode() %>">编辑</a>
            <% if(p.isActive()) { %>
                <a href="DeleteProductServlet?id=<%= p.getCode() %>" 
                   onclick="return confirm('确定删除该商品?')">删除</a>
            <% } else { %>
                <a href="ActivateProductServlet?id=<%= p.getCode() %>">重新上架</a>
            <% } %>
        </td>
    </tr>
    <% } %>
</table>

<a href="addProduct.jsp" class="btn">添加新商品</a>
</body>
</html>