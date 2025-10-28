<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng Nhập - TTKT Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            position: relative;
            overflow: hidden;
        }

        /* Animated Background Particles */
        body::before {
            content: '';
            position: absolute;
            width: 600px;
            height: 600px;
            background: radial-gradient(circle, rgba(214,51,132,0.3), transparent);
            border-radius: 50%;
            top: -300px;
            right: -300px;
            animation: float 8s ease-in-out infinite;
        }

        body::after {
            content: '';
            position: absolute;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(102,126,234,0.3), transparent);
            border-radius: 50%;
            bottom: -250px;
            left: -250px;
            animation: float 10s ease-in-out infinite reverse;
        }

        @keyframes float {
            0%, 100% { 
                transform: translateY(0) translateX(0) rotate(0deg); 
                opacity: 0.8;
            }
            50% { 
                transform: translateY(-30px) translateX(30px) rotate(180deg); 
                opacity: 1;
            }
        }

        .login-container {
            position: relative;
            z-index: 1;
            max-width: 900px;
            width: 100%;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 0;
            background: white;
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 0 30px 80px rgba(0,0,0,0.3);
            animation: slideIn 0.8s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: scale(0.9) translateY(40px);
            }
            to {
                opacity: 1;
                transform: scale(1) translateY(0);
            }
        }

        /* Left Side - Brand Section */
        .brand-section {
            background: linear-gradient(135deg, #d63384 0%, #764ba2 100%);
            padding: 3rem;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: white;
            position: relative;
            overflow: hidden;
        }

        .brand-section::before {
            content: '';
            position: absolute;
            width: 300px;
            height: 300px;
            background: rgba(255,255,255,0.1);
            border-radius: 50%;
            top: -150px;
            right: -150px;
        }

        .brand-section::after {
            content: '';
            position: absolute;
            width: 200px;
            height: 200px;
            background: rgba(255,255,255,0.1);
            border-radius: 50%;
            bottom: -100px;
            left: -100px;
        }

        .brand-logo {
            width: 100px;
            height: 100px;
            background: rgba(255,255,255,0.2);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 2rem;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            animation: bounceIn 1s ease-out;
            position: relative;
            z-index: 1;
        }

        @keyframes bounceIn {
            0% { transform: scale(0) rotate(-180deg); }
            60% { transform: scale(1.2) rotate(20deg); }
            100% { transform: scale(1) rotate(0); }
        }

        .brand-logo i {
            font-size: 3rem;
            color: white;
        }

        .brand-title {
            font-family: 'Playfair Display', serif;
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            position: relative;
            z-index: 1;
        }

        .brand-description {
            font-size: 1.1rem;
            text-align: center;
            line-height: 1.8;
            opacity: 0.95;
            position: relative;
            z-index: 1;
        }

        .brand-features {
            margin-top: 2rem;
            list-style: none;
            padding: 0;
            position: relative;
            z-index: 1;
        }

        .brand-features li {
            display: flex;
            align-items: center;
            margin-bottom: 1rem;
            font-size: 0.95rem;
        }

        .brand-features li i {
            margin-right: 12px;
            font-size: 1.2rem;
            background: rgba(255,255,255,0.2);
            padding: 8px;
            border-radius: 8px;
        }

        /* Right Side - Login Form */
        .login-section {
            padding: 3rem;
            background: white;
        }

        .login-header {
            text-align: center;
            margin-bottom: 2rem;
        }

        .login-title {
            font-family: 'Playfair Display', serif;
            font-size: 2rem;
            font-weight: 700;
            color: #2d3436;
            margin-bottom: 0.5rem;
        }

        .login-subtitle {
            color: #6c757d;
            font-size: 0.95rem;
        }

        .form-label {
            font-weight: 600;
            color: #2d3436;
            margin-bottom: 0.5rem;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-label i {
            color: #d63384;
            font-size: 1.1rem;
        }

        .form-control {
            border: 2px solid #e9ecef;
            border-radius: 12px;
            padding: 12px 16px;
            font-size: 0.95rem;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: #d63384;
            box-shadow: 0 0 0 0.25rem rgba(214,51,132,0.15);
            transform: translateY(-2px);
        }

        .input-group {
            position: relative;
        }

        .password-toggle {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: #6c757d;
            cursor: pointer;
            padding: 8px;
            z-index: 10;
            transition: color 0.3s ease;
        }

        .password-toggle:hover {
            color: #d63384;
        }

        .remember-forgot {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin: 1rem 0;
        }

        .form-check-input {
            width: 20px;
            height: 20px;
            margin-top: 0;
            cursor: pointer;
            border: 2px solid #dee2e6;
        }

        .form-check-input:checked {
            background-color: #d63384;
            border-color: #d63384;
        }

        .form-check-label {
            margin-left: 8px;
            cursor: pointer;
            color: #6c757d;
            font-size: 0.9rem;
        }

        .forgot-password {
            color: #d63384;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            transition: all 0.3s ease;
        }

        .forgot-password:hover {
            color: #764ba2;
            text-decoration: underline;
        }

        .btn-login {
            background: linear-gradient(135deg, #d63384, #764ba2);
            border: none;
            color: white;
            font-weight: 600;
            padding: 14px;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            box-shadow: 0 8px 24px rgba(214,51,132,0.3);
            position: relative;
            overflow: hidden;
        }

        .btn-login::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
            transition: left 0.5s ease;
        }

        .btn-login:hover::before {
            left: 100%;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 32px rgba(214,51,132,0.4);
        }

        .divider {
            display: flex;
            align-items: center;
            text-align: center;
            margin: 1.5rem 0;
        }

        .divider::before,
        .divider::after {
            content: '';
            flex: 1;
            border-bottom: 1px solid #dee2e6;
        }

        .divider span {
            padding: 0 1rem;
            color: #6c757d;
            font-size: 0.9rem;
            font-weight: 500;
        }

        .social-login {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
            margin-bottom: 1rem;
        }

        .btn-social {
            padding: 12px;
            border-radius: 12px;
            font-weight: 600;
            font-size: 0.9rem;
            transition: all 0.3s ease;
            border: 2px solid #e9ecef;
            background: white;
        }

        .btn-google {
            color: #4285f4;
        }

        .btn-google:hover {
            background: #4285f4;
            color: white;
            border-color: #4285f4;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(66,133,244,0.3);
        }

        .btn-facebook {
            color: #1877f2;
        }

        .btn-facebook:hover {
            background: #1877f2;
            color: white;
            border-color: #1877f2;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(24,119,242,0.3);
        }

        .btn-phone {
            color: #25d366;
            grid-column: 1 / -1;
        }

        .btn-phone:hover {
            background: #25d366;
            color: white;
            border-color: #25d366;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(37,211,102,0.3);
        }

        .signup-prompt {
            text-align: center;
            margin-top: 1.5rem;
            color: #6c757d;
            font-size: 0.95rem;
        }

        .signup-prompt a {
            color: #d63384;
            text-decoration: none;
            font-weight: 600;
            margin-left: 5px;
        }

        .signup-prompt a:hover {
            text-decoration: underline;
        }

        .back-home {
            position: absolute;
            top: 20px;
            left: 20px;
            color: white;
            text-decoration: none;
            font-weight: 600;
            padding: 10px 20px;
            background: rgba(255,255,255,0.2);
            backdrop-filter: blur(10px);
            border-radius: 50px;
            transition: all 0.3s ease;
            z-index: 100;
        }

        .back-home:hover {
            background: rgba(255,255,255,0.3);
            color: white;
            transform: translateX(-5px);
        }

        /* Alert Messages */
        .alert {
            border-radius: 12px;
            border: none;
            margin-bottom: 1.5rem;
            animation: slideDown 0.4s ease-out;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Loading State */
        .btn-login.loading {
            pointer-events: none;
            opacity: 0.7;
        }

        .btn-login.loading::after {
            content: '';
            position: absolute;
            width: 16px;
            height: 16px;
            top: 50%;
            left: 50%;
            margin-left: -8px;
            margin-top: -8px;
            border: 2px solid white;
            border-radius: 50%;
            border-top-color: transparent;
            animation: spin 0.6s linear infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        /* Responsive */
        @media (max-width: 768px) {
            .login-container {
                grid-template-columns: 1fr;
            }

            .brand-section {
                display: none;
            }

            .login-section {
                padding: 2rem 1.5rem;
            }

            .social-login {
                grid-template-columns: 1fr;
            }

            .btn-phone {
                grid-column: 1;
            }
        }
    </style>
</head>
<body>
    <a href="ProductServlet" class="back-home">
        <i class="bi bi-arrow-left me-2"></i>Về trang chủ
    </a>

    <div class="login-container">
        <!-- Left Side - Brand Section -->
        <div class="brand-section">
            <div class="brand-logo">
                <i class="bi bi-brightness-high-fill"></i>
            </div>
            <h1 class="brand-title">TTKT Store</h1>
            <p class="brand-description">
                Chào mừng bạn trở lại! Đăng nhập để trải nghiệm mua sắm tuyệt vời nhất.
            </p>
            <ul class="brand-features">
                <li>
                    <i class="bi bi-check-circle-fill"></i>
                    Ưu đãi độc quyền cho thành viên
                </li>
                <li>
                    <i class="bi bi-check-circle-fill"></i>
                    Theo dõi đơn hàng dễ dàng
                </li>
                <li>
                    <i class="bi bi-check-circle-fill"></i>
                    Thanh toán nhanh chóng, bảo mật
                </li>
                <li>
                    <i class="bi bi-check-circle-fill"></i>
                    Hỗ trợ khách hàng 24/7
                </li>
            </ul>
        </div>

        <!-- Right Side - Login Form -->
        <div class="login-section">
            <div class="login-header">
                <h2 class="login-title">Đăng Nhập</h2>
                <p class="login-subtitle">Chào mừng bạn trở lại TTKT Store</p>
            </div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger">
                    <i class="bi bi-exclamation-circle-fill me-2"></i>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <% if (request.getAttribute("message") != null) { %>
                <div class="alert alert-success">
                    <i class="bi bi-check-circle-fill me-2"></i>
                    <%= request.getAttribute("message") %>
                </div>
            <% } %>

            <form action="LoginServlet" method="post" id="loginForm">
                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-person-fill"></i>
                        Email hoặc Số điện thoại
                    </label>
                    <input type="text" name="username" class="form-control" 
                           placeholder="Nhập email hoặc số điện thoại" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-lock-fill"></i>
                        Mật khẩu
                    </label>
                    <div class="input-group">
                        <input type="password" name="password" class="form-control" 
                               id="passwordInput" placeholder="Nhập mật khẩu" required>
                        <button type="button" class="password-toggle" onclick="togglePassword()">
                            <i class="bi bi-eye-fill" id="toggleIcon"></i>
                        </button>
                    </div>
                </div>

                <div class="remember-forgot">
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="rememberMe">
                        <label class="form-check-label" for="rememberMe">
                            Ghi nhớ đăng nhập
                        </label>
                    </div>
                    <a href="#" class="forgot-password">Quên mật khẩu?</a>
                </div>

                <button type="submit" class="btn btn-login w-100">
                    <i class="bi bi-box-arrow-in-right me-2"></i>
                    Đăng nhập
                </button>
            </form>

            <div class="divider">
                <span>hoặc đăng nhập với</span>
            </div>

            <div class="social-login">
                <button class="btn-social btn-google">
                    <i class="bi bi-google me-2"></i>Google
                </button>
                <button class="btn-social btn-facebook">
                    <i class="bi bi-facebook me-2"></i>Facebook
                </button>
                <button class="btn-social btn-phone">
                    <i class="bi bi-phone me-2"></i>Đăng nhập bằng Số điện thoại
                </button>
            </div>

            <p class="signup-prompt">
                Chưa có tài khoản?
                <a href="register.jsp">Đăng ký ngay</a>
            </p>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Toggle password visibility
        function togglePassword() {
            const passwordInput = document.getElementById('passwordInput');
            const toggleIcon = document.getElementById('toggleIcon');
            
            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                toggleIcon.classList.remove('bi-eye-fill');
                toggleIcon.classList.add('bi-eye-slash-fill');
            } else {
                passwordInput.type = 'password';
                toggleIcon.classList.remove('bi-eye-slash-fill');
                toggleIcon.classList.add('bi-eye-fill');
            }
        }

        // Form submission with loading state
        document.getElementById('loginForm').addEventListener('submit', function(e) {
            const submitBtn = this.querySelector('.btn-login');
            submitBtn.classList.add('loading');
            submitBtn.innerHTML = '<span style="opacity:0">Đang xử lý...</span>';
        });

        // Auto-focus first input
        window.addEventListener('load', function() {
            document.querySelector('input[name="username"]').focus();
        });

        // Social login handlers (placeholder)
        document.querySelectorAll('.btn-social').forEach(btn => {
            btn.addEventListener('click', function() {
                alert('Tính năng đăng nhập qua mạng xã hội đang được phát triển!');
            });
        });
    </script>
    <script>
    // Kiểm tra sau khi đăng nhập thành công
    window.addEventListener('DOMContentLoaded', function() {
        // Nếu user đã đăng nhập (session có user)
        <% if (session.getAttribute("user") != null) { %>
            // Kiểm tra có pendingProductId trong localStorage không
            const pendingProductId = localStorage.getItem('pendingProductId');
            
            if (pendingProductId) {
                // Xóa khỏi localStorage
                localStorage.removeItem('pendingProductId');
                
                // Chuyển hướng đến CheckoutServlet với productId
                window.location.href = 'CheckoutServlet?productId=' + pendingProductId;
            }
        <% } %>
    });
</script>
</body>

</html>