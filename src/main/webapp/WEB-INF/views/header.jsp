<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
    com.shop.beans.User currentUser =
        (com.shop.beans.User) session.getAttribute("currentUser");
%>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty pageTitle ? 'TechShop' : pageTitle.concat(' – TechShop')}</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="nav">
    <div class="nav-inner">
        <a class="nav-brand" href="${pageContext.request.contextPath}/products">🛒 TechShop</a>

        <% if (currentUser != null) { %>
            <!-- Search -->
            <form class="search-form" action="${pageContext.request.contextPath}/products/search" method="get">
                <input type="text" name="q" placeholder="Поиск товаров…"
                       value="${fn:escapeXml(searchQuery)}">
                <button type="submit">Найти</button>
            </form>

            <a class="nav-link" href="${pageContext.request.contextPath}/products">Каталог</a>

            <a class="nav-link cart-badge" href="${pageContext.request.contextPath}/cart">
                Корзина
                <c:if test="${not empty cartCount and cartCount > 0}">
                    <span class="badge">${cartCount}</span>
                </c:if>
            </a>

            <a class="nav-link" href="${pageContext.request.contextPath}/orders">Заказы</a>
            <span class="text-sm text-muted">${currentUser.username}</span>
            <a class="nav-link" href="${pageContext.request.contextPath}/auth/logout">Выйти</a>
        <% } else { %>
            <a class="nav-link" href="${pageContext.request.contextPath}/login.jsp">Войти</a>
            <a class="btn btn-primary btn-sm" href="${pageContext.request.contextPath}/register.jsp">Регистрация</a>
        <% } %>
    </div>
</nav>
