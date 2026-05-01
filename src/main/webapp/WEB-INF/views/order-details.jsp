<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Заказ #${order.id}"/>
<%@include file="header.jsp"%>

<div class="page">
    <div style="margin-bottom:1rem">
        <a class="btn btn-outline btn-sm" href="${pageContext.request.contextPath}/orders">← Все заказы</a>
    </div>

    <c:if test="${param.success == '1'}">
        <div class="alert alert-success">✅ Заказ успешно оформлен! Ожидайте подтверждения.</div>
    </c:if>

    <div style="display:flex;align-items:center;gap:1rem;margin-bottom:1.5rem">
        <h1 class="page-title" style="margin:0">Заказ #${order.id}</h1>
        <span class="status-badge status-${order.status}">${order.statusLabel}</span>
    </div>

    <div style="display:grid;grid-template-columns:1fr 280px;gap:2rem">
        <!-- Items table -->
        <div>
            <h3 style="margin-bottom:.75rem">Состав заказа</h3>
            <table style="width:100%;border-collapse:collapse;font-size:.9rem">
                <thead>
                    <tr style="border-bottom:2px solid var(--border);text-align:left">
                        <th style="padding:.5rem">Товар</th>
                        <th style="padding:.5rem;text-align:center">Кол-во</th>
                        <th style="padding:.5rem;text-align:right">Цена</th>
                        <th style="padding:.5rem;text-align:right">Сумма</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${orderItems}">
                        <tr style="border-bottom:1px solid var(--border)">
                            <td style="padding:.6rem .5rem">${fn:escapeXml(item.product.name)}</td>
                            <td style="padding:.6rem .5rem;text-align:center">${item.quantity}</td>
                            <td style="padding:.6rem .5rem;text-align:right">
                                <fmt:formatNumber value="${item.unitPrice}" type="number" groupingUsed="true" maxFractionDigits="0"/> ₽
                            </td>
                            <td style="padding:.6rem .5rem;text-align:right;font-weight:600">
                                <fmt:formatNumber value="${item.subtotal}" type="number" groupingUsed="true" maxFractionDigits="0"/> ₽
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <!-- Order summary -->
        <div class="cart-summary">
            <h3>Информация</h3>
            <div class="cart-total-row">
                <span>Дата</span>
                <span><fmt:formatDate value="${order.createdAt}" pattern="dd.MM.yyyy"/></span>
            </div>
            <div class="cart-total-row">
                <span>Время</span>
                <span><fmt:formatDate value="${order.createdAt}" pattern="HH:mm"/></span>
            </div>
            <c:if test="${not empty order.address}">
                <div class="cart-total-row">
                    <span>Адрес</span>
                    <span style="text-align:right;max-width:150px">${order.address}</span>
                </div>
            </c:if>
            <div class="cart-total-row grand">
                <span>Итого</span>
                <span><fmt:formatNumber value="${order.total}" type="number" groupingUsed="true" maxFractionDigits="0"/> ₽</span>
            </div>
        </div>
    </div>
</div>

<%@include file="footer.jsp"%>
