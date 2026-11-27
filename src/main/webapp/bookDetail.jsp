<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.kitapkosem.model.Book" %>

<html>
<head>
    <title>Kitap Detayı</title>
    <style>
        body {
            font-family: 'Georgia', serif;
            background-color: #3e2723;
            color: #f5f5dc;
            margin: 0;
            padding: 0;
            min-height: 100vh;
        }

        .container {
            width: 60%;
            margin: 50px auto;
            background: rgba(62, 39, 35, 0.9);
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 0 30px rgba(255, 224, 130, 0.2);
            border: 2px solid #5d4037;
        }

        h1 {
            text-align: center;
            font-size: 3rem;
            color: #fff8dc;
            text-shadow: 
                1px 1px 0 #c7ad3a,
                2px 2px 2px rgba(255, 224, 130, 0.7),
                0 0 6px #fff9a6;
            margin-bottom: 40px;
        }

        .book-title-container {
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-bottom: 1px solid #a1887f;
            padding-bottom: 10px;
            margin-bottom: 30px;
        }

        .book-title {
            font-size: 2.5rem;
            font-weight: bold;
            color: #fff8dc;
            text-shadow: 1px 1px 3px #8d6e63;
        }

        .star-rating {
            display: flex;
            direction: rtl;
            font-size: 2rem;
            gap: 5px;
        }

        .star-rating input {
            display: none;
        }

        .star-rating label {
            color: #5d4037;
            cursor: pointer;
            transition: color 0.3s ease;
        }

        .star-rating input:checked ~ label,
        .star-rating label:hover,
        .star-rating label:hover ~ label {
            color: #ffd700;
            text-shadow: 0 0 10px #ffecb3;
        }

        .book-author {
            font-style: italic;
            color: #d7ccc8;
            font-size: 1.2rem;
            margin-bottom: 25px;
        }

        .description {
            font-size: 1.1rem;
            line-height: 1.8;
            color: #f5f5dc;
            margin-bottom: 40px;
            text-align: justify;
        }

        .footer-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: space-between;
        }

        .comment-box {
            flex: 1 1 60%;
            display: flex;
            flex-direction: column;
        }

        .comment-box textarea {
            resize: vertical;
            min-height: 100px;
            padding: 15px;
            font-size: 1rem;
            border-radius: 10px;
            border: 1px solid #a1887f;
            background-color: #4e342e;
            color: #f5f5dc;
            margin-bottom: 15px;
        }

        .comment-box textarea:focus {
            outline: none;
            border-color: #ffd54f;
            box-shadow: 0 0 10px #ffd54f;
        }

        button {
            background-color: #6d4c41;
            color: #fff8dc;
            padding: 12px 30px;
            border: 2px solid #c7ad3a;
            border-radius: 25px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        button:hover {
            background-color: #ffd54f;
            color: #3e2723;
            border-color: #ffecb3;
            box-shadow: 0 0 10px #fff9c4;
        }

        .back-button {
            flex-shrink: 0;
        }

        .comments-section {
            width: 60%;
            margin: 30px auto;
            padding: 20px;
            background: rgba(62, 39, 35, 0.85);
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(255, 224, 130, 0.2);
            border: 1px solid #5d4037;
        }

        .comments-section h2 {
            color: #ffd54f;
            text-align: center;
            margin-bottom: 20px;
            font-size: 2rem;
        }

        .comment {
            border: 1px solid #a1887f;
            background-color: #4e342e;
            color: #f5f5dc;
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 15px;
        }

        .comment p {
            margin: 5px 0;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Kitap Detayı</h1>

    <div class="book-title-container">
        <div class="book-title">${book.title}</div>
        <div class="star-rating-container" style="display: flex; align-items: center; gap: 10px;">
            <div style="font-size: 1.5rem; color: #ffd54f;">${averageRating}</div>
            <div class="star-rating" title="Puan ver">
                <input type="radio" id="star5" name="rating" value="5" />
                <label for="star5" title="5 yıldız">&#9733;</label>
                <input type="radio" id="star4" name="rating" value="4" />
                <label for="star4" title="4 yıldız">&#9733;</label>
                <input type="radio" id="star3" name="rating" value="3" />
                <label for="star3" title="3 yıldız">&#9733;</label>
                <input type="radio" id="star2" name="rating" value="2" />
                <label for="star2" title="2 yıldız">&#9733;</label>
                <input type="radio" id="star1" name="rating" value="1" />
                <label for="star1" title="1 yıldız">&#9733;</label>
            </div>
        </div>
    </div>

    <div class="book-author">Yazar: ${book.author}</div>
    <div class="description">${book.description}</div>

    <div class="footer-actions">
        <form action="welcome.jsp" method="get" class="back-button">
            <button type="submit">Geri Dön</button>
        </form>

        <form action="AddCommentServlet" method="post" class="comment-box">
            <input type="hidden" name="book_id" value="${book.bookId}" />
            <input type="hidden" name="user_id" value="1" />
            <input type="hidden" name="rating" id="ratingValue" value="0" />
            <textarea name="comment" placeholder="Bu kitap hakkında ne düşünüyorsunuz?" required></textarea>
            <button type="submit">Yorumu Gönder</button>
        </form>
    </div>
</div>

<div class="comments-section">
    <h2>Yorumlar</h2>
    <c:forEach var="review" items="${reviews}">
        <div class="comment">
            <p><strong>${review.username}</strong> - Puan: ${review.rating}</p>
            
            <p>${review.comment}</p>
        </div>
    </c:forEach>

    <c:if test="${empty reviews}">
        <p>Henüz yorum yapılmamış.</p>
    </c:if>
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    document.querySelectorAll('.star-rating input').forEach((star) => {
        star.addEventListener('change', function() {
            document.getElementById('ratingValue').value = this.value;
        });
    });

    document.querySelector('.comment-box').addEventListener('submit', function(e) {
        var ratingValue = document.getElementById('ratingValue').value;
        if (parseInt(ratingValue) === 0) {
            alert('Lütfen bir puan seçin!');
            e.preventDefault();
        }
    });
});
</script>

</body>
</html>
