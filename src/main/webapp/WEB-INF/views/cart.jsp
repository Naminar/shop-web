<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Корзина"/>
<%@include file="header.jsp"%>

<div class="page">
    <h1 class="page-title">Корзина</h1>

    <c:if test="${param.error == 'empty'}">
        <div class="alert alert-error">Корзина пуста — нельзя оформить заказ.</div>
    </c:if>
    <c:if test="${param.error == 'no_address'}">
        <div class="alert alert-error">Укажите адрес доставки.</div>
    </c:if>
    <c:if test="${param.error == 'order_failed'}">
        <div class="alert alert-error">Не удалось создать заказ. Попробуйте ещё раз.</div>
    </c:if>

    <c:choose>
        <c:when test="${empty cartItems}">
            <div class="empty-state">
                <div class="icon">🛒</div>
                <p>Ваша корзина пуста.</p>
                <a class="btn btn-primary" href="${pageContext.request.contextPath}/products">Перейти в каталог</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="cart-layout">
                <!-- Items list -->
                <div class="cart-items">
                    <c:forEach var="item" items="${cartItems}">
                        <div class="cart-item">
                            <div style="flex:1">
                                <a class="item-name" href="${pageContext.request.contextPath}/products/details?id=${item.productId}">
                                    ${fn:escapeXml(item.product.name)}
                                </a>
                                <div class="item-price">
                                    <fmt:formatNumber value="${item.product.price}" type="number" groupingUsed="true" maxFractionDigits="0"/> ₽
                                    × ${item.quantity} шт.
                                </div>
                            </div>
                            <div class="item-subtotal">
                                <fmt:formatNumber value="${item.subtotal}" type="number" groupingUsed="true" maxFractionDigits="0"/> ₽
                            </div>
                            <form action="${pageContext.request.contextPath}/cart/remove" method="post">
                                <input type="hidden" name="productId" value="${item.productId}">
                                <button class="btn btn-outline btn-sm remove-btn" type="submit"
                                        title="Удалить из корзины">✕</button>
                            </form>
                        </div>
                    </c:forEach>
                </div>

                <!-- Summary + checkout form -->
                <div class="cart-summary">
                    <h3>Итог</h3>
                    <div class="cart-total-row">
                        <span>Товаров</span>
                        <span>${fn:length(cartItems)} шт.</span>
                    </div>
                    <div class="cart-total-row grand">
                        <span>Итого</span>
                        <span><fmt:formatNumber value="${cartTotal}" type="number" groupingUsed="true" maxFractionDigits="0"/> ₽</span>
                    </div>

                    <form action="${pageContext.request.contextPath}/orders/checkout" method="post"
                          style="margin-top:1.25rem">
                        <div class="form-group">
                            <label for="address">Адрес доставки</label>
                            <textarea id="address" name="address" rows="3"
                                      placeholder="г. Москва, ул. Примерная, д. 1, кв. 1" required></textarea>
                        </div>
                        <button class="btn btn-success" type="submit"
                                style="width:100%;justify-content:center">
                            Оформить заказ
                        </button>
                    </form>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@include file="footer.jsp"%>
