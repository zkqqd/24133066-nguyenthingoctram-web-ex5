<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><sitemesh:write property="title"/></title>
</head>
<body>
    <header>
        <a href="/">Trang chủ</a> |
        <a href="/admin/categories/searchpaginated">Danh mục</a> |
        <c:choose>
            <c:when test="${not empty sessionScope.account}">
                Xin chào, <b>${sessionScope.account.fullName}</b> |
                <a href="/logout">Đăng xuất</a>
            </c:when>
            <c:otherwise>
                <a href="/login">Đăng nhập</a> |
                <a href="/register">Đăng ký</a>
            </c:otherwise>
        </c:choose>
    </header>
    <hr/>
    <main>
        <sitemesh:write property="body"/>
    </main>
</body>
</html>