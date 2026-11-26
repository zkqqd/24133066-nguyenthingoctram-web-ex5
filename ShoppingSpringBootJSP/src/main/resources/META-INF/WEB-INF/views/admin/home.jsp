<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<title>Trang chủ</title>

<h2 class="page-title">Trang quản trị Admin</h2>

<div class="stats">
    <div class="stat">
        <div class="icon">📂</div>
        <h3>Quản lý danh mục</h3>
        <p style="color:#718096; margin-bottom:14px;">Thêm, sửa, xóa và tìm kiếm danh mục sản phẩm.</p>
        <a class="btn btn-sm" href="${pageContext.request.contextPath}/admin/categories/searchpaginated">Truy cập</a>
    </div>
    <div class="stat">
        <div class="icon">🏠</div>
        <h3>Trang chủ cửa hàng</h3>
        <p style="color:#718096; margin-bottom:14px;">Xem giao diện người dùng của cửa hàng.</p>
        <a class="btn btn-sm" href="${pageContext.request.contextPath}/">Truy cập</a>
    </div>
</div>