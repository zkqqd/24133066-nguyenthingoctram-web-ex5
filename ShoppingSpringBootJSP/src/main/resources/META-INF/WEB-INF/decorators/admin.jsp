<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin - <sitemesh:write property="title"/></title>
</head>
<body>
    <header>
        <b>ADMIN PANEL</b> |
        <a href="/">Về trang chủ</a> |
        <a href="/admin/categories/searchpaginated">Quản lý danh mục</a> |
        <c:if test="${not empty sessionScope.account}">
            <span>${sessionScope.account.fullName}</span> |
            <a href="/logout">Đăng xuất</a>
        </c:if>
    </header>
    <hr/>
    <main>
        <sitemesh:write property="body"/>
    </main>
</body>
</html>