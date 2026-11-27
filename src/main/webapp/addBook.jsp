<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Kitap Ekle</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            background-image: url('images/kitap_ekle.webp'); /* Resmin yolu burada */
            background-size: cover;
            background-position: center;
            height: 100vh;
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
            -webkit-backdrop-filter: blur(50px); /* Safari için */
            z-index: 0;
        }

        .container {
            position: relative;
            z-index: 1;
            width: 500px;
            margin: 80px auto;
            padding: 30px;
            background-color: #fffff0; 
            border-radius: 12px;
            box-shadow: 0 0 20px rgba(100, 70, 50, 0.9);
            text-align: center;
        }


        h2 {
            color: #5a3e2b;
            margin-bottom: 25px;
        }

        label {
            font-weight: bold;
            color: #6b4c3b;
        }

        input[type="text"],
        textarea {
            width: 90%;
            padding: 10px;
            margin-top: 18px;
            margin-bottom: 30px;
            border: 1px solid #b89d8b;
            border-radius: 8px;
            font-size: 14px;
            background-color: #fdf7f2;
        }

        input[type="submit"] {
            background-color: #8b5e3c;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #a9704d;
        }
    </style>
</head>
<body>
    <div class="blur-layer"></div>

    <div class="container">
        <h2>Kitap Ekle</h2>
        <form action="addBook" method="post">
            <label>Kitap Adı:</label><br>
            <input type="text" name="title" required><br>

            <label>Yazar:</label><br>
            <input type="text" name="author" required><br>

            <label>Açıklama:</label><br>
            <textarea name="description" rows="4" cols="30"></textarea><br>

            <input type="submit" value="Kaydet">
        </form>
    </div>
</body>
</html>
