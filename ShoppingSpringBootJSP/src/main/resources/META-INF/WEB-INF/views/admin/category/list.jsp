<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<title>Danh sách danh mục</title>

<h2 class="page-title">Quản lý danh mục</h2>

<div class="card">
    <c:if test="${not empty message}">
        <div class="alert alert-success"><c:out value="${message}"/></div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-error"><c:out value="${error}"/></div>
    </c:if>

    <div class="toolbar">
        <form class="search" action="${pageContext.request.contextPath}/admin/categories/searchpaginated">
            <input type="text" name="name" value="<c:out value='${name}'/>" placeholder="Nhập tên danh mục để tìm" />
            <button class="btn" type="submit">🔍 Tìm kiếm</button>
            <c:if test="${not empty name}">
                <a class="btn btn-gray" href="${pageContext.request.contextPath}/admin/categories/searchpaginated">Xóa lọc</a>
            </c:if>
        </form>
        <a class="btn" href="${pageContext.request.contextPath}/admin/categories/add">＋ Thêm danh mục</a>
    </div>

    <c:if test="${!categoryPage.hasContent()}">
        <p class="empty">Không có danh mục nào.</p>
    </c:if>

    <c:if test="${categoryPage.hasContent()}">
        <table class="table">
            <thead>
                <tr>
                    <th>STT</th>
                    <th>Hình ảnh</th>
                    <th>Tên danh mục</th>
                    <th>Trạng thái</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${categoryPage.content}" var="cate" varStatus="STT">
                    <tr>
                        <td>${categoryPage.number * categoryPage.size + STT.index + 1}</td>
                        <td>
                            <c:if test="${not empty cate.images}">
                                <img class="thumb" src="<c:out value='${cate.images}'/>" alt=""
                                     onerror="this.style.display='none'"/>
                            </c:if>
                        </td>
                        <td><b><c:out value="${cate.name}"/></b></td>
                        <td>
                            <c:choose>
                                <c:when test="${cate.status == 1}"><span class="badge badge-on">Hoạt động</span></c:when>
                                <c:otherwise><span class="badge badge-off">Ngừng</span></c:otherwise>
                            </c:choose>
                        </td>
                        <td class="actions">
                            <a class="btn btn-sm" href="${pageContext.request.contextPath}/admin/categories/edit/${cate.id}">Sửa</a>
                            <form method="post" action="${pageContext.request.contextPath}/admin/categories/delete/${cate.id}"
                                  onsubmit="return confirm('Bạn có chắc muốn xóa danh mục này?');">
                                <button class="btn btn-sm btn-danger" type="submit">Xóa</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>

    <form class="size-form" action="${pageContext.request.contextPath}/admin/categories/searchpaginated">
        <input type="hidden" name="name" value="<c:out value='${name}'/>" />
        Số dòng mỗi trang:
        <select name="size" onchange="this.form.submit()">
            <option ${categoryPage.size == 3 ? 'selected' : ''} value="3">3</option>
            <option ${categoryPage.size == 5 ? 'selected' : ''} value="5">5</option>
            <option ${categoryPage.size == 10 ? 'selected' : ''} value="10">10</option>
            <option ${categoryPage.size == 15 ? 'selected' : ''} value="15">15</option>
            <option ${categoryPage.size == 20 ? 'selected' : ''} value="20">20</option>
        </select>
        &nbsp;|&nbsp; Tổng: <b>${categoryPage.totalElements}</b> danh mục
    </form>

    <c:if test="${categoryPage.totalPages > 1}">
        <ul class="pagination">
            <c:choose>
                <c:when test="${categoryPage.hasPrevious()}">
                    <li><a href="<c:url value='/admin/categories/searchpaginated'>
                        <c:param name='name' value='${name}'/><c:param name='size' value='${categoryPage.size}'/>
                        <c:param name='page' value='${categoryPage.number}'/></c:url>">«</a></li>
                </c:when>
                <c:otherwise><li class="disabled"><span>«</span></li></c:otherwise>
            </c:choose>

            <c:forEach items="${pageNumbers}" var="pageNumber">
                <li class="${pageNumber == categoryPage.number + 1 ? 'active' : ''}">
                    <a href="<c:url value='/admin/categories/searchpaginated'>
                        <c:param name='name' value='${name}'/><c:param name='size' value='${categoryPage.size}'/>
                        <c:param name='page' value='${pageNumber}'/></c:url>">${pageNumber}</a>
                </li>
            </c:forEach>

            <c:choose>
                <c:when test="${categoryPage.hasNext()}">
                    <li><a href="<c:url value='/admin/categories/searchpaginated'>
                        <c:param name='name' value='${name}'/><c:param name='size' value='${categoryPage.size}'/>
                        <c:param name='page' value='${categoryPage.number + 2}'/></c:url>">»</a></li>
                </c:when>
                <c:otherwise><li class="disabled"><span>»</span></li></c:otherwise>
            </c:choose>
        </ul>
    </c:if>
</div>