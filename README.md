# 🎬 Cinetra — Aplikasi Penemuan TV Show (Flutter)

Aplikasi Flutter *data-driven* yang menampilkan, mencari, dan memfilter acara TV
menggunakan **[TVMaze API](https://www.tvmaze.com/api)** (Public API, gratis, **tanpa API key**).

Dibuat untuk memenuhi **UAS Lab. Pengembangan Aplikasi Mobile** — Program Studi
Sistem Informasi, Universitas Internasional Batam (UIB).

---

## ✅ Pemenuhan Persyaratan

### Project 1 — Data-Driven Architecture & Planning
| Persyaratan | Implementasi |
|---|---|
| **(a) Modular Folder Structure** | Kode dipecah ke `models/`, `services/`, `providers/`, `views/`, `widgets/`, `core/`. Logika API **terpisah penuh** dari UI. |
| **(b) Offline Readiness** | `CacheService` menyimpan data sukses terakhir via `shared_preferences`. Saat internet putus, aplikasi otomatis menampilkan data tersimpan + banner *"Mode offline"*. |
| **(c) Responsible Attitude** | `AppErrorView` menampilkan pesan ramah + ikon + tombol *Coba Lagi* — bukan kode error teknis. |

### Project 2 — Responsive Features & Code Consistency
| Persyaratan | Implementasi |
|---|---|
| **(1) Asynchronous Features** | Pencarian memakai `async/await` di `ApiService.searchShows()` dan ditunggu oleh **`FutureBuilder`** di `SearchView`. UI tidak *freeze* (+ *debounce* 450 ms). |
| **(2) Reusable Widgets** | 5 widget dapat dipakai ulang: `ShowCard`, `ShimmerGrid`, `AppErrorView`, `GenreFilter`, `SearchField`, `RatingBadge` — dipakai konsisten di beranda & pencarian. |
| **(3) Visual Consistency** | **Shimmer Effect** (`ShimmerGrid`) menjadi state loading yang sama di beranda dan pencarian. |

---

## 📁 Struktur Folder & Alasannya

```
lib/
├── main.dart                  # Titik masuk; mendaftarkan Provider di akar
├── core/
│   └── constants/
│       ├── api_constants.dart  # URL & endpoint API terpusat
│       └── app_theme.dart      # Tema gelap "cinema" terpusat (warna & teks)
├── models/
│   └── show_model.dart         # Model + parsing JSON (API & cache)
├── services/                   # === Lapisan DATA (tanpa UI) ===
│   ├── api_service.dart        # Semua pemanggilan HTTP ke TVMaze
│   └── cache_service.dart      # Baca/tulis cache (shared_preferences)
├── providers/
│   └── show_provider.dart      # State management (ChangeNotifier)
├── views/                      # === Lapisan UI (layar) ===
│   ├── home_view.dart          # Beranda (Provider + grid + filter)
│   ├── search_view.dart        # Pencarian (FutureBuilder + async)
│   └── detail_view.dart        # Detail show
└── widgets/                    # === Komponen UI reusable ===
    ├── show_card.dart
    ├── shimmer_grid.dart
    ├── app_error_view.dart
    ├── genre_filter.dart
    ├── search_field.dart
    └── rating_badge.dart
```

**Mengapa dipisah begini?** Setiap folder punya **satu tanggung jawab**
(*separation of concerns*). UI (`views`) tidak pernah memanggil `http` langsung —
hanya lewat `services`. Akibatnya, mengganti API atau mekanisme cache cukup
menyentuh `services/` tanpa membongkar layar. Inilah yang membuat fitur baru
bisa ditambah tanpa merusak yang lama.

---

## 🧠 Pilihan State Management: **Provider**

Saya memilih **Provider** (bukan Bloc/Riverpod/GetX) dengan alasan:

1. **Sesuai skala aplikasi.** State-nya tidak rumit (daftar show, genre terpilih,
   status loading/error). Provider menyelesaikannya tanpa *boilerplate* berlebih.
2. **Resmi & teruji.** Direkomendasikan tim Flutter, dokumentasinya melimpah,
   stabil untuk konteks akademik maupun produksi awal.
3. **Pemisahan UI–logika yang jelas.** `ShowProvider` (`ChangeNotifier`) menampung
   semua logika; `Consumer` di UI hanya *membaca* dan ikut membangun ulang saat
   `notifyListeners()` dipanggil. UI tetap "bodoh" (dumb) dan mudah diuji.
4. **Hemat resource.** Hanya bagian yang dibungkus `Consumer` yang di-*rebuild*,
   bukan seluruh layar.

> Pencarian sengaja memakai **`FutureBuilder` + `async/await`** (bukan Provider)
> untuk menunjukkan penguasaan **dua pola async berbeda** dalam satu aplikasi.

---

## 📸 Tampilan Aplikasi

| Beranda + Filter Genre | Pencarian (Async) | Detail Show |
|:---:|:---:|:---:|
| ![Beranda](screenshots/home_grid.png) | ![Pencarian](screenshots/search_results.png) | ![Detail](screenshots/detail.png) |
| **Loading (Shimmer)** | **Mode Offline (Cache)** | **Error Handling** |
| ![Shimmer](screenshots/home_shimmer.png) | ![Offline](screenshots/offline_banner.png) | ![Error](screenshots/error_view.png) |

---

## 🚀 Cara Menjalankan

Folder ini berisi `lib/` + `pubspec.yaml`. Untuk membuat scaffold platform
(android/ios/dll), jalankan:

```bash
# 1. Buat proyek Flutter baru
flutter create cinetra
cd cinetra

# 2. Ganti folder lib/ dan pubspec.yaml dengan file dari repo ini
# 3. Pasang dependency
flutter pub get

# 4. Jalankan
flutter run
```

Atau, jika sudah berada di dalam folder ini:
```bash
flutter create .      # regenerasi folder platform
flutter pub get
flutter run
```

**Dependency utama:** `http`, `provider`, `shared_preferences`, `shimmer`,
`cached_network_image`.

---

## 📦 Dibuat oleh
Derrick Winson Lie — Sistem Informasi, Universitas Internasional Batam (UIB).

**Repository:** https://github.com/winsonlee765-sketch/UAS-Lab-Mobdev
