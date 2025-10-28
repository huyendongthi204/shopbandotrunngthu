<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="Model.Product" %>
<%@ page import="Model.CartItem" %>
<%@ page import="Model.User" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>KTTH Store - Bánh Trung Thu & Quà Tặng Truyền Thống</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Montserrat:wght@400;500;600&family=Lora:wght@400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <!-- CSS RIÊNG -->
    <link href="css/style.css" rel="stylesheet">
    <style>
.user-popup {
    position: absolute;
    top: 65px; /* Đẩy xuống dưới icon */
    right: -5px;
    background: linear-gradient(135deg, #fff8ee, #fefaf5); /* nền kem nhẹ */
    border: 1px solid rgba(210, 170, 110, 0.3); /* viền vàng nhạt */
    border-radius: 14px;
    box-shadow: 0 6px 25px rgba(160, 120, 70, 0.25);
    padding: 10px 12px;
    display: none;
    z-index: 1000;
    min-width: 140px;
    transition: all 0.25s ease;
}

.user-popup.show {
    display: block;
    animation: fadeIn 0.25s ease;
}

.user-popup a {
    display: flex;
    align-items: center;
    gap: 10px;
    color: #5a3e1b; /* nâu vàng sang trọng */
    text-decoration: none;
    padding: 8px 10px;
    border-radius: 8px;
    font-weight: 500;
    transition: background 0.2s, transform 0.2s;
}

.user-popup a:hover {
    background: #fbe9d0; /* vàng nhạt khi hover */
    transform: translateX(3px);
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(-5px); }
    to { opacity: 1; transform: translateY(0); }
}

</style>
</head>
<body>
    

<%
    User loggedInUser = (User) session.getAttribute("user");
    boolean isLoggedIn = (loggedInUser != null);
    String displayName = isLoggedIn ? loggedInUser.getFullname() : "";
    List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
    int cartSize = (cart != null) ? cart.size() : 0;
%>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-custom">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">KTTH STORE</a>
        
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link-custom" href="#">Trang Chủ</a>
                </li>
                <li class="nav-item dropdown">
                   <div class="dropdown" style="position: relative;">
                    <a class="nav-link-custom dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                      Sản Phẩm
                    </a>
                    <ul class="dropdown-menu">
                      <li><a class="dropdown-item" href="#"><i class="fas fa-moon"></i> Bánh Trung Thu</a></li>
<li><a class="dropdown-item" href="#"><i class="fas fa-gift"></i> Hộp Quà Tết</a></li>
<li><a class="dropdown-item" href="#"><i class="fas fa-box-open"></i> Phụ Kiện</a></li>

                    </ul>
                  </div>

                </li>
                <li class="nav-item">
                    <a class="nav-link-custom" href="#">Giỏ Hàng</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link-custom" href="#">Hộp Quà Tết</a>
                </li>
                <li class="nav-item">
                    <a class="dathangngay" href="#order-section">Đặt Hàng Ngay</a>
                </li>
            </ul>
        </div>
        
        <div class="navbar-icons ms-4">
            <button class="icon-btn" data-bs-toggle="modal" data-bs-target="#notificationModal">
                <i class="bi bi-bell"></i>
                <span class="notification-badge">3</span>
            </button>                
            
            <% if (isLoggedIn) { %>
                <div class="dropdown">
                    <button class="icon-btn dropdown-toggle" type="button" data-bs-toggle="dropdown">
                        <i class="bi bi-person-circle"></i>
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><span class="dropdown-item">Xin chào, <%= displayName %></span></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="#">Thông tin cá nhân</a></li>
                        <li><a class="dropdown-item" href="#">Đơn hàng của tôi</a></li>
                        <li><a class="dropdown-item" href="LogoutServlet">Đăng xuất</a></li>
                    </ul>
                </div>
            <% } else { %>
               <div class="user-menu-container">
  <button class="icon-btn" id="userIconBtn">
    <i class="bi bi-person-circle"></i>
  </button>
            <% } %>
        </div>
    </div>
</nav>

<!-- BANNER -->
<div class="banner-section">
    <img src="images/baner5.png" alt="Banner KTTH Store">
    <div class="banner-overlay">
        <div class="banner-content">
            <h1>Quà Tặng Truyền Thống</h1>
            <p>Mang lại sự ấm áp và ý nghĩa trong từng món quà</p>
            <a href="#products" class="btn-order-now">Khám Phá Ngay</a>
        </div>
    </div>
