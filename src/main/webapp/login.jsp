<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    if (session.getAttribute("currentUser") != null) {
        response.sendRedirect(request.getContextPath() + "/products");
        return;
    }
%>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Вход – MiptShop</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="form-card">
    <div style="text-align:center;margin-bottom:1.5rem">
        <a href="${pageContext.request.contextPath}/products" style="font-size:1.5rem;font-weight:700;color:var(--primary)">🛒 MiptShop</a>
        <h2 style="margin-top:.75rem">Вход в аккаунт</h2>
    </div>

    <c:if test="${param.registered == '1'}">
        <div class="alert alert-success">Аккаунт создан! Войдите, чтобы продолжить.</div>
    </c:if>
    <c:if test="${param.error == 'invalid'}">
        <div class="alert alert-error">Неверный email или пароль.</div>
    </c:if>
    <c:if test="${param.error == 'empty'}">
        <div class="alert alert-error">Заполните все поля.</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/auth/login" method="post">
        <div class="form-group">
            <label for="email">Email</label>
            <input id="email" type="email" name="email" required autofocus placeholder="you@example.com">
        </div>
        <div class="form-group">
            <label for="password">Пароль</label>
            <input id="password" type="password" name="password" required placeholder="••••••">
        </div>
        <button class="btn btn-primary" type="submit" style="width:100%;justify-content:center;margin-top:.5rem">Войти</button>
    </form>

    <p class="text-sm text-muted" style="text-align:center;margin-top:1.25rem">
        Нет аккаунта? <a href="${pageContext.request.contextPath}/register.jsp">Зарегистрироваться</a>
    </p>
</div>
</body>
</html>
