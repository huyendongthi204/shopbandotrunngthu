/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Dao;

import Model.OrderDetail;
import Util.DBUtil;
import java.sql.*;
import Model.Product;

/**
 *
 * @author PC
 */
public class OrderDetailDAO {
    public void insertOrderDetail(OrderDetail detail) throws SQLException, Exception {
        String sql = "INSERT INTO order_details (order_id, product_id, quantity, unit_price) VALUES (?, ?, ?, ?)";
PreparedStatement ps = DBUtil.getConnection().prepareStatement(sql);
ps.setInt(1, detail.getOrderId());
ps.setInt(2, detail.getProductId());
ps.setInt(3, detail.getQuantity());
ps.setDouble(4, detail.getUnitPrice());
 // vẫn lấy từ Product.getPrice()

        ps.executeUpdate();
    }

    public void close() throws SQLException, Exception {
        if(DBUtil.getConnection() != null) DBUtil.getConnection().close();
    }
}
