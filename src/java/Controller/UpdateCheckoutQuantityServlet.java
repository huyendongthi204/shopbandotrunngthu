/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import Model.CartItem;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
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
@WebServlet(name = "UpdateCheckoutQuantityServlet", urlPatterns = {"/UpdateCheckoutQuantityServlet"})
public class UpdateCheckoutQuantityServlet extends HttpServlet {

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
            out.println("<title>Servlet UpdateCheckoutQuantityServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet UpdateCheckoutQuantityServlet at " + request.getContextPath() + "</h1>");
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
         response.setContentType("application/json;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession();
        
        // Lấy tham số
        String productIdStr = request.getParameter("productId");
        String action = request.getParameter("action"); // "increase" hoặc "decrease"
        
        if (productIdStr == null || action == null) {
            response.getWriter().write("{\"success\": false, \"message\": \"Thiếu tham số\"}");
            return;
        }
        
        int productId = Integer.parseInt(productIdStr);
        
        // Kiểm tra xem đang ở chế độ nào
        Boolean isBuyNow = (Boolean) session.getAttribute("isBuyNow");
        List<CartItem> cart = null;
        
        if (isBuyNow != null && isBuyNow) {
            // Chế độ "Mua ngay" - chỉ có 1 sản phẩm
            CartItem buyNowItem = (CartItem) session.getAttribute("buyNowItem");
            if (buyNowItem != null) {
                cart = new ArrayList<>();
                cart.add(buyNowItem);
            }
        } else {
            // Checkout từ giỏ hàng
            cart = (List<CartItem>) session.getAttribute("cart");
        }
        
        if (cart == null || cart.isEmpty()) {
            response.getWriter().write("{\"success\": false, \"message\": \"Giỏ hàng trống\"}");
            return;
        }
        
        // Tìm và cập nhật số lượng
        CartItem targetItem = null;
        for (CartItem item : cart) {
            if (item.getProduct().getId() == productId) {
                targetItem = item;
                
                if ("increase".equals(action)) {
                    item.setQuantity(item.getQuantity() + 1);
                } else if ("decrease".equals(action)) {
                    int newQuantity = item.getQuantity() - 1;
                    // Không cho giảm xuống dưới 1
                    if (newQuantity >= 1) {
                        item.setQuantity(newQuantity);
                    }
                }
                break;
            }
        }
        
        if (targetItem == null) {
            response.getWriter().write("{\"success\": false, \"message\": \"Không tìm thấy sản phẩm\"}");
            return;
        }
        
        // Tính tổng tiền
        double cartTotal = 0;
        for (CartItem item : cart) {
            cartTotal += item.getTotal();
        }
        
        // Lưu lại session
        if (isBuyNow != null && isBuyNow) {
            session.setAttribute("buyNowItem", targetItem);
        } else {
            session.setAttribute("cart", cart);
        }
        
        // Trả về JSON
        String jsonResponse = String.format(
            "{\"success\":true,\"quantity\":%d,\"itemTotal\":%.0f,\"cartTotal\":%.0f}",
            targetItem.getQuantity(), 
            targetItem.getTotal(), 
            cartTotal
        );
        
        response.getWriter().write(jsonResponse);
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
