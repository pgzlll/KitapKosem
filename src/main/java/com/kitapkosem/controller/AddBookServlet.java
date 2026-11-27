package com.kitapkosem.controller;
import com.kitapkosem.model.Users;


import com.kitapkosem.dao.BookDAO;
import com.kitapkosem.model.Book;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/addBook")
public class AddBookServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null ) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        Users currentUser = (Users) session.getAttribute("currentUser");
        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        } 
        
        System.out.println("Current user ID: " + currentUser.getId());
        
        Book book = new Book();
        book.setTitle(request.getParameter("title"));
        book.setAuthor(request.getParameter("author"));
        book.setDescription(request.getParameter("description"));
        book.setCreatedBy(currentUser.getId());
        
        BookDAO dao = new BookDAO();
        int result = dao.addBook(book);

        if (result > 0) {
        	response.getWriter().println("Kitap başarıyla eklendi.");
        } else {
            response.getWriter().write("Kitap eklenemedi.");
        }
    }
}
