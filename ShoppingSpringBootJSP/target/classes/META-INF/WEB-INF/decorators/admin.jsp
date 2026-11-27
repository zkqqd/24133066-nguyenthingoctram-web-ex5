<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin - <sitemesh:write property="title"/></title>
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
        .page-title { font-size: 24px; margin-bottom: 18px; }
        .toolbar { display: flex; flex-wrap: wrap; gap: 12px; align-items: center;
                   justify-content: space-between; margin-bottom: 18px; }
        .search { display: flex; gap: 8px; }
        input[type=text], input[type=email], input[type=password], select {
            padding: 10px 14px; border: 1.5px solid #e2e8f0; border-radius: 8px;
            font-size: 15px; outline: none; background: #fff; }
        input:focus, select:focus { border-color: #667eea; box-shadow: 0 0 0 3px rgba(102,126,234,.2); }
        .btn { display: inline-block; padding: 10px 20px; border: 0; border-radius: 8px; cursor: pointer;
               background: linear-gradient(135deg, #667eea, #764ba2); color: #fff !important;
               font-weight: 600; font-size: 14px; }
        .btn:hover { box-shadow: 0 6px 16px rgba(102,126,234,.4); }
        .btn-sm { padding: 6px 12px; font-size: 13px; }
        .btn-danger { background: linear-gradient(135deg, #f56565, #c53030); }
        .btn-gray { background: #e2e8f0; color: #4a5568 !important; }
        .alert { padding: 10px 14px; border-radius: 8px; margin-bottom: 16px; font-size: 14px; }
        .alert-success { background: #e6fffa; color: #0f766e; border: 1px solid #99f6e4; }
        .alert-error { background: #fff5f5; color: #c53030; border: 1px solid #feb2b2; }
        table.table { width: 100%; border-collapse: collapse; }
        .table th { background: #f7f8fc; text-align: left; padding: 12px 14px; font-size: 13px;
                    text-transform: uppercase; letter-spacing: .5px; color: #718096; }
        .table td { padding: 12px 14px; border-top: 1px solid #edf2f7; vertical-align: middle; }
        .table tr:hover td { background: #fafbff; }
        .actions { white-space: nowrap; }
        .actions form { display: inline; }
        .badge { padding: 4px 10px; border-radius: 20px; font-size: 12px; font-weight: 600; }
        .badge-on { background: #c6f6d5; color: #276749; }
        .badge-off { background: #fed7d7; color: #9b2c2c; }
        .badge-admin { background: #e9d8fd; color: #553c9a; }
        .badge-user { background: #bee3f8; color: #2a4365; }
        .thumb { width: 44px; height: 44px; object-fit: cover; border-radius: 8px; border: 1px solid #e2e8f0; }
        .empty { text-align: center; color: #718096; padding: 30px 0; }
        .size-form { margin-top: 18px; color: #718096; font-size: 14px; }
        .pagination { display: flex; flex-wrap: wrap; list-style: none; gap: 6px; margin-top: 18px; }
        .pagination a, .pagination span { display: block; padding: 8px 14px; border-radius: 8px;
                                          border: 1.5px solid #e2e8f0; color: #4a5568; }
        .pagination .active a { background: linear-gradient(135deg, #667eea, #764ba2); color: #fff; border-color: transparent; }
        .pagination .disabled span { opacity: .5; }
        .form-card { max-width: 560px; margin: 0 auto; }
        .field { margin-bottom: 16px; }
        .field label { display: block; font-size: 14px; font-weight: 600; color: #4a5568; margin-bottom: 6px; }
        .field input, .field select { width: 100%; }
        .field small { color: #718096; font-size: 12px; }
        .form-actions { display: flex; gap: 10px; margin-top: 22px; }
        .stats { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 20px; }
        .stat { background: #fff; border-radius: 14px; padding: 24px; box-shadow: 0 8px 22px rgba(0,0,0,.07); }
        .stat .icon { font-size: 32px; }
        .stat h3 { margin: 8px 0 4px; }
        footer { text-align: center; padding: 18px; color: #718096; font-size: 14px; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a class="brand" href="${pageContext.request.contextPath}/admin/home">⚙️ ADMIN PANEL</a>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/">Về trang chủ</a>
            <a href="${pageContext.request.contextPath}/admin/categories/searchpaginated">Quản lý danh mục</a>
            <a href="${pageContext.request.contextPath}/admin/users/searchpaginated">Quản lý người dùng</a>
            <c:if test="${not empty sessionScope.account}">
                <span><c:out value="${sessionScope.account.fullName}"/></span>
                <a class="btn-outline" href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
            </c:if>
        </div>
    </nav>

    <main class="container">
        <sitemesh:write property="body"/>
    </main>

    <footer>© 2026 ShoppingSpringBootJSP - Admin</footer>
</body>
</html>