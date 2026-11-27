<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<title><c:choose><c:when test="${empty user.id}">Thêm người dùng</c:when><c:otherwise>Sửa người dùng</c:otherwise></c:choose></title>

<div class="card form-card">
    <h2 class="page-title">
        <c:choose>
            <c:when test="${empty user.id}">＋ Thêm người dùng</c:when>
            <c:otherwise>Sửa người dùng</c:otherwise>
        </c:choose>
    </h2>

    <c:if test="${not empty alert}">
        <div class="alert alert-error"><c:out value="${alert}"/></div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/admin/users/save" accept-charset="UTF-8">
        <c:if test="${not empty user.id}">
            <input type="hidden" name="id" value="${user.id}"/>
        </c:if>

        <div class="field">
            <label for="fullName">Họ và tên *</label>
            <input id="fullName" type="text" name="fullName" maxlength="150"
                   value="<c:out value='${user.fullName}'/>" required autofocus/>
        </div>
        <div class="field">
            <label for="username">Tên đăng nhập *</label>
            <input id="username" type="text" name="username" maxlength="100"
                   value="<c:out value='${user.username}'/>" required/>
        </div>
        <div class="field">
            <label for="email">Email *</label>
            <input id="email" type="email" name="email" maxlength="150"
                   value="<c:out value='${user.email}'/>" required/>
        </div>
        <div class="field">
            <label for="password">Mật khẩu <c:if test="${empty user.id}">*</c:if></label>
            <input id="password" type="password" name="password" minlength="6"
                   <c:if test="${empty user.id}">required</c:if>
                   placeholder="Tối thiểu 6 ký tự"/>
            <c:if test="${not empty user.id}">
                <small>Để trống nếu không muốn đổi mật khẩu.</small>
            </c:if>
        </div>
        <div class="field">
            <label for="roleId">Vai trò</label>
            <select id="roleId" name="roleId">
                <option value="1" ${user.roleId == 1 ? 'selected' : ''}>User</option>
                <option value="2" ${user.roleId == 2 ? 'selected' : ''}>Admin</option>
            </select>
        </div>

        <div class="form-actions">
            <button class="btn" type="submit">💾 Lưu</button>
            <a class="btn btn-gray" href="${pageContext.request.contextPath}/admin/users/searchpaginated">Hủy</a>
        </div>
    </form>
</div>