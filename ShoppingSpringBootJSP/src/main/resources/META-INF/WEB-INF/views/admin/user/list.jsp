<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<title>Danh sách người dùng</title>

<h2 class="page-title">Quản lý người dùng</h2>

<div class="card">
    <c:if test="${not empty message}">
        <div class="alert alert-success"><c:out value="${message}"/></div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-error"><c:out value="${error}"/></div>
    </c:if>

    <div class="toolbar">
        <form class="search" action="${pageContext.request.contextPath}/admin/users/searchpaginated">
            <input type="text" name="keyword" value="<c:out value='${keyword}'/>"
                   placeholder="Tìm theo tên đăng nhập, họ tên, email" style="min-width:280px"/>
            <button class="btn" type="submit">🔍 Tìm kiếm</button>
            <c:if test="${not empty keyword}">
                <a class="btn btn-gray" href="${pageContext.request.contextPath}/admin/users/searchpaginated">Xóa lọc</a>
            </c:if>
        </form>
        <a class="btn" href="${pageContext.request.contextPath}/admin/users/add">＋ Thêm người dùng</a>
    </div>

    <c:if test="${!userPage.hasContent()}">
        <p class="empty">Không có người dùng nào.</p>
    </c:if>

    <c:if test="${userPage.hasContent()}">
        <table class="table">
            <thead>
                <tr>
                    <th>STT</th>
                    <th>Tên đăng nhập</th>
                    <th>Họ và tên</th>
                    <th>Email</th>
                    <th>Vai trò</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${userPage.content}" var="u" varStatus="STT">
                    <tr>
                        <td>${userPage.number * userPage.size + STT.index + 1}</td>
                        <td><b><c:out value="${u.username}"/></b></td>
                        <td><c:out value="${u.fullName}"/></td>
                        <td><c:out value="${u.email}"/></td>
                        <td>
                            <c:choose>
                                <c:when test="${u.roleId == 2}"><span class="badge badge-admin">Admin</span></c:when>
                                <c:otherwise><span class="badge badge-user">User</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td class="actions">
                            <a class="btn btn-sm" href="${pageContext.request.contextPath}/admin/users/edit/${u.id}">Sửa</a>
                            <c:if test="${u.id != sessionScope.account.id}">
                                <form method="post" action="${pageContext.request.contextPath}/admin/users/delete/${u.id}"
                                      onsubmit="return confirm('Bạn có chắc muốn xóa người dùng này?');">
                                    <button class="btn btn-sm btn-danger" type="submit">Xóa</button>
                                </form>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>

    <form class="size-form" action="${pageContext.request.contextPath}/admin/users/searchpaginated">
        <input type="hidden" name="keyword" value="<c:out value='${keyword}'/>" />
        Số dòng mỗi trang:
        <select name="size" onchange="this.form.submit()">
            <option ${userPage.size == 3 ? 'selected' : ''} value="3">3</option>
            <option ${userPage.size == 5 ? 'selected' : ''} value="5">5</option>
            <option ${userPage.size == 10 ? 'selected' : ''} value="10">10</option>
            <option ${userPage.size == 15 ? 'selected' : ''} value="15">15</option>
            <option ${userPage.size == 20 ? 'selected' : ''} value="20">20</option>
        </select>
        &nbsp;|&nbsp; Tổng: <b>${userPage.totalElements}</b> người dùng
    </form>

    <c:if test="${userPage.totalPages > 1}">
        <ul class="pagination">
            <c:choose>
                <c:when test="${userPage.hasPrevious()}">
                    <li><a href="<c:url value='/admin/users/searchpaginated'>
                        <c:param name='keyword' value='${keyword}'/><c:param name='size' value='${userPage.size}'/>
                        <c:param name='page' value='${userPage.number}'/></c:url>">«</a></li>
                </c:when>
                <c:otherwise><li class="disabled"><span>«</span></li></c:otherwise>
            </c:choose>

            <c:forEach items="${pageNumbers}" var="pageNumber">
                <li class="${pageNumber == userPage.number + 1 ? 'active' : ''}">
                    <a href="<c:url value='/admin/users/searchpaginated'>
                        <c:param name='keyword' value='${keyword}'/><c:param name='size' value='${userPage.size}'/>
                        <c:param name='page' value='${pageNumber}'/></c:url>">${pageNumber}</a>
                </li>
            </c:forEach>

            <c:choose>
                <c:when test="${userPage.hasNext()}">
                    <li><a href="<c:url value='/admin/users/searchpaginated'>
                        <c:param name='keyword' value='${keyword}'/><c:param name='size' value='${userPage.size}'/>
                        <c:param name='page' value='${userPage.number + 2}'/></c:url>">»</a></li>
                </c:when>
                <c:otherwise><li class="disabled"><span>»</span></li></c:otherwise>
            </c:choose>
        </ul>
    </c:if>
</div>