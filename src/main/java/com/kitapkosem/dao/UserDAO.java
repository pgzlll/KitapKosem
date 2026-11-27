package com.kitapkosem.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.kitapkosem.model.Users;
import com.kitapkosem.util.DBConnection;
import com.kitapkosem.util.PasswordUtil;


public class UserDAO {
    
    public Users login(String email, String password) throws Exception {
        Users user = null;

        // Kullanıcının email ile kayıtlı bilgisi ve password hash kontrolü için önce DB'den hash alıp, Java'da hash kontrolü yapmalısın
        String sql = "SELECT * FROM users WHERE email = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String storedHash = rs.getString("password_hash");
            
                // Burada password'un hash'ini kontrol et
                if (PasswordUtil.checkPassword(password, storedHash)) {  // PasswordUtil, bcrypt için yazılmış bir yardımcı sınıf olabilir
                    user = new Users();
                    
                    user.setId(rs.getInt("user_id"));
                    user.setName(rs.getString("username"));
                    user.setEmail(rs.getString("email"));
                    user.setPass(storedHash);
                   
                }
            }
        }
        return user;
    }
    
    public int registerUser(Users user) {
        int result = 0;
        String sql = "INSERT INTO users (username, email, password_hash) VALUES (?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());

            // Şifre hash'ini hesapla
            String hashedPassword = PasswordUtil.hashPassword(user.getPass());
            ps.setString(3, hashedPassword);

            result = ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }
}
