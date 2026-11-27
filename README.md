# Kitap Köşem

**Kitap Köşem**, kullanıcıların kişisel kitap arşivlerini oluşturabildiği, yeni kitaplar ekleyebildiği, kitapları arayabildiği ve kitaplara puan verip yorum yapabildiği Java tabanlı bir web uygulamasıdır.

##  Kullanılan Teknolojiler

* **Backend:** Java Servlet, JSP (Jakarta EE / Java EE)
* **Frontend:** HTML5, CSS3
* **Veritabanı:** MySQL (JDBC)
* **Sunucu:** Apache Tomcat

## Öne Çıkan Özellikler

* **Kullanıcı Kimlik Doğrulama:** E-posta ve şifre ile giriş yapma, kayıt olma ve oturum (Session) yönetimi.
* **Kitap Arama ve Listeleme:** Kayıtlı kitaplar arasında isimle arama yapma ve tüm kitaplığı görüntüleme.
* **Kitap Ekleme:** Form doğrulama destekli arayüz üzerinden kitap adı, yazar ve açıklama bilgileriyle yeni kayıt oluşturma.
* **Detay, Puanlama ve Yorum:** Seçilen kitabın özetini inceleme, ortalama puanını görme ve kullanıcı yorumu ekleme.

---

## Uygulama Ekran Görüntüleri

### 1. Giriş Ekranı
Kullanıcıların e-posta ve şifre bilgileriyle sisteme giriş yapabildiği veya yeni hesap oluşturmak için kayıt sayfasına yönelebildiği oturum açma ekranı.

<img width="1470" height="818" alt="Ekran Resmi 2026-11-27 12 14 22" src="https://github.com/user-attachments/assets/9e6d3cfc-70e8-4d27-8361-88f37574ecff" />

### 2. Ana Sayfa (Karşılama & Arama Ekranı)
Oturum açan kullanıcıyı karşılayan; kitap adına göre hızlı arama yapılabilen ve **Kitap Ekle**, **Kitapları Görüntüle** ve **Çıkış Yap** işlemlerine erişim sunan ana ekran.

<img width="1466" height="807" alt="Ekran Resmi 2026-11-27 12 15 08" src="https://github.com/user-attachments/assets/9392f473-ae34-41d1-85d7-644406bfb33d" />

### 3. Kitap Ekleme Sayfası
Kullanıcıların kitap adı, yazar ve açıklama bilgilerini girerek kütüphaneye yeni kitap kaydedebildiği form ekranı.

<img width="1470" height="811" alt="Ekran Resmi 2026-11-27 12 15 33" src="https://github.com/user-attachments/assets/5a1269b6-cf05-43b3-9362-ed192e4ce836" />

### 4. Kitaplık (Tüm Kitaplar Listesi)
Veritabanında kayıtlı tüm kitapların yazar bilgileriyle birlikte listelendiği ve her kitap için detay sayfasına geçiş imkânı sunan katalog görünümü.

<img width="1470" height="790" alt="Ekran Resmi 2026-11-27 12 15 20" src="https://github.com/user-attachments/assets/502297ef-1873-4f2e-8ccf-bd3fe9164cc2" />

### 5. Kitap Detayı ve Yorumlar
Kitabın açıklamasının, ortalama yıldız puanının ve kullanıcı yorumlarının görüntülendiği; aynı zamanda yeni yorum gönderilebilen detay sayfası.

<img width="1470" height="814" alt="Ekran Resmi 2026-11-27 12 16 04" src="https://github.com/user-attachments/assets/3ee0f7bb-0a5b-40bc-99ba-19e8d96642a0" />

---

## Kurulum ve Çalıştırma

### 1. Ön Koşullar
Projeyi yerel ortamda çalıştırmak için aşağıdaki araçların kurulu olması gerekir:
* **JDK** (Java Development Kit — projenizle uyumlu sürüm, örn. JDK 17 veya 21)
* **MySQL Server** (8.x veya uyumlu sürüm) ve **MySQL JDBC Driver** (`mysql-connector-j`)
* **Apache Tomcat** (Servlet/JSP konteyneri)
* **IDE (İsteğe Bağlı):** Eclipse IDE for Enterprise Java and Web Developers

### 2. Depoyu Klonlama
Projeyi yerel makinenize indirin ve proje dizinine geçin:

```bash
git clone [https://github.com/pgzlll/KitapKosem.git](https://github.com/pgzlll/KitapKosem.git)
cd KitapKosem
