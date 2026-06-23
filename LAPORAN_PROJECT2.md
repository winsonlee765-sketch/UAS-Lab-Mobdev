# Laporan Singkat — Project 2: Responsive Features & Code Consistency

**Mata Kuliah:** Lab. Pengembangan Aplikasi Mobile
**Aplikasi:** Cinetra (Flutter + TVMaze API)
**Nama:** Derrick Winson Lie — Sistem Informasi, UIB

---

## 1. Fitur yang Dibangun

### a. Search (Pencarian Asynchronous)
Pencarian memanggil endpoint `/search/shows` TVMaze menggunakan `async/await` di
dalam `ApiService.searchShows()`, lalu ditunggu oleh **`FutureBuilder`** pada
`SearchView`. UI tetap responsif karena proses jaringan berjalan di luar *main
thread* dan ditambah **debounce 450 ms** sehingga API tidak dipanggil pada setiap
ketukan tombol — hanya saat pengguna berhenti mengetik.

> *[Sisipkan Screenshot 1: Layar pencarian dengan hasil]*
>
> *[Sisipkan Screenshot 2: Layar pencarian saat loading (shimmer)]*

### b. Filter (berdasarkan Genre)
Chip genre (`GenreFilter`) menyaring hasil secara langsung. Di beranda, filter
dikelola oleh `ShowProvider`; di pencarian, filter diterapkan ke hasil API.

> *[Sisipkan Screenshot 3: Beranda dengan chip genre aktif]*

### c. Loading State Kreatif (Shimmer Effect)
Komponen `ShimmerGrid` menampilkan kerangka kartu berkilau saat data diambil,
memberi transisi mulus menuju konten asli.

> *[Sisipkan Screenshot 4: Efek shimmer di beranda]*

### d. Offline & Error Handling
Saat internet putus, aplikasi menampilkan data tersimpan terakhir + banner
*"Mode offline"*. Bila benar-benar gagal tanpa cache, `AppErrorView` menampilkan
pesan ramah dengan tombol *Coba Lagi*.

> *[Sisipkan Screenshot 5: Banner mode offline]*
> *[Sisipkan Screenshot 6: Tampilan error ramah]*

---

## 2. Bagaimana Kode Tetap Terorganisir
### (Sehingga fitur baru bisa ditambah tanpa merusak yang lama)

**1. Pemisahan lapisan (separation of concerns).** Kode dibagi per tanggung
jawab: `models/` (struktur data), `services/` (jaringan + cache), `providers/`
(state), `views/` (layar), dan `widgets/` (komponen UI). UI **tidak pernah**
memanggil `http` langsung — selalu lewat `ApiService`. Jadi mengganti API atau
menambah endpoint cukup menyentuh `services/` tanpa membongkar layar mana pun.

**2. Reusable Widgets.** Komponen seperti `ShowCard`, `ShimmerGrid`,
`AppErrorView`, dan `GenreFilter` ditulis sekali lalu dipakai berulang di beranda
maupun pencarian. Mengubah desain kartu cukup di `show_card.dart`, dan perubahan
otomatis konsisten di seluruh aplikasi.

**3. Konstanta terpusat.** URL API ada di `api_constants.dart`, warna & gaya
teks di `app_theme.dart`. Tidak ada nilai "ajaib" (*magic value*) yang tersebar,
sehingga perubahan global dilakukan di satu tempat.

**4. State terisolasi.** Seluruh logika status (loading/sukses/error/offline)
hidup di `ShowProvider`. UI hanya membaca melalui `Consumer`. Karena UI "bodoh",
menambah fitur baru jarang menimbulkan efek samping pada fitur lama.

**Kesimpulan:** struktur modular + komponen reusable + state terisolasi membuat
basis kode mudah diperluas (misalnya menambah fitur *favorite* atau *pagination*)
tanpa menyentuh, apalagi merusak, fitur yang sudah ada.
