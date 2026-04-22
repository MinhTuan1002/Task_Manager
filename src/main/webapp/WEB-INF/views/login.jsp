<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Quan Ly Cong Viec</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body style="background-color: #f4f6f9; margin-top: 100px;">
<div class="container d-flex justify-content-center">
    <div class="card p-4 shadow" style="width: 400px;">
        <h4 class="text-center mb-4">ĐĂNG NHẬP</h4>

        <% if(request.getAttribute("loi") != null) { %>
        <div class="alert alert-danger"><%= request.getAttribute("loi") %></div>
        <% } %>

        <form action="login" method="post">
            <div class="mb-3">
                <label>Tài khoản</label>
                <input type="text" name="username" class="form-control" required>
            </div>
            <div class="mb-3">
                <label>Mật khẩu</label>
                <input type="password" name="password" class="form-control" required>
            </div>
            <button type="submit" class="btn btn-primary w-100">Vào Hệ Thống</button>
        </form>
    </div>
</div>
</body>
</html>
