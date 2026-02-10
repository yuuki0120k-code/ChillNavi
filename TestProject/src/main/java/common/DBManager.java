package common; 

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBManager {

    private static final String URL = "jdbc:mariadb://localhost:3306/chillnavi_db";
    private static final String USER = "root";
    private static final String PASS = "○○"; // ★ご自身のパスワードに変更してください

  
    
    public static Connection getConnection() throws SQLException, ClassNotFoundException {

        Class.forName("org.mariadb.jdbc.Driver");
        

        return DriverManager.getConnection(URL, USER, PASS);
    }
}

