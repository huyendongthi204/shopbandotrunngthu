<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.text.NumberFormat, java.util.Locale" %>
<%@ page import="Model.User" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Integer orderId = (Integer) request.getAttribute("orderId");
    Double totalAmount = (Double) request.getAttribute("totalAmount");
    if (totalAmount == null) totalAmount = 0.0;

    NumberFormat currency = NumberFormat.getCurrencyInstance(new Locale("vi", "VN"));
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đặt hàng thành công</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .success-container {
            max-width: 600px;
            margin: 100px auto;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            padding: 40px;
            text-align: center;
        }
        .success-icon {
            font-size: 60px;
            color: #28a745;
        }
        .order-id {
            font-weight: bold;
            color: #007bff;
        }
        .btn {
            border-radius: 8px;
        }
    </style>
</head>
<body>
    <div class="success-container">
        <div class="success-icon">✅</div>
        <h3>Đặt hàng thành công!</h3>
        <p>Cảm ơn <b><%= user.getFullname() %></b> đã mua sắm tại cửa hàng của chúng tôi 💚</p>

        <p>Mã đơn hàng của bạn là: <span class="order-id">#<%= orderId != null ? orderId : 0 %></span></p>
        <p>Tổng tiền: <b><%= currency.format(totalAmount) %></b></p>

        <hr>
        <p>Bạn có thể xem chi tiết đơn hàng trong <a href="order-history.jsp">Lịch sử đơn hàng</a>.</p>

        <a href="index.jsp" class="btn btn-primary mt-3">⬅️ Quay lại Trang chủ</a>
    </div>
</body>
</html>
