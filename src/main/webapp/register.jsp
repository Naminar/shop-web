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
    <title>Регистрация – MiptShop</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="form-card">
    <div style="text-align:center;margin-bottom:1.5rem">
        <a href="${pageContext.request.contextPath}/products" style="font-size:1.5rem;font-weight:700;color:var(--primary)">🛒 MiptShop</a>
        <h2 style="margin-top:.75rem">Создать аккаунт</h2>
    </div>

    <c:if test="${param.error == 'email_exists'}">
        <div class="alert alert-error">Этот email уже зарегистрирован.</div>
    </c:if>
    <c:if test="${param.error == 'short_password'}">
        <div class="alert alert-error">Пароль должен содержать не менее 6 символов.</div>
    </c:if>
    <c:if test="${param.error == 'empty'}">
        <div class="alert alert-error">Заполните все поля.</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/auth/register" method="post">
        <div class="form-group">
            <label for="username">Имя пользователя</label>
            <input id="username" type="text" name="username" required autofocus placeholder="Иван Иванов">
        </div>
        <div class="form-group">
            <label for="email">Email</label>
            <input id="email" type="email" name="email" required placeholder="you@example.com">
        </div>
        <div class="form-group">
            <label for="password">Пароль</label>
            <input id="password" type="password" name="password" required placeholder="Минимум 6 символов">
            <p class="form-hint">Используйте не менее 6 символов.</p>
        </div>
        <button class="btn btn-primary" type="submit" style="width:100%;justify-content:center;margin-top:.5rem">Зарегистрироваться</button>
    </form>

    <p class="text-sm text-muted" style="text-align:center;margin-top:1.25rem">
        Уже есть аккаунт? <a href="${pageContext.request.contextPath}/login.jsp">Войти</a>
    </p>
</div>
</body>
</html>
