<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Giriş Yap - Kitap Köşem</title>
    <%@ include file="All_component/all_css.jsp" %>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            margin: 0;
            padding: 0;
            background-image: url('images/kitaplik.jpg'); /
            background-size: cover;
            background-position: center;
            height: 90vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            position: relative;
        }

        .blur-layer {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            z-index: 0;
        }

        .main-content {
            position: relative;
            z-index: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }

        .site-title {
            font-family: 'Georgia', serif;
            font-size: 48px;
            font-style: italic;
            font-weight: bold;
            color: #fff8f2;
            text-shadow: 2px 2px 6px rgba(0, 0, 0, 0.4);
            margin-bottom: 10px;
        }
        .fancy-line {
            margin: 0 auto 30px;
            width: 150px;
            height: 30px;
}
        

        .site-logo {
            width: 80px;
            height: auto;
            margin-bottom: 30px;
        }

        .login-form {
            background: rgba(250, 247, 240, 0.9);
            padding: 40px 30px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(109, 91, 71, 0.2);
            width: 100%;
            max-width: 400px;
        }

        .login-form h2 {
            margin-bottom: 25px;
            color: #4a6b3b;
            text-align: center;
            font-weight: 700;
        }

        .form-control {
            margin-bottom: 20px;
            border-radius: 8px;
            border: 1.8px solid #8aa25c;
            background-color: #f0f2e9;
            color: #4a4a3f;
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

        button.btn-login {
            width: 100%;
            background-color: #4a6b3b;
            border: none;
            padding: 12px;
            font-weight: 700;
            border-radius: 10px;
            color: white;
            box-shadow: 0 4px 12px rgba(74, 107, 59, 0.6);
            cursor: pointer;
        }

        button.btn-login:hover {
            background-color: #375224;
            box-shadow: 0 6px 18px rgba(55, 82, 36, 0.8);
        }

        .register-link {
            display: block;
            margin-top: 15px;
            text-align: center;
            color: #8aa25c;
            font-weight: 600;
            text-decoration: none;
        }

        .register-link:hover {
            color: #4a6b3b;
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="blur-layer"></div>

    <div class="main-content">
        <div class="site-title">Kitap Köşem</div>
        <div class="fancy-line">
        
</div>
        

        <form action="LoginServlet" method="post" class="login-form">
            <h2>Giriş Yap</h2>
            <input type="email" name="email" placeholder="E-posta" class="form-control" required />
            <input type="password" name="password" placeholder="Şifre" class="form-control" required />
            <button type="submit" class="btn btn-login">Giriş Yap</button>
            <a href="register.jsp" class="register-link">Hesabınız yok mu? Kayıt olun</a>
        </form>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
