package com.kitapkosem.controller;

import com.kitapkosem.dao.ReviewDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddCommentServlet")
public class AddCommentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    ReviewDAO reviewDAO = new ReviewDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Parametreleri al ve null kontrolü yap
        String bookIdStr = request.getParameter("book_id");
        String comment = request.getParameter("comment");
        String ratingStr = request.getParameter("rating");

        // Kullanıcı ID'sini session'dan al
        HttpSession session = request.getSession(false);
        Integer userId = (Integer) (session != null ? session.getAttribute("user_id") : null);

        // Hata ayıklama için log ekleyelim
        System.out.println("Gelen Parametreler:");
        System.out.println("book_id: " + bookIdStr);
        System.out.println("user_id (session'dan): " + userId);
        System.out.println("comment: " + comment);
        System.out.println("rating: " + ratingStr);

        // Hatalı durum kontrolü (null veya boş ise 0 verelim)
        int bookId = (bookIdStr != null && !bookIdStr.isEmpty()) ? Integer.parseInt(bookIdStr) : 0;
        int rating = (ratingStr != null && !ratingStr.isEmpty()) ? Integer.parseInt(ratingStr) : 0;

        // userId kontrolü (giriş yapılmamışsa)
        if (userId == null || bookId <= 0 || comment == null || comment.trim().isEmpty() || rating <= 0) {
            response.sendRedirect("bookDetail.jsp?book_id=" + bookId + "&error=invalid_data");
            return;
        }

        // EKLEME ÖNCESİ KONTROL!
        if (reviewDAO.reviewExists(bookId, userId)) {
            response.sendRedirect("bookDetail.jsp?book_id=" + bookId + "&error=review_exists");
        } else {
            int result = reviewDAO.addReview(bookId, userId, comment, rating);
            if (result > 0) {
                response.sendRedirect("bookDetail.jsp?book_id=" + bookId);
            } else {
                response.sendRedirect("bookDetail.jsp?book_id=" + bookId + "&error=review_failed");
            }
        }
    }
}
