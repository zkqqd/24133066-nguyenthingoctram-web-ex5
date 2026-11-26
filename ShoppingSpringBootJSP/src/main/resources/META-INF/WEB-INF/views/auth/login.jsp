<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập</title>
</head>
<body>
    <h2>Đăng nhập</h2>
    <c:if test="${not empty message}">
        <p style="color:green">${message}</p>
    </c:if>
    <c:if test="${not empty alert}">
        <p style="color:red">${alert}</p>
    </c:if>
    <form action="/login" method="post">
        <div>Username: <input type="text" name="username" required/></div>
        <div>Mật khẩu: <input type="password" name="password" required/></div>
        <button type="submit">Đăng nhập</button>
    </form>
    <p>Chưa có tài khoản? <a href="/register">Đăng ký</a></p>
</body>
</html>