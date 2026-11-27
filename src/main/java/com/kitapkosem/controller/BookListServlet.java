package com.kitapkosem.controller;

import com.kitapkosem.model.Book;
import com.kitapkosem.dao.BookDAO; // DAO varsa
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;


import javax.servlet.annotation.WebServlet;

@WebServlet("/bookList")
public class BookListServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    	BookDAO bookDAO = new BookDAO();
        List<Book> bookList = bookDAO.getAllBooks(); 

        request.setAttribute("bookList", bookList);

        RequestDispatcher dispatcher = request.getRequestDispatcher("bookList.jsp");
        dispatcher.forward(request, response);
    }
}
