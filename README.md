# 🐬 Sualingo API  
**Ruby on Rails (API Only) ile geliştirilen modern dil öğrenme backend’i**

Bu proje, Sualingo adlı dil öğrenme uygulamasının backend mimarisini oluşturmak için hazırlanmıştır.  
Uygulama; kullanıcı yönetimi, kurs – ders yapısı, ilerleme takibi ve oyunlaştırma (Badge sistemi) içerir.

## 🚀 Teknolojiler
- Ruby 3.4.7  
- Rails 8.1.1 (API Only)  
- SQLite3  
- ActiveRecord  
- BCrypt (Authentication)  

---

# 📌 Proje Mimarisi

Sualingo API beş temel modelden oluşur:

- **User** → kullanıcı kaydı, giriş, ders ilerlemeleri, rozetler  
- **Course** → dil kursları  
- **Lesson** → kurs içi içerik (subject, video, report, analysis)  
- **Progress** → kullanıcının ders ilerleme durumu  
- **Badge** → oyunlaştırma rozetleri  

---

# 🧩 UML Diyagramı

Aşağıdaki UML, sistemdeki model ilişkilerini göstermektedir:

```
[User|id;name;email;password_digest;created_at|register();login();enrollCourse();earnBadge();trackProgress()]
[Course|id;title;description;level;language;created_at|addLesson();updateCourse();removeLesson()]
[Lesson|id;subject;video_url;report;analysis;created_at|startLesson();completeLesson()]
[Badge|id;name;description;icon_url;requirement|assignToUser()]
[Progress|id;user_id;lesson_id;status;score;updated_at|updateStatus();updateScore()]

[User]1-0..*[Course]
[Course]1-0..*[Lesson]
[User]0..*-0..*[Badge]
[User]1-0..*[Progress]
[Lesson]1-0..*[Progress]
```

---

# 🔥 API Endpointleri

## 👤 **User**
| Method | Endpoint | Açıklama |
|-------|----------|----------|
| POST | `/users` | Yeni kullanıcı kaydı |
| GET | `/users/:id` | Kullanıcı bilgisi |
| POST | `/login` | Kullanıcı girişi |
| POST | `/users/:user_id/add_badge/:badge_id` | Kullanıcıya rozet ekleme |
| GET | `/users/:id/badges` | Kullanıcının rozetleri |

---

## 📚 **Course**
| Method | Endpoint | Açıklama |
|-------|----------|----------|
| GET | `/courses` | Tüm kurslar |
| GET | `/courses/:id` | Kurs detayları |
| POST | `/courses` | Yeni kurs oluşturma |
| PUT | `/courses/:id` | Kurs güncelleme |
| DELETE | `/courses/:id` | Kurs silme |

---

## 📘 **Lesson**
| Method | Endpoint | Açıklama |
|-------|----------|----------|
| GET | `/lessons/:id` | Ders detayı |
| POST | `/lessons` | Ders oluşturma |
| PUT | `/lessons/:id` | Ders güncelleme |
| DELETE | `/lessons/:id` | Ders silme |

---

## 🎯 **Progress**
| Method | Endpoint | Açıklama |
|-------|----------|----------|
| POST | `/progresses` | Ders ilerleme başlat/güncelle |
| PUT | `/progresses/:id` | Skor veya status güncelleme |

---

## 🏅 **Badge**
| Method | Endpoint | Açıklama |
|-------|----------|----------|
| GET | `/badges` | Tüm rozetler |
| POST | `/badges` | Yeni rozet oluşturma |

---

# 🛠 Kurulum

### 1. Repoyu klonla
```bash
git clone https://github.com/nisa439/sualingo_api.git
cd sualingo_api
```

### 2. Gerekli gem’leri yükle
```bash
bundle install
```

### 3. Veritabanını migrate et
```bash
rails db:migrate
```

### 4. Sunucuyu başlat
```bash
rails s
```

### ✔ API artık şurada çalışıyor:
```
http://127.0.0.1:3000
```

---

# 🧪 Postman Collection
Projenin tüm endpointleri Postman’da test edilmiştir.  
Uygulamanın backend akışı JSON tabanlıdır.





