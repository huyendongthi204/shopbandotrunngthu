
/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Dao;

import Model.CartItem;
import Model.Order;
import Model.Product;
import Util.DBUtil;
import java.sql.*;
import java.util.List;
/**
 *
 * @author PC
 */
public class OrderDAO {
    // Thêm order, trả về id vừa insert
    public int insertOrder(Order order) throws SQLException, Exception {
       // 1. Thêm order (Header), trả về id vừa insert
    
        // Chỉ chèn 4 cột cơ bản mà bạn đã xác nhận có trong DB: user_id, order_date, total_amount, status
        String sql = "INSERT INTO orders (user_id, order_date, total_amount, status) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            ps.setInt(1, order.getUserId());
            // Dùng Timestamp để tương thích tốt nhất với cột DATETIME/TIMESTAMP trong MySQL
            ps.setTimestamp(2, new Timestamp(order.getOrderDate().getTime())); 
            ps.setDouble(3, order.getTotalAmount());
            ps.setString(4, order.getStatus());

            int affectedRows = ps.executeUpdate();

            if (affectedRows > 0) {
                 ResultSet rs = ps.getGeneratedKeys();
                 if(rs.next()){
                     return rs.getInt(1); // Trả về Order ID vừa tạo
                 }
            }
            return -1; // Trả về -1 nếu không chèn được
        }
    }
    
    // 2. Thêm chi tiết đơn hàng (Order Items)
    public void insertOrderItems(int orderId, List<CartItem> cart) throws SQLException, Exception {
        // Đảm bảo tên bảng và cột đúng với cấu trúc DB của bạn
        String sql = "INSERT INTO order_details( order_id, product_id, quantity,unit_price) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            for (CartItem item : cart) {
                Product p = item.getProduct();
                ps.setInt(1, orderId);
                // Giả định Model.Product có getId()
                ps.setInt(2, p.getId()); 
                // Giả định Model.CartItem có getQuantity()
                ps.setInt(3, item.getQuantity()); 
                // Giả định Model.Product có getPrice()
                ps.setDouble(4, p.getPrice()); 
                ps.addBatch();
            }

            ps.executeBatch();
        }
    
    }


    public void close() throws SQLException, Exception {
        if(DBUtil.getConnection() != null) DBUtil.getConnection().close();
    }
    
}
