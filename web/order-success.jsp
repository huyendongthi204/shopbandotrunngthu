<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đặt hàng thành công</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f9f9f9;
            text-align: center;
            padding-top: 100px;
        }
        .success-box {
            background-color: #fff;
            border-radius: 12px;
            display: inline-block;
            padding: 40px 60px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        h1 {
            color: #28a745;
        }
        p {
            font-size: 18px;
            margin: 20px 0;
        }
        a {
            display: inline-block;
            margin-top: 20px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 8px;
        }
        a:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>
<div class="success-box">
    <h1>✅ Đặt hàng thành công!</h1>
    <p>Mã đơn hàng của bạn là: <strong><%= request.getParameter("orderId") %></strong></p>
    <p>Cảm ơn bạn đã mua hàng tại <strong>Shop Online</strong>!</p>
    <a href="ProductServlet">Quay lại trang chủ</a>
</div>
</body>
</html>
