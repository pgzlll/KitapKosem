<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Kitap Köşem</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Cinzel+Decorative&family=Cormorant+Garamond:wght@600&family=Crimson+Pro&family=Philosopher&family=Great+Vibes&display=swap" rel="stylesheet" />

    <style>
        .navbar-mistik {
            background-color: rgba(215, 188, 162, 0.3); /* Şeffaf kahverengi */
            backdrop-filter: blur(6px); /* Arka planı hafif bulanık yapar */
            -webkit-backdrop-filter: blur(10px); /* Safari için */
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.4);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .navbar-mistik .navbar-brand,
        .navbar-mistik .nav-link {
            color: #f5f5dc !important; /* Bej */
            font-family: 'Philosopher', sans-serif;
            font-size: 1rem;
            letter-spacing: 1px;
        }

        .navbar-mistik .nav-link:hover {
            color: #ffe082 !important; /* Altın sarısı */
            text-shadow: 0 0 8px rgba(255, 255, 200, 0.6);
        }

        body {
            margin: 0;
            padding-top: 70px; /* üstten boşluk */
            background-image: url('images/kitaplik.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-mistik fixed-top">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">Kitap Köşem</a>
    
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" 
            data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" 
            aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    
    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        
        <li class="nav-item">
          <a class="nav-link active" aria-current="page" href="#">Ana Sayfa</a>
        </li>

        <li class="nav-item">
          <a class="nav-link" href="bookList">Kitaplara Göz At</a>
        </li>

      </ul>
    </div>
  </div>
</nav>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
