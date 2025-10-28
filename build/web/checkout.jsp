<%@page import="Model.User"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List"%>
<%@ page import="Model.CartItem"%>
<%@ page import="Model.Product"%>
<%
    // ❌ XÓA ĐOẠN NÀY:
    // List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
    // if(cart == null || cart.isEmpty()){
    //     response.sendRedirect("ProductServlet");
    //     return;
    // }

    // ✅ THAY BẰNG:
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
    if(cart == null || cart.isEmpty()){
        response.sendRedirect("ProductServlet");
        return;
    }
    
    double total = 0;
%>


<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh toán - TTKT Store</title>
    
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;500;600;700&family=Montserrat:wght@500;600;700&display=swap" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Quicksand', sans-serif;
            background: linear-gradient(135deg, #fffaf5 0%, #ffe6e6 100%);
            min-height: 100vh;
            padding: 40px 0;
        }
        
        .checkout-container {
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .page-header {
            text-align: center;
            margin-bottom: 40px;
        }
        
        .page-header h1 {
            font-family: 'Montserrat', sans-serif;
            color: #d63384;
            font-weight: 700;
            font-size: 2.5rem;
            margin-bottom: 10px;
        }
        
        .page-header p {
            color: #666;
            font-size: 1.1rem;
        }
        
        .checkout-card {
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        
        .section-title {
            font-family: 'Montserrat', sans-serif;
            font-weight: 600;
            color: #333;
            font-size: 1.4rem;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 3px solid #ffe6e6;
        }
        
        .cart-item {
            display: flex;
            align-items: center;
            padding: 20px;
            background: #fffaf5;
            border-radius: 15px;
            margin-bottom: 15px;
            transition: transform 0.3s ease;
        }
        
        .cart-item:hover {
            transform: translateX(5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .cart-item img {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 10px;
            margin-right: 20px;
        }
        
        .item-info {
            flex: 1;
        }
        
        .item-name {
            font-weight: 600;
            color: #333;
            font-size: 1.1rem;
            margin-bottom: 5px;
        }
        
        .item-price {
            color: #d63384;
            font-weight: 600;
        }
        
        .item-quantity {
            color: #666;
            font-size: 0.95rem;
        }
        
        .form-control, .form-select {
            border: 2px solid #ffe6e6;
            border-radius: 10px;
            padding: 12px 15px;
            transition: all 0.3s;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: #d63384;
            box-shadow: 0 0 0 0.2rem rgba(214,51,132,0.15);
        }
        
        .form-label {
            font-weight: 600;
            color: #555;
            margin-bottom: 8px;
        }
        
        .order-summary {
            background: linear-gradient(135deg, #fff 0%, #fffaf5 100%);
            border-radius: 15px;
            padding: 25px;
            position: sticky;
            top: 20px;
        }
        
        .summary-row {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #ffe6e6;
        }
        
        .summary-row:last-child {
            border-bottom: none;
            padding-top: 20px;
            margin-top: 10px;
            border-top: 2px solid #d63384;
        }
        
        .summary-total {
            font-size: 1.5rem;
            font-weight: 700;
            color: #d63384;
        }
        
        .btn-checkout {
            background: linear-gradient(135deg, #d63384 0%, #ff6b9d 100%);
            color: white;
            border: none;
            padding: 15px;
            border-radius: 15px;
            font-weight: 600;
            font-size: 1.1rem;
            width: 100%;
            margin-top: 20px;
            transition: all 0.3s;
            box-shadow: 0 5px 15px rgba(214,51,132,0.3);
        }
        
        .btn-checkout:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(214,51,132,0.4);
        }
        
        .btn-back {
            background: white;
            color: #d63384;
            border: 2px solid #d63384;
            padding: 12px 30px;
            border-radius: 10px;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s;
        }
        
        .btn-back:hover {
            background: #d63384;
            color: white;
            transform: translateX(-5px);
        }
        
        .payment-option {
            border: 2px solid #ffe6e6;
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 10px;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .payment-option:hover {
            border-color: #d63384;
            background: #fffaf5;
        }
        
        .payment-option input[type="radio"] {
            margin-right: 10px;
        }
        
        .payment-option label {
            cursor: pointer;
            margin: 0;
            font-weight: 500;
        }
        
        .badge-item-count {
            background: #d63384;
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <div class="container checkout-container">
        <!-- Header -->
        <div class="page-header">
            <h1><i class="bi bi-bag-check"></i> Thanh toán đơn hàng</h1>
            <p>Vui lòng kiểm tra thông tin và hoàn tất đơn hàng</p>
            <a href="ProductServlet" class="btn-back">
                <i class="bi bi-arrow-left"></i> Tiếp tục mua sắm
            </a>
        </div>
        
        <form action="CheckoutServlet" method="post">
            <div class="row">
                <!-- Cột trái: Thông tin đơn hàng -->
                <div class="col-lg-7">
                    <!-- Danh sách sản phẩm -->
                    <div class="checkout-card">
                        <h3 class="section-title">
                            <i class="bi bi-cart3"></i> Giỏ hàng của bạn 
                            <span class="badge-item-count"><%= cart.size() %> sản phẩm</span>
                        </h3>
                        
                        <%
                            for(CartItem item : cart){
                                Product p = item.getProduct();
                                int qty = item.getQuantity();
                                double itemTotal = item.getTotal();
                                total += itemTotal;
                        %>
                        <div class="cart-item">
                            <img src="<%= p.getImageUrl() %>" alt="<%= p.getName() %>">
                            <div class="item-info">
                                <div class="item-name"><%= p.getName() %></div>
                                <div class="item-price"><%= String.format("%,.0f", p.getPrice()) %>₫ × <%= qty %></div>
                                <div class="item-quantity">Thành tiền: <strong><%= String.format("%,.0f", itemTotal) %>₫</strong></div>
                            </div>
                        </div>
                        <% } %>
                    </div>
                    
                    <!-- Thông tin người nhận -->
                    <div class="checkout-card">
                        <h3 class="section-title">
                            <i class="bi bi-person-circle"></i> Thông tin người nhận
                        </h3>
                        
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Họ và tên *</label>
                                <input type="text" class="form-control" name="customerName" required 
                                       placeholder="Nguyễn Văn A">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Số điện thoại *</label>
                                <input type="tel" class="form-control" name="phoneNumber" required 
                                       placeholder="0987654321">
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" class="form-control" name="email" 
                                   placeholder="example@gmail.com">
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Địa chỉ giao hàng *</label>
                            <input type="text" class="form-control" name="address" required 
                                   placeholder="Số nhà, tên đường">
                        </div>
                        
                        <div class="row">
                            <div class="col-md-4 mb-3">
                                <label class="form-label">Tỉnh/Thành phố *</label>
                                <select class="form-select" name="city" required>
                                    <option value="">Chọn</option>
                                    <option value="Hà Nội">Hà Nội</option>
                                    <option value="TP. Hồ Chí Minh">TP. Hồ Chí Minh</option>
                                    <option value="Đà Nẵng">Đà Nẵng</option>
                                    <option value="Hải Phòng">Hải Phòng</option>
                                    <option value="Cần Thơ">Cần Thơ</option>
                                </select>
                            </div>
                            <div class="col-md-4 mb-3">
                                <label class="form-label">Quận/Huyện *</label>
                                <input type="text" class="form-control" name="district" required>
                            </div>
                            <div class="col-md-4 mb-3">
                                <label class="form-label">Phường/Xã *</label>
                                <input type="text" class="form-control" name="ward" required>
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Ghi chú đơn hàng</label>
                            <textarea class="form-control" name="note" rows="3" 
                                      placeholder="Ghi chú về đơn hàng, ví dụ: thời gian hay chỉ dẫn địa điểm giao hàng chi tiết hơn"></textarea>
                        </div>
                    </div>
                    
                    <!-- Phương thức thanh toán -->
                    <div class="checkout-card">
                        <h3 class="section-title">
                            <i class="bi bi-credit-card"></i> Phương thức thanh toán
                        </h3>
                        
                        <div class="payment-option">
                            <input type="radio" id="cod" name="paymentMethod" value="COD" checked>
                            <label for="cod">
                                <i class="bi bi-cash-coin"></i> 
                                <strong>Thanh toán khi nhận hàng (COD)</strong>
                                <div style="font-size: 0.9rem; color: #666; margin-left: 28px; margin-top: 5px;">
                                    Thanh toán bằng tiền mặt khi nhận hàng
                                </div>
                            </label>
                        </div>
                        
                        <div class="payment-option">
                            <input type="radio" id="bank" name="paymentMethod" value="BANK">
                            <label for="bank">
                                <i class="bi bi-bank"></i> 
                                <strong>Chuyển khoản ngân hàng</strong>
                                <div style="font-size: 0.9rem; color: #666; margin-left: 28px; margin-top: 5px;">
                                    Chuyển khoản qua ngân hàng (sẽ có hướng dẫn sau khi đặt hàng)
                                </div>
                            </label>
                        </div>
                        
                        <div class="payment-option">
                            <input type="radio" id="momo" name="paymentMethod" value="MOMO">
                            <label for="momo">
                                <i class="bi bi-wallet2"></i> 
                                <strong>Ví MoMo</strong>
                                <div style="font-size: 0.9rem; color: #666; margin-left: 28px; margin-top: 5px;">
                                    Thanh toán qua ví điện tử MoMo
                                </div>
                            </label>
                        </div>
                    </div>
                </div>
                
                <!-- Cột phải: Tóm tắt đơn hàng -->
                <div class="col-lg-5">
                    <div class="checkout-card">
                        <h3 class="section-title">
                            <i class="bi bi-receipt"></i> Tóm tắt đơn hàng
                        </h3>
                        
                        <div class="order-summary">
                            <div class="summary-row">
                                <span>Tạm tính:</span>
                                <span><%= String.format("%,.0f", total) %>₫</span>
                            </div>
                            
                            <div class="summary-row">
                                <span>Phí vận chuyển:</span>
                                <span>30,000₫</span>
                            </div>
                            
                            <div class="summary-row">
                                <span>Giảm giá:</span>
                                <span class="text-success">-0₫</span>
                            </div>
                            
                            <div class="summary-row">
                                <span class="summary-total">Tổng cộng:</span>
                                <span class="summary-total"><%= String.format("%,.0f", total + 30000) %>₫</span>
                            </div>
                            
                            <input type="hidden" name="totalAmount" value="<%= total + 30000 %>">
                            
                            <button type="submit" class="btn-checkout">
                                <i class="bi bi-check-circle"></i> Đặt hàng ngay
                            </button>
                            
                            <div class="text-center mt-3" style="font-size: 0.9rem; color: #666;">
                                <i class="bi bi-shield-check"></i> Thông tin của bạn được bảo mật
                            </div>
                        </div>
                        
                        <!-- Chính sách -->
                        <div class="mt-4" style="font-size: 0.9rem; color: #666; line-height: 1.8;">
                            <h6 style="color: #333; font-weight: 600; margin-bottom: 10px;">
                                <i class="bi bi-info-circle"></i> Chính sách mua hàng:
                            </h6>
                            <ul style="padding-left: 20px;">
                                <li>✓ Miễn phí giao hàng với đơn từ 500,000₫</li>
                                <li>✓ Đổi trả trong vòng 7 ngày</li>
                                <li>✓ Kiểm tra hàng trước khi thanh toán</li>
                                <li>✓ Hỗ trợ 24/7: 0387127741</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </form>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>