</div>

<!-- BUSINESS INTRO SECTION 1 -->
<section class="business-intro-section">
    <div class="container">
        <div class="business-intro-content">
            <div class="intro-text">
                <h3>15 Năm Khẳng Định Vị Thế</h3>
                <p>
                    Trong suốt 15 năm qua, bánh Trung Thu KTTH luôn là món quà được các doanh nghiệp hàng đầu tin tưởng lựa chọn để gửi tặng lòng cảm ơn đến khách hàng, đối tác và nhân viên mình trong mỗi mùa Trung Thu.
                </p>
                <p>
                    Sản phẩm của KTTH Store là sự lựa chọn thông thái giúp kết nối chuyên nghiệp và văn hóa Việt Nam, với những đặc trưng tạo dựng nên sự tin tưởng, chất lượng đảm bảo và nâng tầm thương hiệu của khách hàng.
                </p>
            </div>
            
            <div class="frame-container-1">
                <div class="frame-gold-border"></div>
                <img src="images/gioithieu1.jpg" alt="Quà tặng doanh nghiệp" class="frame-img-1">
                <div class="corner-deco"></div>
                <div class="corner-deco "></div>
                <div class="corner-deco "></div>
                <div class="corner-deco "></div>
                
                <div class="frame-ornament-1">
                    <div class="ornament-design-1">
                        <div class="ornament-dots-1">
                            <span></span>
                            <span></span>
                            <span></span>
                            <span></span>
                            <span></span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- BUSINESS INTRO SECTION 2 -->
<section class="intro-alt-section">
    <div class="container">
        <div class="intro-alt-content">
            <div class="frame-container-2">
                <div class="flower-deco flower-top">🪷</div>
                <div class="frame-decorative"></div>
                <img src="images/gioithieu2.jpg" alt="Hộp quà cao cấp" class="frame-img-2">
                
                <div class="frame-ornament-2">
                    <div class="ornament-design-2">
                        <div class="ornament-pattern-2">
                            <span>◈</span>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="intro-alt-text">
                <h3>"Sắc Hoa<br>Thịnh Vượng"</h3>
                <p>
                    Khi hoa nở, thịnh vượng đến. Lấy cảm hứng từ vẻ đẹp của hoa sen thanh khiết, mang đến sự may mắn và thịnh vượng cho mỗi gia đình, doanh nghiệp trong năm mới.
                </p>
                <p>
                    Mỗi hộp quà từ KTTH 2025 không chỉ là món quà mà còn là lời chúc phúc, sự trân trọng và biết ơn. Hãy để chúng tôi đồng hành cùng bạn trong hành trình phát triển và thành công.
                </p>
                <button class="intro-cta-btn">Khám Phá Ngay</button>
            </div>
        </div>
    </div>
</section>

<!-- PHẦN BÁNH TRUNG THU -->
<div class="product-section" id="banh-trung-thu">
    <div class="container">
        <h2 class="section-title">Bánh Trung Thu</h2>
        <p class="section-subtitle">HƯƠNG VỊ TRUYỀN THỐNG VĂN MINH</p>

        <div class="product-grid">
            <div class="product-card">
                <img src="images/banhmochitraxanh.jpg" alt="Bánh Trung Thu Truyền Thống">
                <div class="product-info">
                    <div class="product-name">Bánh Trung Thu Truyền Thống</div>
                    <div class="product-desc">Vị ngon truyền thống</div>
                    <div class="product-price">250.000₫</div>
                </div>
            </div>

            <div class="product-card">
                <img src="images/banhmochitraxanh.jpg" alt="Bánh Mochi Trà Xanh">
                <div class="product-info">
                    <div class="product-name">Bánh Mochi Trà Xanh</div>
                    <div class="product-desc">Vị tươi mới nhất</div>
                    <div class="product-price">280.000₫</div>
                </div>
            </div>

            <div class="product-card">
                <img src="images/banhmochitraxanh.jpg" alt="Bánh Lúa Mạch">
                <div class="product-info">
                    <div class="product-name">Bánh Lúa Mạch Ngon</div>
                    <div class="product-desc">Bổ dưỡng tự nhiên</div>
                    <div class="product-price">270.000₫</div>
                </div>
            </div>

            <div class="product-card">
                <img src="images/banhmochitraxanh.jpg" alt="Bánh Hỗn Hợp">
                <div class="product-info">
                    <div class="product-name">Bánh Hỗn Hợp Đặc Biệt</div>
                    <div class="product-desc">Kết hợp 5 vị tuyệt vời</div>
                    <div class="product-price">320.000₫</div>
                </div>
            </div>
        </div>

        <div class="product-section-wrapper">
            <a href="#" class="view-all-btn">Xem Tất Cả Bánh Trung Thu →</a>
        </div>
    </div>
