package ma.estk.cabinet.dao.bridge;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnexionJdbc {

    private static final String URL =
            "jdbc:mysql://localhost:3306/cabinet_medical?useSSL=false&serverTimezone=UTC&characterEncoding=UTF-8";

    private static final String USER =
            System.getenv().getOrDefault("DB_USER", "root");

    private static final String PASSWORD =
            System.getenv("DB_PASSWORD");

    public static Connection getConnection() throws SQLException {
    	 try {
    	        Class.forName("com.mysql.cj.jdbc.Driver");
    	    } catch (ClassNotFoundException e) {
    	        throw new RuntimeException("Driver MySQL introuvable", e);
    	    }

        if (PASSWORD == null || PASSWORD.isBlank()) {
            throw new SQLException("DB_PASSWORD environment variable is not configured.");
        }

        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
    
}