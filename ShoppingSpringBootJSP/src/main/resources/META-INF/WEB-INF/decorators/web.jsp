<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><sitemesh:write property="title"/></title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: "Segoe UI", Roboto, Arial, sans-serif; background: #f4f6fb; color: #2d3748;
               min-height: 100vh; display: flex; flex-direction: column; }
        a { color: #667eea; text-decoration: none; }
        .navbar { background: linear-gradient(135deg, #667eea, #764ba2); color: #fff; padding: 0 32px;
                  height: 64px; display: flex; align-items: center; justify-content: space-between;
                  box-shadow: 0 4px 14px rgba(0,0,0,.15); position: sticky; top: 0; z-index: 10; }
        .brand { font-size: 20px; font-weight: 700; color: #fff; }
        .nav-links { display: flex; align-items: center; gap: 6px; }
        .nav-links a, .nav-links span { color: #fff; padding: 8px 14px; border-radius: 8px; font-size: 15px; }
        .nav-links a:hover { background: rgba(255,255,255,.2); }
        .btn-outline { border: 1.5px solid rgba(255,255,255,.8); }
        .container { width: 100%; max-width: 1100px; margin: 32px auto; padding: 0 20px; flex: 1; }
        .card { background: #fff; border-radius: 16px; padding: 28px; box-shadow: 0 10px 30px rgba(0,0,0,.08); }
        .hero { text-align: center; padding: 70px 20px;
                background: linear-gradient(135deg, #667eea, #764ba2); color: #fff; border-radius: 20px;
                box-shadow: 0 20px 50px rgba(102,126,234,.35); }
        .hero h2 { font-size: 34px; margin-bottom: 12px; }
        .hero p { opacity: .9; font-size: 17px; margin-bottom: 26px; }
        .btn { display: inline-block; padding: 11px 24px; border-radius: 8px; border: 0; cursor: pointer;
               background: #fff; color: #667eea; font-weight: 600; font-size: 15px; }
        .features { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 20px; margin-top: 28px; }
        .feature { background: #fff; border-radius: 14px; padding: 24px; text-align: center;
                   box-shadow: 0 8px 22px rgba(0,0,0,.07); }
        .feature .icon { font-size: 34px; margin-bottom: 8px; }
        footer { text-align: center; padding: 18px; color: #718096; font-size: 14px; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a class="brand" href="${pageContext.request.contextPath}/">🛍️ Shopping</a>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/">Trang chủ</a>
            <a href="${pageContext.request.contextPath}/admin/categories/searchpaginated">Danh mục</a>
            <c:choose>
                <c:when test="${not empty sessionScope.account}">
                    <span>Xin chào, <b><c:out value="${sessionScope.account.fullName}"/></b></span>
                    <a class="btn-outline" href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login">Đăng nhập</a>
                    <a class="btn-outline" href="${pageContext.request.contextPath}/register">Đăng ký</a>
                </c:otherwise>
            </c:choose>
        </div>
    </nav>

    <main class="container">
        <sitemesh:write property="body"/>
    </main>

    <footer>© 2026 ShoppingSpringBootJSP</footer>
</body>
</html>