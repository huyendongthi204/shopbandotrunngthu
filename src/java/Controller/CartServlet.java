/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import Dao.CartDAO;
import Dao.ProductDAO;
import Model.CartItem;
import Model.Product;
import Model.User;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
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
@WebServlet(name = "CartServlet", urlPatterns = {"/CartServlet"})
public class CartServlet extends HttpServlet {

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
            out.println("<title>Servlet CartServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet CartServlet at " + request.getContextPath() + "</h1>");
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
//       HttpSession session = request.getSession();
//    User user = (User) session.getAttribute("user");
//    CartDAO dao = new CartDAO();
//
//    List<CartItem> items = new ArrayList<>();
//
//    if (user != null) {
//        try {
//            items = dao.(user.getId());
//        } catch (Exception ex) {
//            Logger.getLogger(CartServlet.class.getName()).log(Level.SEVERE, null, ex);
//        }
//    } else {
//        Map<Product, Integer> cartMap = (Map<Product, Integer>) session.getAttribute("cart");
//        if (cartMap != null) {
//            for (Map.Entry<Product, Integer> entry : cartMap.entrySet()) {
//                CartItem item = new CartItem();
//                item.setProduct(entry.getKey());
//                item.setQuantity(entry.getValue());
//                items.add(item);
//            }
//        }
//    }
//
//    request.setAttribute("cartItems", items);
//    request.getRequestDispatcher("cart.jsp").forward(request, response);
//    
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
       int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        ProductDAO productDAO = new ProductDAO();
        Product product = productDAO.getProductById(productId);

        HttpSession session = request.getSession(false);
        if (session == null) {
            session = request.getSession(true); // chỉ tạo mới nếu hoàn toàn chưa có session
        }
                Map<Product, Integer> cart = (Map<Product, Integer>) session.getAttribute("cart");
                if (cart == null) {
                    cart = new LinkedHashMap<>(); // giữ thứ tự thêm
                    session.setAttribute("cart", cart);
                }

                if (cart.containsKey(product)) {
                    cart.put(product, cart.get(product) + quantity);
                } else {
                    cart.put(product, quantity);
                }

                response.sendRedirect("checkout.jsp");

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
