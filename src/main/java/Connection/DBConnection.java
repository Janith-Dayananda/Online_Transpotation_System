 package Connection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    
    private static final String URL = "jdbc:mysql://localhost:3306/goride?characterEncoding=UTF-8";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "";

    // Singleton 
    private static DBConnection instance;

    
    private DBConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); // Load JDBC driver
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    // Method
    public static synchronized DBConnection getInstance() {
        if (instance == null) {
            instance = new DBConnection();
        }
        return instance;
    }

    // Method 
    public Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }
}






/*    package Connection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // Method to get the connection
    public static Connection getConnection() throws SQLException, ClassNotFoundException {
        
        String username = "root";
        String password = "";
        Class.forName("com.mysql.cj.jdbc.Driver"); // Load MySQL JDBC driver
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/goride?characterEncoding=UTF-8", username, password);
        
        return con;
    }

}*/
