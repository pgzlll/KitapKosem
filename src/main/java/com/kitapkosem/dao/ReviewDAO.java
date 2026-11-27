package com.kitapkosem.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.kitapkosem.model.Review;
import com.kitapkosem.util.DBConnection;

public class ReviewDAO {

    // Belirli bir kitabın belirli bir kullanıcı tarafından yorumlanıp yorumlanmadığını kontrol et
    public boolean reviewExists(int bookId, int userId) {
        String sql = "SELECT COUNT(*) FROM reviews WHERE book_id=? AND user_id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, bookId);
            stmt.setInt(2, userId);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Yorum ekleme
    public int addReview(int bookId, int userId, String comment, int rating) {
        String sql = "INSERT INTO reviews (book_id, user_id, comment, rating) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, bookId);
            stmt.setInt(2, userId);
            stmt.setString(3, comment);
            stmt.setInt(4, rating);

            return stmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Bir kitaba ait yorumları getir
    public List<Review> getReviewsByBookId(int bookId) {
        List<Review> reviews = new ArrayList<>();
        String sql = "SELECT r.*, u.username FROM reviews r " +
                     "JOIN users u ON r.user_id = u.user_id " +
                     "WHERE r.book_id = ? ORDER BY r.created_at DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, bookId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Review review = new Review();
                    review.setReviewId(rs.getInt("review_id"));
                    review.setBookId(rs.getInt("book_id"));
                    review.setUserId(rs.getInt("user_id"));
                    review.setComment(rs.getString("comment"));
                    review.setRating(rs.getInt("rating"));
                    review.setCreatedAt(rs.getTimestamp("created_at"));
                    review.setUsername(rs.getString("username"));

                    reviews.add(review);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return reviews;
    }

    // Belirli bir yorumu silme
    public int deleteReview(int reviewId) {
        String sql = "DELETE FROM reviews WHERE review_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, reviewId);
            return stmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Belirli bir yorumu güncelleme
    public int updateReview(int reviewId, String newComment, int newRating) {
        String sql = "UPDATE reviews SET comment = ?, rating = ? WHERE review_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, newComment);
            stmt.setInt(2, newRating);
            stmt.setInt(3, reviewId);

            return stmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    public double getAverageRatingByBookId(int bookId) {
        double average = 0.0;
        String sql = "SELECT AVG(rating) FROM reviews WHERE book_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, bookId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    average = rs.getDouble(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return average;
    }

    
}