</div>

<!-- PHẦN BỘ SƯU TẬP HỘP QUÀ -->
<div class="product-section" id="products" style="background: #ffffff;">
    <div class="container">
        <h2 class="section-title">Bộ Sưu Tập Hộp Quà</h2>
        <p class="section-subtitle">THIẾT KẾ SANG TRỌNG & TINH TẾ</p>

        <div class="product-grid">
            <div class="product-card">
                <img src="images/gioithieu1.jpg" alt="Hộp Quà Vàng Kim">
                <div class="product-info">
                    <div class="product-name">Hộp Quà Vàng Kim</div>
                    <div class="product-desc">Lux Edition cao cấp</div>
                    <div class="product-price">450.000₫</div>
                </div>
            </div>

            <div class="product-card">
                <img src="images/gioithieu1.jpg" alt="Hộp Quà Trang Nhã">
                <div class="product-info">
                    <div class="product-name">Hộp Quà Trang Nhã</div>
                    <div class="product-desc">Sang trọng và tinh tế</div>
                    <div class="product-price">380.000₫</div>
                </div>
            </div>

            <div class="product-card">
                <img src="images/gioithieu2.jpg" alt="Hộp Quà Retro">
                <div class="product-info">
                    <div class="product-name">Hộp Quà Retro Vintage</div>
                    <div class="product-desc">Phong cách hoài cổ</div>
                    <div class="product-price">420.000₫</div>
                </div>
            </div>

            <div class="product-card">
                <img src="images/gioithieu2.jpg" alt="Hộp Quà Premium">
                <div class="product-info">
                    <div class="product-name">Hộp Quà Premium</div>
                    <div class="product-desc">Giới hạn phiên bản</div>
                    <div class="product-price">580.000₫</div>
                </div>
            </div>
        </div>

        <div class="product-section-wrapper">
            <a href="#" class="view-all-btn">Xem Tất Cả Hộp Quà →</a>
        </div>
    </div>
</div>

<!-- PHẦN PHỤ KIỆN -->
<div class="product-section" id="phu-kien">
    <div class="container">
        <h2 class="section-title">Phụ Kiện Truyền Thống</h2>
        <p class="section-subtitle">HOÀN THIỆN MỖI MÙA LỄ</p>

        <div class="product-grid">
            <div class="product-card">
                <img src="images/banhmochitraxanh.jpg" alt="Lồng Đèn">
                <div class="product-info">
                    <div class="product-name">Lồng Đèn Trung Thu</div>
                    <div class="product-desc">Lồng đèn sáng màu</div>
                    <div class="product-price">80.000₫</div>
                </div>
            </div>

            <div class="product-card">
                <img src="images/matna.jpg" alt="Mặt Nạ">
                <div class="product-info">
                    <div class="product-name">Mặt Nạ Dân Gian</div>
                    <div class="product-desc">Mặt nạ truyền thống</div>
                    <div class="product-price">50.000₫</div>
                </div>
            </div>

            <div class="product-card">
                <img src="images/canhtien.jpg" alt="Thiệp">
                <div class="product-info">
                    <div class="product-name">Thiệp Trung Thu</div>
                    <div class="product-desc">Thiệp lịch sự trang nhã</div>
                    <div class="product-price">15.000₫</div>
                </div>
            </div>

            <div class="product-card">
                <img src="images/banhmochitraxanh.jpg" alt="Dải Nhàn">
                <div class="product-info">
                    <div class="product-name">Dải Nhàn Đơn Giản</div>
                    <div class="product-desc">Trang trí quà tinh tế</div>
                    <div class="product-price">12.000₫</div>
                </div>
            </div>
        </div>

        <div class="product-section-wrapper">
            <a href="#" class="view-all-btn">Xem Tất Cả Phụ Kiện →</a>
        </div>
    </div>
</div>

