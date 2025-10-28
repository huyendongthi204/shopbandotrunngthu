package Util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBUtil {
    private static final String URL = "jdbc:mysql://localhost:3306/ttkh";
    private static final String USER = "root";
    private static final String PASS = "";

    public static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(URL, USER, PASS);
        conn.setAutoCommit(true); // ✅ đảm bảo mọi INSERT đều commit ngay
        System.out.println("✅ Connected to DB: " + conn.getCatalog());
        return conn;
    }

    public static void main(String[] args) throws Exception {
        Connection conn = getConnection();
        if (conn != null) {
            System.out.println("✅ Kết nối thành công!");
            conn.close();
        }
    }
}
