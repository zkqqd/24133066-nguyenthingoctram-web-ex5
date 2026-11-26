<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng ký tài khoản</title>
</head>
<body>
    <h2>Đăng ký tài khoản</h2>
    <c:if test="${not empty alert}">
        <p style="color:red">${alert}</p>
    </c:if>
    <form action="/register" method="post">
        <div>Họ tên: <input type="text" name="fullName" value="${user.fullName}" required/></div>
        <div>Username: <input type="text" name="username" value="${user.username}" required/></div>
        <div>Email: <input type="email" name="email" value="${user.email}" required/></div>
        <div>Mật khẩu: <input type="password" name="password" required/></div>
        <button type="submit">Đăng ký</button>
    </form>
    <p>Đã có tài khoản? <a href="/login">Đăng nhập</a></p>
</body>
</html>