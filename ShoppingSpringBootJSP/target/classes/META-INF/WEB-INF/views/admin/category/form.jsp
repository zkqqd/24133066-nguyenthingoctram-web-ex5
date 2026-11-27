<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<title><c:choose><c:when test="${empty category.id}">Thêm danh mục</c:when><c:otherwise>Sửa danh mục</c:otherwise></c:choose></title>

<div class="card form-card">
    <h2 class="page-title">
        <c:choose>
            <c:when test="${empty category.id}">＋ Thêm danh mục</c:when>
            <c:otherwise>Sửa danh mục</c:otherwise>
        </c:choose>
    </h2>

    <c:if test="${not empty alert}">
        <div class="alert alert-error"><c:out value="${alert}"/></div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/admin/categories/save" accept-charset="UTF-8">
        <c:if test="${not empty category.id}">
            <input type="hidden" name="id" value="${category.id}"/>
        </c:if>

        <div class="field">
            <label for="name">Tên danh mục *</label>
            <input id="name" type="text" name="name" maxlength="255"
                   value="<c:out value='${category.name}'/>" required autofocus/>
        </div>
        <div class="field">
            <label for="images">Hình ảnh (URL)</label>
            <input id="images" type="text" name="images" maxlength="500"
                   value="<c:out value='${category.images}'/>" placeholder="https://..."/>
        </div>
        <div class="field">
            <label for="status">Trạng thái</label>
            <select id="status" name="status">
                <option value="1" ${category.status == 1 ? 'selected' : ''}>Hoạt động</option>
                <option value="0" ${category.status == 0 ? 'selected' : ''}>Ngừng</option>
            </select>
        </div>

        <div class="form-actions">
            <button class="btn" type="submit">Lưu</button>
            <a class="btn btn-gray" href="${pageContext.request.contextPath}/admin/categories/searchpaginated">Hủy</a>
        </div>
    </form>
</div>