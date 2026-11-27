package com.kitapkosem.controller;

import com.kitapkosem.model.Book;
import java.util.List;
import com.kitapkosem.model.Review;

import com.kitapkosem.dao.BookDAO;
import com.kitapkosem.dao.ReviewDAO;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/BookDetailServlet")
public class BookDetailServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
    private BookDAO bookDAO;
    private ReviewDAO reviewDAO;

    @Override
    public void init() throws ServletException {
        bookDAO = new BookDAO(); 
        reviewDAO = new ReviewDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idParam = request.getParameter("id");

        if (idParam != null) {
            try {
                int id = Integer.parseInt(idParam);
                Book book = bookDAO.getBookById(id);

                if (book != null) {
                	List<Review> reviews = reviewDAO.getReviewsByBookId(id);
                    request.setAttribute("book", book);
                    request.setAttribute("reviews", reviews);
                    
                    double averageRating = reviewDAO.getAverageRatingByBookId(id);
                    request.setAttribute("averageRating", averageRating);

                    
                    RequestDispatcher dispatcher = request.getRequestDispatcher("bookDetail.jsp");
                    dispatcher.forward(request, response);
                    
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Kitap bulunamadı.");
                }

            } catch (NumberFormatException e) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Geçersiz kitap ID.");
            }
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Kitap ID eksik.");
        }
        
    }
}
