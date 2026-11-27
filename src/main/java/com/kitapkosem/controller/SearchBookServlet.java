package com.kitapkosem.controller;

import com.kitapkosem.dao.BookDAO;
import com.kitapkosem.model.Book;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import javax.servlet.annotation.WebServlet;


@WebServlet("/searchBook")
public class SearchBookServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String query = request.getParameter("query");

        BookDAO bookDAO = new BookDAO();
        Book book = bookDAO.getBookByTitle(query); // DAO'da bu metodu yazman gerekiyor

        if (book != null) {
            request.setAttribute("book", book);
            RequestDispatcher dispatcher = request.getRequestDispatcher("bookDetail.jsp");
            dispatcher.forward(request, response);
        } else {
            response.getWriter().println("Kitap bulunamadı.");
        }
        
    }
}
