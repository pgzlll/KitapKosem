<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>Kitap Listesi</title>
    <style>
        body {
            font-family: 'Georgia', serif;
            background-color: #3e2723; /* Koyu kahverengi */
            color: #f5f5dc; /* Açık bej yazı */
            padding: 30px;
            min-height: 100vh;
        }

        h2 {
            color: #5d4037; /* Altın sarısı */
            text-shadow: 
                1px 1px 0 #c7ad3a,  /* koyu gölge */
                2px 2px 2px rgba(255, 224, 130, 0.7), /* yumuşak ışık */
                0 0 6px #fff9a6;/* parlaklık */
            margin-bottom: 25px;
        }

        .book {
            border-bottom: 1px solid #5d4037; /* Daha yumuşak kahverengi */
            padding: 15px 0;
        }

        .book strong {
            font-size: 1.3rem;
            color: #fff8dc; /* Açık bej tonları */
        }

        .book em {
            color: #d7ccc8; /* Açık kahverengimsi */
            font-style: normal;
            font-weight: 500;
        }

        a.btn-mistik {
            display: inline-block;
            margin-top: 8px;
            padding: 8px 18px;
            background-color: #6d4c41; /* Koyu kahverengi */
            color: #fff;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.4);
            transition: background-color 0.3s ease, box-shadow 0.3s ease;
        }

        a.btn-mistik:hover {
            background-color: #5d4037; /* Biraz daha koyu */
            box-shadow: 0 4px 12px rgba(255, 224, 130, 0.7); /* Altın sarısı ışıltı */
            color: #fff;
            text-shadow: 0 0 6px rgba(255, 224, 130, 0.8);
        }
    </style>
</head>
<body>
    <h2>KİTAPLIK</h2>

    <c:choose>
        <c:when test="${not empty bookList}">
            <c:forEach var="book" items="${bookList}">
                <div class="book">
                    <strong>${book.title}</strong> - <em>${book.author}</em><br>
                    <a href="BookDetailServlet?id=${book.bookId}" class="btn-mistik">Detayları Gör</a>
                </div>
            </c:forEach>
        </c:when>
        <c:otherwise>
            <p>Henüz kitap eklenmemiş.</p>
        </c:otherwise>
    </c:choose>
</body>
</html>
