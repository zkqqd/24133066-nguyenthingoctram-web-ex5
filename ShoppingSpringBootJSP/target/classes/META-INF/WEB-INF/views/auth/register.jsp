<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Đăng ký tài khoản</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            min-height: 100vh;
            display: flex; align-items: center; justify-content: center;
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 20px;
        }
        .card {
            width: 100%; max-width: 440px;
            background: #fff; border-radius: 16px;
            padding: 36px 32px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, .25);
        }
        .logo { text-align: center; font-size: 42px; margin-bottom: 6px; }
        h2 { text-align: center; color: #2d3748; margin-bottom: 4px; }
        .sub { text-align: center; color: #718096; font-size: 14px; margin-bottom: 24px; }
        .alert { padding: 10px 14px; border-radius: 8px; font-size: 14px; margin-bottom: 16px; }
        .alert-error { background: #fff5f5; color: #c53030; border: 1px solid #feb2b2; }
        .field { margin-bottom: 16px; }
        label { display: block; font-size: 14px; font-weight: 600; color: #4a5568; margin-bottom: 6px; }
        input {
            width: 100%; padding: 12px 14px;
            border: 1.5px solid #e2e8f0; border-radius: 8px;
            font-size: 15px; outline: none; transition: .2s;
        }
        input:focus { border-color: #667eea; box-shadow: 0 0 0 3px rgba(102, 126, 234, .2); }
        button {
            width: 100%; padding: 12px; border: 0; border-radius: 8px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff; font-size: 16px; font-weight: 600; cursor: pointer;
            transition: transform .15s, box-shadow .15s;
        }
        button:hover { transform: translateY(-1px); box-shadow: 0 8px 18px rgba(102, 126, 234, .45); }
        .footer { text-align: center; margin-top: 20px; font-size: 14px; color: #718096; }
        .footer a { color: #667eea; font-weight: 600; text-decoration: none; }
        .footer a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="card">
        <div class="logo">📝</div>
        <h2>Đăng ký tài khoản</h2>
        <p class="sub">Tạo tài khoản để bắt đầu mua sắm</p>

        <c:if test="${not empty alert}">
            <div class="alert alert-error"><c:out value="${alert}"/></div>
        </c:if>

        <form action="${pageContext.request.contextPath}/register" method="post" accept-charset="UTF-8">
            <div class="field">
                <label for="fullName">Họ và tên</label>
                <input id="fullName" type="text" name="fullName" maxlength="150"
                       value="<c:out value='${user.fullName}'/>" placeholder="Nguyễn Văn A" required autofocus/>
            </div>
            <div class="field">
                <label for="username">Tên đăng nhập</label>
                <input id="username" type="text" name="username" maxlength="100"
                       value="<c:out value='${user.username}'/>" placeholder="Nhập tên đăng nhập" required/>
            </div>
            <div class="field">
                <label for="email">Email</label>
                <input id="email" type="email" name="email" maxlength="150"
                       value="<c:out value='${user.email}'/>" placeholder="email@example.com" required/>
            </div>
            <div class="field">
                <label for="password">Mật khẩu</label>
                <input id="password" type="password" name="password" minlength="6"
                       placeholder="Tối thiểu 6 ký tự" required/>
            </div>
            <button type="submit">Đăng ký</button>
        </form>

        <p class="footer">Đã có tài khoản?
            <a href="${pageContext.request.contextPath}/login">Đăng nhập</a>
        </p>
    </div>
</body>
</html>