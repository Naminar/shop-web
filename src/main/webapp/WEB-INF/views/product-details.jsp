<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="${fn:escapeXml(product.name)}"/>
<%@include file="header.jsp"%>

<div class="page">
    <div class="mt-2" style="margin-bottom:1rem">
        <a class="btn btn-outline btn-sm" href="${pageContext.request.contextPath}/products">← Назад в каталог</a>
    </div>

    <c:choose>
        <c:when test="${empty product}">
            <div class="empty-state">
                <div class="icon">😕</div>
                <p>Товар не найден.</p>
                <a class="btn btn-primary" href="${pageContext.request.contextPath}/products">В каталог</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="detail-layout">
                <!-- Placeholder изображения -->
                <div class="detail-placeholder">📦</div>

                <!-- Info -->
                <div>
                    <span class="cat-tag">${product.categoryName}</span>
                    <h1 style="font-size:1.75rem;font-weight:700;margin-top:.75rem">${fn:escapeXml(product.name)}</h1>

                    <div class="detail-price">
                        <fmt:formatNumber value="${product.price}" type="number" groupingUsed="true" maxFractionDigits="0"/> ₽
                    </div>

                    <p class="detail-desc">${product.description}</p>

                    <div style="font-size:.85rem;color:var(--muted);margin-bottom:1.25rem">
                        <c:choose>
                            <c:when test="${product.stock > 0}">
                                ✅ В наличии (${product.stock} шт.)
                            </c:when>
                            <c:otherwise>
                                ❌ Нет в наличии
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <c:if test="${product.stock > 0}">
                        <form action="${pageContext.request.contextPath}/cart/add" method="post"
                              style="display:flex;gap:.75rem;align-items:center">
                            <input type="hidden" name="productId" value="${product.id}">
                            <label for="qty" style="font-size:.85rem;font-weight:500">Количество:</label>
                            <input id="qty" type="number" name="quantity" value="1" min="1" max="${product.stock}"
                                   style="width:70px;border:1px solid var(--border);border-radius:6px;padding:.4rem .6rem;font-size:.9rem">
                            <button class="btn btn-primary" type="submit">Добавить в корзину</button>
                        </form>
                    </c:if>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@include file="footer.jsp"%>
