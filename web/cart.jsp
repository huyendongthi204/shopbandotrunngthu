<%@ page import="java.util.*, Model.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    User user = (User) session.getAttribute("user");
    List<CartItem> cartItems = (List<CartItem>) session.getAttribute("cart");
    double total = 0;
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giỏ hàng - TTKT Store</title>
    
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
        
        .cart-container {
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
        }
        
        .cart-card {
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        
        .cart-item {
            display: flex;
            align-items: center;
            padding: 20px;
            background: #fffaf5;
            border-radius: 15px;
            margin-bottom: 15px;
            transition: all 0.3s ease;
        }
        
        .cart-item:hover {
            transform: translateX(5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .cart-item img {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border-radius: 15px;
            margin-right: 20px;
        }
        
        .item-info {
            flex: 1;
        }
        
        .item-name {
            font-weight: 600;
            color: #333;
            font-size: 1.2rem;
            margin-bottom: 8px;
        }
        
        .item-price {
            color: #d63384;
            font-weight: 600;
            font-size: 1.1rem;
        }
        
        .quantity-controls {
            display: flex;
            align-items: center;
            gap: 10px;
            margin: 15px 0;
        }
        
        .qty-btn {
            width: 35px;
            height: 35px;
            border: 2px solid #d63384;
            background: white;
            color: #d63384;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .qty-btn:hover {
            background: #d63384;
            color: white;
        }
        
        .qty-input {
            width: 60px;
            text-align: center;
            border: 2px solid #ffe6e6;
            border-radius: 8px;
            padding: 5px;
            font-weight: 600;
        }
        
        .btn-remove {
            background: #dc3545;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .btn-remove:hover {
            background: #c82333;
            transform: scale(1.05);
        }
        
        .cart-summary {
            background: linear-gradient(135deg, #fff 0%, #fffaf5 100%);
            border-radius: 20px;
            padding: 30px;
            position: sticky;
            top: 20px;
        }
        
        .summary-row {
            display: flex;
            justify-content: space-between;
            padding: 15px 0;
            border-bottom: 1px solid #ffe6e6;
            font-size: 1.1rem;
        }
        
        .summary-row:last-child {
            border-bottom: none;
            padding-top: 20px;
            margin-top: 10px;
            border-top: 3px solid #d63384;
        }
        
        .summary-total {
            font-size: 1.8rem;
            font-weight: 700;
            color: #d63384;
        }
        
        .btn-checkout {
            background: linear-gradient(135deg, #d63384 0%, #ff6b9d 100%);
            color: white;
            border: none;
            padding: 18px;
            border-radius: 15px;
            font-weight: 600;
            font-size: 1.2rem;
            width: 100%;
            margin-top: 20px;
            cursor: pointer;
            transition: all 0.3s;
            box-shadow: 0 8px 25px rgba(214,51,132,0.3);
        }
        
        .btn-checkout:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 35px rgba(214,51,132,0.4);
        }
        
        .btn-continue {
            background: white;
            color: #d63384;
            border: 2px solid #d63384;
            padding: 15px 40px;
            border-radius: 12px;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s;
        }
        
        .btn-continue:hover {
            background: #d63384;
            color: white;
            transform: translateX(-5px);
        }
        
        .empty-cart {
            text-align: center;
            padding: 80px 20px;
        }
        
        .empty-cart i {
            font-size: 6rem;
            color: #dee2e6;
            margin-bottom: 20px;
        }
        
        .empty-cart h3 {
            color: #6c757d;
            margin-bottom: 30px;
        }
    </style>
</head>
<body>
    <div class="container cart-container">
        <!-- Header -->
        <div class="page-header">
            <h1><i class="bi bi-cart-fill"></i> Giỏ hàng của bạn</h1>
            <a href="ProductServlet" class="btn-continue">
                <i class="bi bi-arrow-left"></i> Tiếp tục mua sắm
            </a>
        </div>
        
        <% if (cartItems == null || cartItems.isEmpty()) { %>
            <!-- Giỏ hàng trống -->
            <div class="cart-card">
                <div class="empty-cart">
                    <i class="bi bi-cart-x"></i>
                    <h3>Giỏ hàng của bạn đang trống</h3>
                    <p class="text-muted mb-4">Hãy khám phá các sản phẩm tuyệt vời của chúng tôi!</p>
                    <a href="ProductServlet" class="btn btn-danger btn-lg">
                        <i class="bi bi-shop"></i> Mua sắm ngay
                    </a>
                </div>
            </div>
        <% } else { %>
            <div class="row">
                <!-- Cột trái: Danh sách sản phẩm -->
                <div class="col-lg-8">
                    <div class="cart-card">
                        <h4 class="mb-4">
                            <i class="bi bi-bag-check"></i> Sản phẩm trong giỏ 
                            <span class="badge bg-danger"><%= cartItems.size() %></span>
                        </h4>
                        
                        <% for (CartItem item : cartItems) { 
                            Product p = item.getProduct();
                            int qty = item.getQuantity();
                            double itemTotal = item.getTotal();
                            total += itemTotal;
                        %>
                        <div class="cart-item">
                            <img src="<%= p.getImageUrl() %>" alt="<%= p.getName() %>">
                            
                            <div class="item-info">
                                <div class="item-name"><%= p.getName() %></div>
                                <div class="item-price"><%= String.format("%,.0f", p.getPrice()) %>₫</div>
                                
                                <!-- Nút điều chỉnh số lượng -->
                                <div class="quantity-controls">
                                    <button class="qty-btn btn-decrease" data-id="<%= p.getId() %>">−</button>
                                    <input type="text" class="qty-input" value="<%= qty %>" readonly data-id="<%= p.getId() %>">
                                    <button class="qty-btn btn-increase" data-id="<%= p.getId() %>">+</button>
                                </div>
                                
                                <div>
                                    <strong>Thành tiền:</strong> 
                                    <span class="text-danger fw-bold item-total">
                                        <%= String.format("%,.0f", itemTotal) %>₫
                                    </span>
                                </div>
                            </div>
                            
                            <!-- Nút xóa -->
                            <button class="btn-remove" data-id="<%= p.getId() %>">
                                <i class="bi bi-trash"></i> Xóa
                            </button>
                        </div>
                        <% } %>
                    </div>
                </div>
                
                <!-- Cột phải: Tóm tắt đơn hàng -->
                <div class="col-lg-4">
                    <div class="cart-summary">
                        <h4 class="mb-4"><i class="bi bi-receipt"></i> Tóm tắt đơn hàng</h4>
                        
                        <div class="summary-row">
                            <span>Tạm tính:</span>
                            <span id="subtotal"><%= String.format("%,.0f", total) %>₫</span>
                        </div>
                        
                        <div class="summary-row">
                            <span>Phí vận chuyển:</span>
                            <span class="text-success">Miễn phí</span>
                        </div>
                        
                        <div class="summary-row">
                            <span>Giảm giá:</span>
                            <span class="text-danger">-0₫</span>
                        </div>
                        
                        <div class="summary-row">
                            <span class="summary-total">Tổng cộng:</span>
                            <span class="summary-total" id="grandTotal"><%= String.format("%,.0f", total) %>₫</span>
                        </div>
                        
                        <button class="btn-checkout" onclick="window.location.href='checkout.jsp'">
                            <i class="bi bi-credit-card"></i> Thanh toán
                        </button>
                        
                        <div class="text-center mt-3" style="font-size: 0.9rem; color: #666;">
                            <i class="bi bi-shield-check"></i> Thanh toán an toàn và bảo mật
                        </div>
                    </div>
                </div>
            </div>
        <% } %>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Tăng số lượng
        document.querySelectorAll('.btn-increase').forEach(btn => {
            btn.addEventListener('click', function() {
                updateQuantity(this.dataset.id, 'increase', this);
            });
        });
        
        // Giảm số lượng
        document.querySelectorAll('.btn-decrease').forEach(btn => {
            btn.addEventListener('click', function() {
                updateQuantity(this.dataset.id, 'decrease', this);
            });
        });
        
        // Xóa sản phẩm
        document.querySelectorAll('.btn-remove').forEach(btn => {
            btn.addEventListener('click', function() {
                if (confirm('Bạn có chắc muốn xóa sản phẩm này?')) {
                    removeItem(this.dataset.id, this);
                }
            });
        });
        
        function updateQuantity(productId, action, btn) {
            fetch('UpdateCartQuantityServlet', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'productId=' + productId + '&action=' + action
            })
            .then(res => res.json())
            .then(data => {
                if (data.success) {
                    if (data.quantity > 0) {
                        // Cập nhật số lượng
                        const input = btn.closest('.quantity-controls').querySelector('.qty-input');
                        input.value = data.quantity;
                        
                        // Cập nhật thành tiền
                        const itemTotalEl = btn.closest('.cart-item').querySelector('.item-total');
                        itemTotalEl.textContent = formatCurrency(data.itemTotal);
                        
                        // Cập nhật tổng
                        updateTotal(data.cartTotal);
                    } else {
                        // Xóa sản phẩm nếu số lượng = 0
                        btn.closest('.cart-item').remove();
                        updateTotal(data.cartTotal);
                        checkEmptyCart();
                    }
                }
            })
            .catch(error => console.error('Lỗi:', error));
        }
        
        function removeItem(productId, btn) {
            fetch('RemoveFromCartServlet', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'productId=' + productId
            })
            .then(res => res.text())
            .then(data => {
                btn.closest('.cart-item').remove();
                location.reload(); // Reload để cập nhật tổng
            })
            .catch(error => console.error('Lỗi:', error));
        }
        
        function updateTotal(total) {
            document.getElementById('subtotal').textContent = formatCurrency(total);
            document.getElementById('grandTotal').textContent = formatCurrency(total);
        }
        
        function checkEmptyCart() {
            const cartItems = document.querySelectorAll('.cart-item');
            if (cartItems.length === 0) {
                location.reload();
            }
        }
        
        function formatCurrency(value) {
            return new Intl.NumberFormat('vi-VN').format(value) + '₫';
        }
    </script>
</body>
</html>