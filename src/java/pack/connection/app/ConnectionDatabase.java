/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package pack.connection.app;

import java.sql.*;

/**
 *
 * @author andres
 */
public class ConnectionDatabase {
    
    private static final String URL = "jdbc:mysql://localhost:3306/store";
    private static final String USER = "root";
    private static final String PASSWORD = "Admin$1234";
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";

    private java.sql.Connection conn;

    public ConnectionDatabase() {
        try {
            Class.forName(DRIVER);
            conn = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException ex) {
            throw new RuntimeException("Class not found", ex);
        } catch (SQLException ex) {
            throw new RuntimeException("SQL Exception", ex);
        }
    }

    public java.sql.Connection getConnection() {
        return conn;
    }
    
    public ResultSet GetProducts() {
        try {
            Statement cmd = conn.createStatement();
            return cmd.executeQuery("SELECT * FROM products");
        } catch (SQLException ex) {
            throw new RuntimeException("SQL Exception", ex);
        }
    }
    public void insertProduct(String productName, Double productPrice,int productStock) {
        try {
            PreparedStatement pcmd
                    = conn.prepareStatement("INSERT INTO products (name, price, stock) VALUES (?, ?, ?);");

            pcmd.setString(1, productName);
            pcmd.setDouble(2, productPrice);
            pcmd.setInt(3, productStock);
            pcmd.executeUpdate();
        } catch (SQLException ex) {
            throw new RuntimeException("SQL Exception", ex);
        }
    }
    public void Close() throws SQLException {
        try {
            conn.close();
        } catch (SQLException ex) {
            throw ex;
        }
    }
}
