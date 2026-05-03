# 📱 BrisLearn – Smart Learning App

Aplikasi manajemen catatan belajar berbasis Flutter + Firebase dengan sentuhan fitur AI.

---

## ✨ Fitur Utama

| Fitur | Deskripsi |
|-------|-----------|
| 🔐 Authentication | Login, Register, Logout via Firebase Auth |
| ➕ Create | Tambah catatan belajar baru |
| 👀 Read | Lihat daftar semua catatan |
| ✏️ Update | Edit catatan yang sudah ada |
| ❌ Delete | Hapus catatan |
| 🔍 Search | Cari catatan berdasarkan judul/deskripsi |
| 🤖 AI Suggestion | Generate ringkasan dari materi |
| 🏷️ Kategori | Kelompokkan catatan berdasarkan mata pelajaran |

---

## 🗂️ Struktur Project

```
lib/
 ├── models/
 │     └── note_model.dart          # Model data catatan
 ├── services/
 │     ├── auth_service.dart        # Firebase Authentication
 │     └── firestore_service.dart   # CRUD Firestore
 ├── screens/
 │     ├── login_page.dart          # Halaman login
 │     ├── register_page.dart       # Halaman register
 │     ├── home_page.dart           # Halaman utama (list catatan)
 │     └── form_page.dart           # Form tambah/edit catatan
 ├── firebase_options.dart          # Konfigurasi Firebase
 └── main.dart                      # Entry point app
```

---

## 🚀 Cara Menjalankan Project

### 1. Prerequisites

- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0
- Android Studio / VS Code
- Node.js (untuk FlutterFire CLI)
- Akun Firebase

### 2. Clone / Download Project

```bash
cd your_workspace
# Buka project di editor
```

### 3. Setup Firebase

```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Login ke Firebase
firebase login

# Configure Firebase untuk project ini
flutterfire configure
# Pilih project Firebase kamu → akan generate firebase_options.dart otomatis
```

### 4. Aktifkan Firebase Services

Di [Firebase Console](https://console.firebase.google.com):
1. **Authentication** → Sign-in method → Email/Password → Enable
2. **Firestore Database** → Create database → Start in test mode
3. **Firestore Rules** → Set ke rules berikut:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /learning_notes/{noteId} {
      allow read, write: if request.auth != null 
        && request.auth.uid == resource.data.user_id;
      allow create: if request.auth != null
        && request.resource.data.user_id == request.auth.uid;
    }
  }
}
```

### 5. Install Dependencies

```bash
flutter pub get
```

### 6. Jalankan App

```bash
# Pastikan emulator/device sudah terhubung
flutter devices

# Run
flutter run
```

---

## 🏗️ Build APK (Release)

```bash
# Build APK
flutter build apk --release

# APK tersimpan di:
# build/app/outputs/flutter-apk/app-release.apk
```

---

## 📤 Deploy ke Play Store

1. **Buat keystore** untuk signing APK:
```bash
keytool -genkey -v -keystore ~/upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias upload
```

2. **Buat file** `android/key.properties`:
```properties
storePassword=<PASSWORD>
keyPassword=<KEY_PASSWORD>
keyAlias=upload
storeFile=<PATH_TO_KEYSTORE>
```

3. **Edit** `android/app/build.gradle` untuk menambahkan signing config.

4. **Build App Bundle:**
```bash
flutter build appbundle --release
```

5. **Upload** ke [Google Play Console](https://play.google.com/console).

---

## 🧪 Firestore Data Structure

Collection: `learning_notes`

| Field | Type | Deskripsi |
|-------|------|-----------|
| `title` | String | Judul catatan |
| `description` | String | Isi/materi catatan |
| `category` | String | Kategori mata pelajaran |
| `created_at` | Timestamp | Waktu dibuat |
| `user_id` | String | UID user pemilik |

---

## 🛠️ Tech Stack

- **Flutter** 3.x
- **Firebase Authentication**
- **Cloud Firestore**
- **Google Fonts** (Poppins)

---

## 👨‍💻 Developer

**BrisLearn** – Smart Learning App  
Dibuat dengan ❤️ menggunakan Flutter & Firebase