<!-- ĐẶT HÀNG NGAY SECTION -->
<div class="order-section" id="order-section">
    <div class="container">
        <h2 class="section-title" style="color: #333; margin-bottom: 40px;">Đặt Hàng Ngay</h2>
        
        <div class="order-container">
            <div class="order-box">
                <h3>Khách Hàng Lẻ</h3>
                <p>Đăng ký tài khoản để nhận được những ưu đãi đặc biệt và theo dõi đơn hàng của bạn.</p>
                
                <form id="registerForm" action="RegisterServlet" method="POST">
                    <div class="form-group">
                        <label for="fullname">Họ và Tên</label>
                        <input type="text" id="fullname" name="fullname" required placeholder="Nhập họ và tên">
                    </div>
                    
                    <div class="form-group">
                        <label for="email">Email</label>
                        <input type="email" id="email" name="email" required placeholder="Nhập email của bạn">
                    </div>
                    
                    <div class="form-group">
                        <label for="phone">Số Điện Thoại</label>
                        <input type="tel" id="phone" name="phone" required placeholder="Nhập số điện thoại">
                    </div>
                    
                    <div class="form-group">
                        <label for="password">Mật Khẩu</label>
                        <input type="password" id="password" name="password" required placeholder="Nhập mật khẩu">
                    </div>
                    
                    <button type="submit" class="form-submit-btn">Đăng Ký Ngay</button>
                </form>
                
                <div style="margin-top: 20px; padding-top: 20px; border-top: 1px solid #ddd; text-align: center;">
                    <p style="margin-bottom: 15px; color: #666;">Đã có tài khoản?</p>
                    <a href="login.jsp" class="btn-order-now" style="display: inline-block;">Đăng Nhập</a>
                </div>
            </div>
            
            <div class="order-box">
                <h3>Khách Hàng Doanh Nghiệp</h3>
                <p>Vui lòng liên hệ trực tiếp với chúng tôi để được tư vấn giải pháp tối ưu cho doanh nghiệp của bạn.</p>
                
                <div class="contact-info">
                    <div class="contact-item">
                        <div class="contact-icon">
                            <i class="bi bi-telephone"></i>
                        </div>
                        <div class="contact-text">
                            <strong>Hotline:</strong>
                            <a href="tel:0387127741">0387 127 741</a>
                        </div>
                    </div>
                    
                    <div class="contact-item">
                        <div class="contact-icon">
                            <i class="bi bi-chat-dots"></i>
                        </div>
                        <div class="contact-text">
                            <strong>Zalo:</strong>
                            <a href="https://zalo.me/0387127741">Chat trên Zalo</a>
                        </div>
                    </div>
                    
                    <div class="contact-item">
                        <div class="contact-icon">
                            <i class="bi bi-envelope"></i>
                        </div>
                        <div class="contact-text">
                            <strong>Email:</strong>
                            <a href="mailto:business@kththstore.com">business@kththstore.com</a>
                        </div>
                    </div>
                    
                    <div class="contact-item">
                        <div class="contact-icon">
                            <i class="bi bi-geo-alt"></i>
                        </div>
                        <div class="contact-text">
                            <strong>Văn Phòng:</strong>
                            <span>Số 123 Đường Nguyễn Huệ, Quận 1, TP.HCM</span>
                        </div>
                    </div>
                </div>
                
                <form id="businessForm" action="ContactBusinessServlet" method="POST">
                    <div class="form-group">
                        <label for="company">Tên Công Ty</label>
                        <input type="text" id="company" name="company" required placeholder="Tên công ty">
                    </div>
                    
                    <div class="form-group">
                        <label for="contact">Người Liên Hệ</label>
                        <input type="text" id="contact" name="contact" required placeholder="Tên người liên hệ">
                    </div>
                    
                    <div class="form-group">
                        <label for="businessPhone">Số Điện Thoại</label>
                        <input type="tel" id="businessPhone" name="businessPhone" required placeholder="Số điện thoại">
                    </div>
                    
                    <div class="form-group">
                        <label for="message">Nội Dung Yêu Cầu</label>
                        <textarea id="message" name="message" required placeholder="Mô tả nhu cầu của doanh nghiệp..."></textarea>
                    </div>
                    
                    <button type="submit" class="form-submit-btn">Gửi Yêu Cầu</button>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- ĐÁNH GIÁ KHÁCH HÀNG SECTION -->
