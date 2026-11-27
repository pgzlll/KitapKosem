<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Kitap Köşem</title>
    <%@ include file="All_component/all_css.jsp" %>
    
    <link href="https://fonts.googleapis.com/css2?family=Cinzel+Decorative:wght@400;700&display=swap" rel="stylesheet">   
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            font-family: 'Georgia', serif;
            margin: 0;
            padding: 0;
            height: 100vh;
            background-image: url('images/kitaplik.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            backdrop-filter: brightness(0.6);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            background: rgba(62, 39, 35, 0.005); /* Koyu kahverengi ve saydamlık */
            padding: 40px 60px;
            border-radius: 16px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.01);
            text-align: center;
            max-width: 500px;
            color: #f5f5dc; /* Açık bej yazı */
        }

        h1 {
            font-size: 5rem;
            font-family: 'Cinzel Decorative', serif;
            margin-bottom: 10px;
            color: #ffe082;
            text-shadow: 0 0 6px rgba(255, 224, 130, 0.4);
        }

        p {
            font-size: 0.9rem;
            font-family: 'Cinzel Decorative', serif;         
            margin-bottom: 30px;
            color: #d7ccc8;
        }
        

        a.btn {
            display: inline-block;
            padding: 12px 28px;
            background-color: #6d4c41;
            color: #fff;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
            transition: all 0.3s ease;
            margin: 5px;
        }

        a.btn:hover {
            background-color: #5d4037;
        }

        a.btn.green {
            background-color: #556B2F
        }

        a.btn.green:hover {
            background-color: #2e7d32;
        }
    </style>
</head>
<body>

<%@ include file="All_component/navbar.jsp" %>

<div class="container">
    <h1>Kitap Köşem</h1>
    <p>Hoşgeldiniz! Lütfen giriş yapın veya kayıt olun.</p>
    <a href="login.jsp" class="btn">Giriş Yap</a>
    <span style="margin: 0 10px; color: #fff;">veya</span>
    <a href="register.jsp" class="btn green">Kayıt Ol</a>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
