
package net.codejava.speedcalculation;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {

private static final String URL =
        "jdbc:mysql://localhost:3306/Calculation";

private static final String USER =
        System.getenv("DB_USER");

private static final String PASSWORD =
        System.getenv("DB_PASSWORD");

    public static Connection getConnection() throws SQLException {
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
    } catch (ClassNotFoundException e) {
        throw new SQLException("MySQL JDBC Driver not found!", e);
    }
    
    System.out.println("DB_USER available: " + (USER != null));
    System.out.println("DB_PASSWORD available: " + (PASSWORD != null));
    
    return DriverManager.getConnection(URL, USER, PASSWORD);
}
    }

