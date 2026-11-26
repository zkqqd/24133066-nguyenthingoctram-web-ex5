<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<title>Danh sách Category</title>

<a href="/admin/categories/add">Add category</a>

<c:if test="${message != null}">
    <i>${message}</i>
</c:if>

<form action="/admin/categories/searchpaginated">
    <input type="text" name="name" id="name" value="${name}" placeholder="Nhập từ khóa để tìm" />
    <button type="submit">Search</button>
</form>

<c:if test="${!categoryPage.hasContent()}">
    <p>No Category</p>
</c:if>

<c:if test="${categoryPage.hasContent()}">
    <table border="1" cellpadding="6" cellspacing="0">
        <tr>
            <th>STT</th>
            <th>Images</th>
            <th>Category name</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
        <c:forEach items="${categoryPage.content}" var="cate" varStatus="STT">
            <tr>
                <td>${STT.index + 1}</td>
                <td>${cate.images}</td>
                <td>${cate.name}</td>
                <td>${cate.status}</td>
                <td>
                    <a href="/admin/categories/edit/${cate.id}">Sửa</a> |
                    <a href="/admin/categories/delete/${cate.id}">Xóa</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</c:if>

<form action="/admin/categories/searchpaginated">
    <input type="hidden" name="name" value="${name}" />
    Page size:
    <select name="size" id="size" onchange="this.form.submit()">
        <option ${categoryPage.size == 3 ? 'selected' : ''} value="3">3</option>
        <option ${categoryPage.size == 5 ? 'selected' : ''} value="5">5</option>
        <option ${categoryPage.size == 10 ? 'selected' : ''} value="10">10</option>
        <option ${categoryPage.size == 15 ? 'selected' : ''} value="15">15</option>
        <option ${categoryPage.size == 20 ? 'selected' : ''} value="20">20</option>
    </select>
</form>

<c:if test="${categoryPage.totalPages > 0}">
    <ul style="display:flex; list-style:none; gap:8px; padding:0;">
        <c:forEach items="${pageNumbers}" var="pageNumber">
            <c:if test="${categoryPage.totalPages > 1}">
                <li class="${pageNumber == categoryPage.number + 1 ? 'page-item active' : 'page-item'}">
                    <a href="<c:url value='/admin/categories/searchpaginated?name=${name}&size=${categoryPage.size}&page=${pageNumber}'/>">
                        ${pageNumber}
                    </a>
                </li>
            </c:if>
        </c:forEach>
    </ul>
</c:if>