<div class="reviews-section">
    <div class="container">
        <h2 class="section-title">Đánh Giá Từ Khách Hàng</h2>
        <p class="section-subtitle">SỰ TIN TƯỞNG TỪ HÀNG NGHÌN KHÁCH HÀNG HẰNG NĂM</p>
        
        <div class="review-grid">
            <div class="review-card">
                <div class="review-stars">★★★★★</div>
                <div class="review-text">
                    "Sản phẩm bánh Trung Thu của KTTH Store rất ngon và đẹp. Tôi đã đặt hàng nhiều lần và luôn hài lòng với chất lượng."
                </div>
                <div class="review-author">Chị Linh Nguyễn</div>
                <div class="review-role">Khách hàng thân thiết</div>
            </div>
            
            <div class="review-card">
                <div class="review-stars">★★★★★</div>
                <div class="review-text">
                    "Hộp quà tết được thiết kế rất trang nhã và sang trọng. Thích hợp để tặng cho khách hàng và đối tác kinh doanh."
                </div>
                <div class="review-author">Anh Minh Trần</div>
                <div class="review-role">Doanh nhân</div>
            </div>
            
            <div class="review-card">
                <div class="review-stars">★★★★★</div>
                <div class="review-text">
                    "Dịch vụ giao hàng rất nhanh và chu đáo. Tôi rất ấn tượng với cách đóng gói và phục vụ của cửa hàng."
                </div>
                <div class="review-author">Cô Hương Phạm</div>
                <div class="review-role">Khách hàng thân thiết</div>
            </div>
        </div>
    </div>
</div>

<!-- CAM KẾT & TIÊU CHUẨN SECTION -->
<div class="commitment-section">
    <div class="container">
        <h2 class="section-title" style="color: white; margin-bottom: 40px;">Cam Kết của Chúng Tôi</h2>
        
        <div class="commitment-grid">
            <div class="commitment-item">
                <div class="commitment-icon"><i class="bi bi-check-circle"></i></div>
                <div class="commitment-title">Chất Lượng Tuyệt Hảo</div>
                <div class="commitment-text">Chúng tôi cam kết sử dụng nguyên liệu tốt nhất và công nghệ hiện đại.</div>
            </div>
            
            <div class="commitment-item">
                <div class="commitment-icon"><i class="bi bi-shield-check"></i></div>
                <div class="commitment-title">An Toàn & Vệ Sinh</div>
                <div class="commitment-text">Sản phẩm được sản xuất theo tiêu chuẩn vệ sinh thực phẩm quốc tế.</div>
            </div>
            
            <div class="commitment-item">
                <div class="commitment-icon"><i class="bi bi-truck"></i></div>
                <div class="commitment-title">Giao Hàng Nhanh</div>
                <div class="commitment-text">Cam kết giao hàng đúng hẹn, an toàn đến tay khách hàng.</div>
            </div>
            
            <div class="commitment-item">
                <div class="commitment-icon"><i class="bi bi-emoji-smile"></i></div>
                <div class="commitment-title">Hỗ Trợ 24/7</div>
                <div class="commitment-text">Đội ngũ hỗ trợ khách hàng luôn sẵn sàng giúp đỡ bạn.</div>
            </div>
        </div>
    </div>
</div>

