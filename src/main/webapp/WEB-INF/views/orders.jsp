<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="История заказов"/>
<%@include file="header.jsp"%>

<div class="page">
    <h1 class="page-title">История заказов</h1>

    <c:choose>
        <c:when test="${empty orders}">
            <div class="empty-state">
                <div class="icon">📋</div>
                <p>Вы ещё не оформляли заказы.</p>
                <a class="btn btn-primary" href="${pageContext.request.contextPath}/products">В каталог</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="order-list">
                <c:forEach var="order" items="${orders}">
                    <div class="order-card">
                        <div class="order-card-header">
                            <span class="order-id">Заказ #${order.id}</span>
                            <span class="status-badge status-${order.status}">${order.statusLabel}</span>
                        </div>
                        <div class="flex items-center justify-between text-sm text-muted">
                            <span>
                                <fmt:formatDate value="${order.createdAt}" pattern="dd.MM.yyyy HH:mm"/>
                            </span>
                            <span class="fw-bold" style="color:var(--text)">
                                <fmt:formatNumber value="${order.total}" type="number" groupingUsed="true" maxFractionDigits="0"/> ₽
                            </span>
                        </div>
                        <c:if test="${not empty order.address}">
                            <div class="text-sm text-muted mt-1">📍 ${order.address}</div>
                        </c:if>
                        <div class="mt-2">
                            <a class="btn btn-outline btn-sm"
                               href="${pageContext.request.contextPath}/orders/details?id=${order.id}">
                                Детали заказа
                            </a>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@include file="footer.jsp"%>
