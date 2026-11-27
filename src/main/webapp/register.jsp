<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Kayıt Ol - Kitap Köşem</title>
    <%@ include file="All_component/all_css.jsp" %>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background: linear-gradient(135deg, #f5f1e9, #d7e4cd);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
        }
        .register-form {
            background: #faf7f0;
            padding: 40px 30px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(109, 91, 71, 0.15);
            width: 100%;
            max-width: 450px;
        }
        .register-form h2 {
            margin-bottom: 25px;
            color: #4a6b3b; /* koyu yeşil */
            text-align: center;
            font-weight: 700;
            letter-spacing: 1px;
        }
        .form-control {
            margin-bottom: 20px;
            border-radius: 8px;
            box-shadow: none !important;
            border: 1.8px solid #8aa25c; /* pastel yeşil */
            background-color: #f0f2e9;
            color: #4a4a3f;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
        }
        .form-control::placeholder {
            color: #6c7a46;
        }
        .form-control:focus {
            border-color: #4a6b3b;
            box-shadow: 0 0 8px rgba(74, 107, 59, 0.4);
            background-color: #e6efd9;
            color: #2f3e1e;
            outline: none;
        }
        button.btn-register {
            width: 100%;
            background-color: #4a6b3b;
            border: none;
            padding: 12px;
            font-weight: 700;
            border-radius: 10px;
            transition: background-color 0.3s ease, box-shadow 0.3s ease;
            color: white;
            box-shadow: 0 4px 12px rgba(74, 107, 59, 0.6);
            cursor: pointer;
        }
        button.btn-register:hover {
            background-color: #375224;
            box-shadow: 0 6px 18px rgba(55, 82, 36, 0.8);
        }
        .login-link {
            display: block;
            margin-top: 15px;
            text-align: center;
            color: #8aa25c;
            font-weight: 600;
            text-decoration: none;
            transition: color 0.3s ease;
        }
        .login-link:hover {
            text-decoration: underline;
            color: #4a6b3b;
        }
    </style>
</head>
<body>
    <form action="RegisterServlet" method="post" class="register-form">
        <h2>Kayıt Ol</h2>
        <input type="text" name="name" placeholder="Adınız" class="form-control" required />
        <input type="email" name="email" placeholder="E-posta" class="form-control" required />
        <input type="password" name="pass" placeholder="Şifre" class="form-control" required />
        <input type="password" name="re_pass" placeholder="Şifre Tekrar" class="form-control" required />
        <button type="submit" class="btn btn-register">Kayıt Ol</button>
        <a href="login.jsp" class="login-link">Zaten hesabınız var mı? Giriş yapın</a>
    </form>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
