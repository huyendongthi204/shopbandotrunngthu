/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import Dao.OrderDAO;
import Model.CartItem;
import Model.Order;
import Model.Product;
import Model.User;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author PC
 */
@WebServlet(name = "CheckoutServlet", urlPatterns = {"/CheckoutServlet"})
public class CheckoutServlet extends HttpServlet {
 private static final Logger LOGGER = Logger.getLogger(CheckoutServlet.class.getName());
    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet CheckoutServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet CheckoutServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
         HttpSession session = request.getSession();
    User user = (User) session.getAttribute("user");

    // 1. Kiểm tra đăng nhập
    if (user == null) {
        // Nếu chưa đăng nhập, lưu lại productId để dùng sau khi login
        String productId = request.getParameter("productId");
        if (productId != null) {
            session.setAttribute("pendingProductId", productId);
        }
        response.sendRedirect("index.jsp");
        return;
    }

    // 2. Nếu đã đăng nhập → lấy productId
    String productId = request.getParameter("productId");
    if (productId != null) {
        try {
            int id = Integer.parseInt(productId);
            Product product = new Dao.ProductDAO().getProductById(id);

            if (product != null) {
                // 3. Tạo giỏ hàng tạm chỉ chứa sản phẩm này
                List<CartItem> cart = new java.util.ArrayList<>();
                cart.add(new CartItem(product, 1)); // số lượng mặc định = 1
                session.setAttribute("cart", cart);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 4. Chuyển đến trang checkout.jsp
    response.sendRedirect("checkout.jsp");
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        //processRequest(request, response);
        response.setContentType("text/html;charset=UTF-8");
        HttpSession session = request.getSession();

        // ✅ 1. Kiểm tra user đăng nhập
        User user = (User) session.getAttribute("user");
        if (user == null) {
            session.setAttribute("redirectAfterLogin", "checkout.jsp");
            response.sendRedirect("login.jsp");
            return;
        }

        // ✅ Nếu id user = 0 hoặc null → load lại từ DB
        if (user.getId() <= 0) {
            LOGGER.warning("⚠️ User ID không hợp lệ trong session, vui lòng đăng nhập lại!");
            response.sendRedirect("login.jsp");
            return;
        }

        // ✅ 2. Lấy giỏ hàng
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            try (PrintWriter out = response.getWriter()) {
                out.println("<h3>Giỏ hàng trống!</h3>");
            }
            return;
        }

        // ✅ 3. Tính tổng tiền
        double total = 0;
        for (CartItem item : cart) {
            total += item.getTotal();
        }

        // ✅ 4. Tạo đối tượng Order
        Order order = new Order();
        order.setUserId(user.getId());
        order.setOrderDate(new Date());
        order.setTotalAmount(total);
        order.setStatus("Pending");

        OrderDAO orderDAO = new OrderDAO();

        try {
            // ✅ 5. Lưu đơn hàng
            int orderId = orderDAO.insertOrder(order);

            // ✅ 6. Lưu chi tiết đơn hàng
            if (orderId > 0) {
                orderDAO.insertOrderItems(orderId, cart);

                // ✅ 7. Xóa giỏ hàng
                session.removeAttribute("cart");

                // ✅ 8. Điều hướng
                response.sendRedirect("order-success.jsp?orderId=" + orderId);
            } else {
                response.getWriter().write("<h3>Lỗi khi tạo đơn hàng!</h3>");
            }
        } catch (Exception ex) {
            ex.printStackTrace();
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().println("<h3 style='color:red'>Đã xảy ra lỗi khi xử lý đơn hàng!</h3>");
            response.getWriter().println("<pre>" + ex.getMessage() + "</pre>");
        }
    
        
           

           
       
          
    
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
