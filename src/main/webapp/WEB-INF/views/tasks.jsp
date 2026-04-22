<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Danh sach cong viec</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-4">
    <div class="d-flex justify-content-between mb-4 pb-2 border-bottom">
        <h3>Quản lý Task của: ${sessionScope.user_login.fullName}</h3>
        <a href="logout" class="btn btn-danger">Đăng xuất</a>
    </div>

    <div class="row">
        <div class="col-md-4">
            <div class="card">
                <div class="card-header bg-primary text-white">Thêm việc mới</div>
                <div class="card-body">
                    <form action="tasks" method="post">
                        <input type="hidden" name="action" value="add">
                        Nhiệm vụ: <input type="text" name="title" class="form-control mb-2" required>
                        Ghi chú: <textarea name="description" class="form-control mb-2"></textarea>
                        Hạn nộp: <input type="date" name="dueDate" class="form-control mb-3" required>
                        <button type="submit" class="btn btn-success w-100">Thêm</button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-8">
            <table class="table table-bordered table-striped">
                <thead class="table-dark">
                <tr>
                    <th>Tên việc</th>
                    <th>Mô tả</th>
                    <th>Hạn chót</th>
                    <th>Trạng thái</th>
                    <th>Hành động</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${danhSach}" var="t">
                    <tr>
                        <td><b>${t.title}</b></td>
                        <td>${t.description}</td>
                        <td>${t.dueDate}</td>
                        <td>
                            <c:if test="${t.status == 'TODO'}"><span class="badge bg-warning text-dark">Đang chờ</span></c:if>
                            <c:if test="${t.status == 'DONE'}"><span class="badge bg-success">Hoàn thành</span></c:if>
                        </td>
                        <td>
                            <div class="d-flex gap-2">
                                <c:if test="${t.status == 'TODO'}">
                                    <form action="tasks" method="post">
                                        <input type="hidden" name="action" value="done">
                                        <input type="hidden" name="idTask" value="${t.id}">
                                        <button type="submit" class="btn btn-sm btn-info">Xong</button>
                                    </form>
                                </c:if>
                                <form action="tasks" method="post">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="idTask" value="${t.id}">
                                    <button type="submit" class="btn btn-sm btn-danger">Xóa</button>
                                </form>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
