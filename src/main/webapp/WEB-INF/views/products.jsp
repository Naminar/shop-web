<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Каталог"/>
<%@include file="header.jsp"%>

<div class="page">
    <div class="catalog-layout">

        <!-- Sidebar: категории -->
        <aside class="sidebar">
            <h3>Категории</h3>
            <ul class="cat-list">
                <li>
                    <a href="${pageContext.request.contextPath}/products"
                       class="${empty selectedCategory and empty searchQuery ? 'active' : ''}">
                        Все товары
                    </a>
                </li>
                <c:forEach var="cat" items="${categories}">
                    <li>
                        <a href="${pageContext.request.contextPath}/products/category?id=${cat.id}"
                           class="${not empty selectedCategory and selectedCategory.id == cat.id ? 'active' : ''}">
                            ${cat.name}
                        </a>
                    </li>
                </c:forEach>
            </ul>
        </aside>

        <!-- Main content -->
        <main>
            <!-- Heading -->
            <div class="flex items-center justify-between" style="margin-bottom:1.25rem">
                <h1 class="page-title" style="margin:0">
                    <c:choose>
                        <c:when test="${not empty searchQuery}">Результаты: «${fn:escapeXml(searchQuery)}»</c:when>
                        <c:when test="${not empty selectedCategory}">${selectedCategory.name}</c:when>
                        <c:otherwise>Все товары</c:otherwise>
                    </c:choose>
                </h1>
                <span class="text-sm text-muted">${fn:length(products)} товаров</span>
            </div>

            <!-- Product grid -->
            <c:choose>
                <c:when test="${empty products}">
                    <div class="empty-state">
                        <div class="icon">🔍</div>
                        <p>Товары не найдены.</p>
                        <a class="btn btn-outline" href="${pageContext.request.contextPath}/products">Показать все</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="product-grid">
                        <c:forEach var="p" items="${products}">
                            <div class="product-card">
                                <div>
                                    <span class="cat-tag">${p.categoryName}</span>
                                </div>
                                <div class="name">${fn:escapeXml(p.name)}</div>
                                <div class="desc">
                                    <c:choose>
                                        <c:when test="${fn:length(p.description) > 80}">
                                            ${fn:substring(p.description, 0, 80)}…
                                        </c:when>
                                        <c:otherwise>${p.description}</c:otherwise>
                                    </c:choose>
                                </div>
                                <div class="price">
                                    <fmt:formatNumber value="${p.price}" type="number" groupingUsed="true" maxFractionDigits="0"/> ₽
                                </div>
                                <div class="actions">
                                    <a class="btn btn-outline btn-sm"
                                       href="${pageContext.request.contextPath}/products/details?id=${p.id}">
                                        Подробнее
                                    </a>
                                    <%-- Добавить в корзину (POST) --%>
                                    <form action="${pageContext.request.contextPath}/cart/add" method="post" style="display:inline">
                                        <input type="hidden" name="productId" value="${p.id}">
                                        <input type="hidden" name="quantity"  value="1">
                                        <input type="hidden" name="back"
                                               value="/products<c:if test="${not empty selectedCategory}">/category?id=${selectedCategory.id}</c:if>">
                                        <button class="btn btn-primary btn-sm" type="submit">В корзину</button>
                                    </form>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </main>
    </div>
</div>

<%@include file="footer.jsp"%>
