package com.kitapkosem.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.kitapkosem.dao.UserDAO;
import com.kitapkosem.model.Users;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String pass = request.getParameter("pass");
        String re_pass = request.getParameter("re_pass");
        
        if(!pass.equals(re_pass)) {
            // Şifreler uyuşmuyor
            request.setAttribute("message", "Şifreler uyuşmuyor!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        Users user = new Users();
        user.setName(name);
        user.setEmail(email);
        user.setPass(pass);
        user.setRe_pass(re_pass);
        
        UserDAO dao = new UserDAO();
        int result = dao.registerUser(user);
        
        if(result > 0) {
            // Kayıt başarılı
            request.setAttribute("message", "Kayıt başarıyla tamamlandı. Giriş yapabilirsiniz.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            // Kayıt başarısız
            request.setAttribute("message", "Kayıt sırasında bir hata oluştu.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
