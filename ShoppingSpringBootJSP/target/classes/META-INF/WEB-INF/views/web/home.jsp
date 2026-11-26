<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<title>Trang chủ</title>

<section class="hero">
    <h2>Chào mừng đến với ShoppingSpringBootJSP</h2>
    <p>Mua sắm dễ dàng, nhanh chóng và an toàn ngay hôm nay.</p>
    <a class="btn" href="${pageContext.request.contextPath}/admin/categories/searchpaginated">Xem danh mục</a>
</section>

<section class="features">
    <div class="feature">
        <div class="icon">🚚</div>
        <h3>Giao hàng nhanh</h3>
        <p>Nhận hàng tận nơi trong thời gian ngắn.</p>
    </div>
    <div class="feature">
        <div class="icon">💳</div>
        <h3>Thanh toán an toàn</h3>
        <p>Bảo mật thông tin tuyệt đối.</p>
    </div>
    <div class="feature">
        <div class="icon">🎁</div>
        <h3>Ưu đãi hấp dẫn</h3>
        <p>Nhiều chương trình khuyến mãi mỗi ngày.</p>
    </div>
</section>