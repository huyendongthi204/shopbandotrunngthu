/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import Model.CartItem;
import Model.Order;
import Dao.OrderDAO ;
import Dao.OrderDetailDAO;
import Model.OrderDetail;
import Model.Product;
import Model.User;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;
import java.util.List;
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
@WebServlet(name = "OrderServlet", urlPatterns = {"/OrderServlet"})
public class OrderServlet extends HttpServlet {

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
            out.println("<title>Servlet OrderServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet OrderServlet at " + request.getContextPath() + "</h1>");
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
        processRequest(request, response);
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
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if(user == null){
            response.sendRedirect("login.jsp");
            return;
        }

        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if(cart == null || cart.isEmpty()){
            response.sendRedirect("cart.jsp");
            return;
        }

        double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));
        Date orderDate = new Date(System.currentTimeMillis());

        try {
            // 1. Lưu Order
            Order order = new Order();
            order.setUserId(user.getId());
            order.setOrderDate(orderDate);
            order.setTotalAmount(totalAmount);
            order.setStatus("Đang xử lý");

            OrderDAO orderDAO = new OrderDAO();
            int orderId = orderDAO.insertOrder(order); // trả về id vừa insert

            // 2. Lưu OrderDetail
            OrderDetailDAO detailDAO = new OrderDetailDAO();
            for(CartItem item : cart){
                Product p = item.getProduct();
                int qty = item.getQuantity();

                OrderDetail detail = new OrderDetail();
                detail.setOrderId(orderId);
                detail.setProductId(p.getId());
                detail.setQuantity(qty);
                detail.setUnitPrice(p.getPrice());

                detailDAO.insertOrderDetail(detail);
            }

            // 3. Xóa giỏ hàng sau khi đặt
            session.removeAttribute("cart");

            // 4. Chuyển sang trang xác nhận
            response.sendRedirect("checkout-success.jsp");

        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("checkout.jsp?error=1");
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
