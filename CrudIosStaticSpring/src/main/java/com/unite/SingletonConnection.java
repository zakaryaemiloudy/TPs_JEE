package com.unite;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class SingletonConnection {

    private static volatile Connection connection;

    
    
    private static String DRIVER = "com.mysql.cj.jdbc.Driver";    
    private static String URL = "jdbc:mysql://localhost:3306/crud_tp";
    private static String USER = "root";	
    private static String PASSWORD = "kali";

    private SingletonConnection() {}

    public static Connection getConnection() {
        if (connection == null) {
            synchronized (SingletonConnection.class) {
                if (connection == null) {
                    initConnection();
                }
            }
        }
        return connection;
    }

    private static void initConnection() {
        try {
            // Try direct getConnection first (JDBC drivers that are JDBC4+ auto-register themselves)
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Connexion établie: " + URL);
        } catch (SQLException firstEx) {
            // If no suitable driver, try loading the driver class explicitly to provide a clearer error when the driver jar is missing
            try {
                Class.forName(DRIVER);
                connection = DriverManager.getConnection(URL, USER, PASSWORD);
                System.out.println("Connexion établie (after loading driver class): " + URL);
            } catch (ClassNotFoundException cnfe) {
                String msg = "JDBC driver class not found: " + DRIVER + ".\n" +
                             "Action: add the H2 JDBC driver JAR to your webapp's WEB-INF/lib or Tomcat's lib folder.\n" +
                             "Example (place h2-x.y.z.jar into /path/to/tomcat/lib or WEB-INF/lib): https://www.h2database.com/ or https://repo1.maven.org/maven2/com/h2database/h2/";
                throw new RuntimeException(msg, cnfe);
            } catch (SQLException secondEx) {
                secondEx.printStackTrace();
                throw new RuntimeException("Impossible d'initialiser la connexion JDBC: " + secondEx.getMessage(), secondEx);
            }
        }
        
     
    }

    public static void setDriver(String driver) { DRIVER = driver; }
    public static void setUrl(String url) { URL = url; }
    public static void setUser(String user) { USER = user; }
    public static void setPassword(String password) { PASSWORD = password; }

    public static void closeConnection() {
        synchronized (SingletonConnection.class) {
            if (connection != null) {
                try { connection.close(); } catch (SQLException e) { e.printStackTrace(); }
                connection = null;
            }
        }
    }
}