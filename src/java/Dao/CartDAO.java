/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Dao;
import Model.Cart;
import Model.CartItem;
import Model.Product;
import Util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author PC
 */
public class CartDAO {
    // ✅ Lấy giỏ hàng theo user_id (tự động load các CartItem và Product)
    public Cart getCartByUserId(int userId) throws Exception {
        Cart cart = null;

        try {
            // 1️⃣ Lấy cart theo user_id
            String sql = "SELECT * FROM cart WHERE user_id = ?";
            PreparedStatement ps = DBUtil.getConnection().prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                cart = new Cart();
                cart.setId(rs.getInt("id"));
                cart.setUserId(rs.getInt("user_id"));
                cart.setCreatedAt(rs.getString("created_at"));

                // 2️⃣ Lấy các cart_item thuộc cart đó
                cart.setItems(getCartItemsByCartId(cart.getId()));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return cart;
    }

    // ✅ Hàm phụ: lấy danh sách CartItem theo cart_id
    private List<CartItem> getCartItemsByCartId(int cartId) throws Exception {
        List<CartItem> items = new ArrayList<>();

        try {
            String sql = """
                SELECT ci.id, ci.quantity, 
                       p.id AS product_id, p.name, p.description, p.price, p.image_url
                FROM cart_items ci
                JOIN product p ON ci.product_id = p.id
                WHERE ci.cart_id = ?
            """;
            PreparedStatement ps = DBUtil.getConnection().prepareStatement(sql);
            ps.setInt(1, cartId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                CartItem item = new CartItem();
                item.setId(rs.getInt("id"));
                item.setQuantity(rs.getInt("quantity"));

                Product p = new Product();
                p.setId(rs.getInt("product_id"));
                p.setName(rs.getString("name"));
                p.setDescription(rs.getString("description"));
                p.setPrice(rs.getDouble("price"));
                p.setImageUrl(rs.getString("image_url"));

                item.setProduct(p);
                items.add(item);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return items;
    }

    // ✅ Thêm sản phẩm vào giỏ
    public void addToCart(int userId, int productId, int quantity) throws Exception {
        try {
            // Kiểm tra cart của user, nếu chưa có → tạo mới
            int cartId = getOrCreateCartId(userId);

            // Kiểm tra sản phẩm đã tồn tại trong cart chưa
            String checkSql = "SELECT id, quantity FROM cart_items WHERE cart_id = ? AND product_id = ?";
            PreparedStatement checkPs = DBUtil.getConnection().prepareStatement(checkSql);
            checkPs.setInt(1, cartId);
            checkPs.setInt(2, productId);
            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {
                // Nếu có rồi → cập nhật số lượng
                int newQty = rs.getInt("quantity") + quantity;
                String updateSql = "UPDATE cart_items SET quantity = ? WHERE id = ?";
                PreparedStatement updatePs = DBUtil.getConnection().prepareStatement(updateSql);
                updatePs.setInt(1, newQty);
                updatePs.setInt(2, rs.getInt("id"));
                updatePs.executeUpdate();
            } else {
                // Nếu chưa có → thêm mới
                String insertSql = "INSERT INTO cart_items (cart_id, product_id, quantity) VALUES (?, ?, ?)";
                PreparedStatement insertPs = DBUtil.getConnection().prepareStatement(insertSql);
                insertPs.setInt(1, cartId);
                insertPs.setInt(2, productId);
                insertPs.setInt(3, quantity);
                insertPs.executeUpdate();
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // ✅ Cập nhật số lượng sản phẩm trong giỏ
    public void updateQuantity(int userId, int productId, int quantity) throws Exception {
        try {
            int cartId = getOrCreateCartId(userId);

            String sql = "UPDATE cart_items SET quantity = ? WHERE cart_id = ? AND product_id = ?";
            PreparedStatement ps = DBUtil.getConnection().prepareStatement(sql);
            ps.setInt(1, quantity);
            ps.setInt(2, cartId);
            ps.setInt(3, productId);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // ✅ Xóa 1 sản phẩm khỏi giỏ
    public void removeFromCart(int userId, int productId) throws Exception {
        try {
            int cartId = getOrCreateCartId(userId);

            String sql = "DELETE FROM cart_items WHERE cart_id = ? AND product_id = ?";
            PreparedStatement ps = DBUtil.getConnection().prepareStatement(sql);
            ps.setInt(1, cartId);
            ps.setInt(2, productId);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // ✅ Xóa toàn bộ giỏ hàng của user
    public void clearCart(int userId) throws Exception {
        try {
            int cartId = getOrCreateCartId(userId);

            String sql = "DELETE FROM cart_item WHERE cart_id = ?";
            PreparedStatement ps = DBUtil.getConnection().prepareStatement(sql);
            ps.setInt(1, cartId);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

     // ✅ Lấy hoặc tạo cart_id mới cho user
    private int getOrCreateCartId(int userId) throws Exception {
        int cartId = -1;
        try (Connection conn = DBUtil.getConnection()) {
            String checkSql = "SELECT id FROM cart WHERE user_id = ?";
            PreparedStatement checkPs = conn.prepareStatement(checkSql);
            checkPs.setInt(1, userId);
            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {
                cartId = rs.getInt("id");
            } else {
                String insertSql = "INSERT INTO cart (user_id, created_at) VALUES (?, NOW())";
                PreparedStatement insertPs = conn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS);
                insertPs.setInt(1, userId);
                insertPs.executeUpdate();

                ResultSet keys = insertPs.getGeneratedKeys();
                if (keys.next()) {
                    cartId = keys.getInt(1);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return cartId;
    }
}
    