<!-- FOOTER -->
<footer class="footer">
    <div class="container">
        <div class="row">
            <div class="col-md-3 footer-col">
                <h5>Về KTTH Store</h5>
                <p>KTTH Store là thương hiệu hàng đầu trong cung cấp các sản phẩm quà tặng truyền thống Việt Nam với chất lượng cao nhất.</p>
                <div class="footer-social">
                    <a href="#" class="social-icon"><i class="bi bi-facebook"></i></a>
                    <a href="#" class="social-icon"><i class="bi bi-instagram"></i></a>
                    <a href="#" class="social-icon"><i class="bi bi-tiktok"></i></a>
                </div>
            </div>
            
            <div class="col-md-3 footer-col">
                <h5>Sản Phẩm</h5>
                <ul>
                    <li><a href="#">Bánh Trung Thu</a></li>
                    <li><a href="#">Hộp Quà Tết</a></li>
                    <li><a href="#">Phụ Kiện</a></li>
                    <li><a href="#">Tất Cả Sản Phẩm</a></li>
                </ul>
            </div>
            
            <div class="col-md-3 footer-col">
                <h5>Thông Tin</h5>
                <ul>
                    <li><a href="#">Về Chúng Tôi</a></li>
                    <li><a href="#">Chính Sách Bảo Mật</a></li>
                    <li><a href="#">Điều Khoản Dịch Vụ</a></li>
                    <li><a href="#">Hướng Dẫn Mua Hàng</a></li>
                </ul>
            </div>
            
            <div class="col-md-3 footer-col">
                <h5>Liên Hệ</h5>
                <p><strong>Hotline:</strong> <a href="tel:0387127741" style="color: #d4a574;">0387 127 741</a></p>
                <p><strong>Email:</strong> <a href="mailto:info@kththstore.com" style="color: #d4a574;">info@kththstore.com</a></p>
                <p><strong>Zalo:</strong> <a href="https://zalo.me/0387127741" style="color: #d4a574;">Nhắn tin</a></p>
                <p><strong>Địa chỉ:</strong> 123 Đường Nguyễn Huệ, Quận 1, TP.HCM</p>
            </div>
        </div>
        
        <div class="footer-bottom">
            <p>&copy; 2025 KTTH Store. Bảo lưu mọi quyền. | Thiết kế và phát triển bởi <strong>KTTH Web Team</strong></p>
        </div>
    </div>
</footer>

<!-- MODAL THÔNG BÁO -->
<div class="modal fade" id="notificationModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title text-white">🔔 Thông Báo</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div style="padding: 20px;">
                    <div style="margin-bottom: 20px; padding: 15px; background: #faf7f3; border-radius: 5px;">
                        <strong>Ưu đãi mừng khai trương</strong><br>
                        <small>Giảm 20% cho đơn hàng đầu tiên</small>
                    </div>
                    <div style="margin-bottom: 20px; padding: 15px; background: #faf7f3; border-radius: 5px;">
                        <strong>Bánh Trung Thu mới về</strong><br>
                        <small>Những sản phẩm bánh mới nhất đã có sẵn</small>
                    </div>
                    <div style="padding: 15px; background: #faf7f3; border-radius: 5px;">
                        <strong>Khuyến mãi cuối mùa</strong><br>
                        <small>Chương trình ưu đãi đặc biệt cho khách hàng thân thiết</small>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- MODAL ĐĂNG NHẬP -->
<div class="modal fade" id="loginModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title text-white">Đăng Nhập</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <form action="LoginServlet" method="POST">
                    <div class="form-group">
                        <label for="loginEmail">Email</label>
                        <input type="email" id="loginEmail" name="email" required placeholder="Nhập email">
                    </div>
                    
                    <div class="form-group">
                        <label for="loginPassword">Mật Khẩu</label>
                        <input type="password" id="loginPassword" name="password" required placeholder="Nhập mật khẩu">
                    </div>
                    
                    <button type="submit" class="form-submit-btn">Đăng Nhập</button>
                </form>
                
                <div style="margin-top: 20px; text-align: center;">
                    <p style="color: #666; margin-bottom: 15px;">Chưa có tài khoản?</p>
                    <a href="#" class="btn-order-now" onclick="document.getElementById('loginModal').closest('.modal').style.display='none';">Đăng Ký Tại Đây</a>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
 <!-- Popup nhỏ -->
  <div class="user-popup" id="userPopup">
    <a href="login.jsp">🔑 Đăng nhập</a>
    <a href="register.jsp">📝 Đăng ký</a>
  </div>


<!-- Bootstrap icon (nếu chưa có) -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">



<!-- Font Awesome (nếu chưa có) -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<script>
    
    document.getElementById('registerForm').addEventListener('submit', function(e) {
        e.preventDefault();
        this.submit();
    });
    
    document.getElementById('businessForm').addEventListener('submit', function(e) {
        e.preventDefault();
        this.submit();
    });
</script>
<script>
// Lấy phần tử
const userBtn = document.getElementById("userIconBtn");
const userPopup = document.getElementById("userPopup");

// Khi click icon → hiện/ẩn popup
userBtn.addEventListener("click", (e) => {
  e.stopPropagation(); // tránh bị đóng ngay lập tức
  userPopup.style.display = userPopup.style.display === "block" ? "none" : "block";
});

// Khi click ra ngoài thì ẩn popup
document.addEventListener("click", () => {
  userPopup.style.display = "none";
});
</script>
</body>
</html>