package com.kitapkosem.util;

import java.sql.Connection;
import java.sql.DriverManager;
import com.kitapkosem.util.DBConnection;


public class DBConnection {
    public static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(
        	    "jdbc:mysql://localhost:3306/KitapKosemDB?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC",
        	    "root",
        	    "YeniSifre123!"
        	);
    }
}
