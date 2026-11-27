<%@ page import="com.kitapkosem.model.Users" %>
<%@ page session="true" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%
    Users user = (Users) session.getAttribute("currentUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>KITAPKOSEM</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background: url('images/kitaplik.jpg') no-repeat center center fixed;
            background-size: cover;
        }
        .container {
            width: 80%;
            margin: 50px auto;
            padding: 30px;
            box-shadow: 0 0 15px rgba(139, 69, 19, 0.1); /* kahverengi gölge */
            border-radius: 12px;
            text-align: center;
            background: rgba(139, 115, 85, 0.01);
        }
        form {
            margin-bottom: 20px;
        }
        input[type="text"] {
            padding: 10px;
            width: 60%;
            border: 2px solid #8B5E3C; /* kahverengi */
            border-radius: 8px;
            font-size: 16px;
        }
        input[type="text"]:focus {
            border-color: #556B2F; /* koyu haki yeşili */
            outline: none;
            box-shadow: 0 0 5px #556B2F;
        }
        button {
            background-color: #556B2F; /* haki yeşili */
            color: #fff8dc; /* açık krem */
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            margin: 5px;
            transition: background-color 0.3s ease;
        }
        button:hover {
            background-color: #8B5E3C; /* kahverengi */
        }
        h2 {
            color: #eee8cd; 
            margin-bottom: 20px;
            text-shadow:
                1px 1px 0 #8B5E3C,
                2px 2px 0 #6B4C3B,
                3px 3px 3px rgba(0,0,0,0.3);
        }
        a.logout {
            display: inline-block;
            margin-top: 20px;
            color: #556B2F; /* haki yeşili */
            font-weight: bold;
            text-decoration: none;
            border: 2px solid #556B2F;
            padding: 8px 15px;
            border-radius: 8px;
            transition: background-color 0.3s ease, color 0.3s ease;
        }
        a.logout:hover {
            background-color: #556B2F;
            color: #fff8dc; /* açık krem */
        }
        .button-group {
            margin-top: 20px;
        }
    </style>
</head>
<body>
<div class="container">

    <h2>Kitap Köşem'e Hoşgeldiniz, <%= user.getName() %>!</h2>
        
    <form action="searchBook" method="get">
        <input type="text" name="query" placeholder="Kitap ismi girin" required />
        <button type="submit">Ara</button>
    </form>


    <div class="button-group">
    
        <a href="addBook.jsp"><button type="button">Kitap Ekle</button></a>
        
        <form action="bookList" method="get" style="display:inline;">
            <button type="submit">Kitapları Görüntüle</button>
        </form>
    </div>

    <a href="LogoutServlet" class="logout">Çıkış Yap</a>
</div>
</body>
</html>
