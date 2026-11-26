# Laporan Praktikum Pertemuan 11 — REST API

**Nama:** Fadhilah Ramadhan Arrayyan

**NIM:** 24011130518

**Program Studi:** D3 Manajemen Informatika

**Universitas:** Universitas Bani Saleh

## Gambaran Umum

Aplikasi Flutter ini berisi tiga latihan penggunaan REST API: mengambil data
dengan package `http` (Bagian A), melakukan operasi CRUD dengan Dio dan
Repository Pattern (Bagian B), serta memilih dan mengunggah foto profil
sebagai multipart request (Bagian C).

Laporan praktikum lengkap dalam format PDF tersedia di
[P11_24011130518_FadhilahRamadhanArrayyan.pdf](./P11_24011130518_FadhilahRamadhanArrayyan.pdf).

## Teknologi dan Menjalankan Aplikasi

- Flutter dan Dart
- `http` untuk request pada Latihan 7.1
- Dio untuk request Latihan 7.2 dan upload Latihan 7.3
- Riverpod untuk state management pada Latihan 7.2
- `image_picker` untuk memilih foto dari galeri atau kamera
- JSONPlaceholder sebagai API post dan Escuelajs sebagai endpoint upload foto

Jalankan proyek dari direktori ini:

```bash
flutter pub get
flutter run
```

Halaman utama menampilkan menu Latihan 7.1, 7.2, dan 7.3. Pilih menu untuk
membuka fitur yang bersangkutan.

## Bagian A — Latihan 7.1: HTTP

Bagian ini menggunakan `ApiService` dan package `http` untuk membaca data
dari JSONPlaceholder.

### Fitur

- Memuat daftar 100 post dan menampilkan badge User ID pada setiap post.
- Menyimpan `Future` daftar di state, sehingga rebuild tidak memicu request
  daftar berulang kali.
- Pull-to-refresh untuk memuat ulang daftar.
- Membuka detail post. Request detail post dan data user dijalankan paralel
  menggunakan `Future.wait`; detail menampilkan judul, isi, nama, email, dan
  perusahaan user.
- Menampilkan indikator loading serta tampilan error dengan tombol **Coba
  Lagi**.
- Memeriksa HTTP status secara eksplisit, karena package `http` tidak otomatis
  melempar exception untuk respons seperti 404.
- Menampilkan pesan yang mudah dipahami untuk koneksi offline, timeout, data
  tidak ditemukan, dan status server selain 200.

### Hasil Pengujian

| ID | Skenario | Hasil | Keterangan |
|---|---|---|---|
| A1 | Membuka daftar post | Berhasil | Daftar dan badge User ID tampil. |
| A2 | Menarik layar untuk refresh | Berhasil | Daftar dimuat ulang. |
| A3 | Membuka salah satu post | Berhasil | Detail post dan informasi user tampil. |
| A4 | Mematikan internet lalu mencoba lagi | Berhasil | Pesan “Tidak ada koneksi internet” dan tombol Coba Lagi ditampilkan. |

## Bagian B — Latihan 7.2: Dio, Riverpod, dan Repository

Bagian ini menggunakan Dio untuk request, Riverpod untuk mengelola state
daftar, serta interface `PostRepository` untuk memisahkan tampilan dari
sumber data.

### Fitur

- Menampilkan post dengan loading, error, tombol coba lagi, dan pull-to-refresh.
- Menampilkan log request melalui interceptor saat aplikasi dijalankan dalam
  mode debug.
- Menggunakan interceptor untuk menambahkan header `Authorization` contoh.
  Nilai token di proyek ini hanya demonstrasi, bukan kredensial autentikasi
  yang valid.
- Mendukung tambah, edit, dan hapus post. Perubahan state daftar diperbarui
  setelah operasi berhasil.
- Memvalidasi judul minimal 5 karakter dan isi yang tidak kosong sebelum
  submit.
- Menampilkan konfirmasi sebelum menghapus post serta SnackBar untuk
  keberhasilan atau error.
- Menyediakan `PostRepositoryImpl` untuk API dan `MockPostRepository` untuk
  penggunaan tanpa internet.

### Mode API dan Mode Mock

Mode data diatur oleh konstanta `pakaiMock` dalam
[`lib/latihan72_dio/post_provider.dart`](./lib/latihan72_dio/post_provider.dart).
Nilai saat ini `true`, sehingga aplikasi menggunakan mock dan dapat menjalankan
CRUD tanpa koneksi internet. Mock membuat data contoh di memori; perubahan mock
tidak disimpan ke server dan akan kembali ke data awal ketika aplikasi dimulai
ulang.

Untuk memakai JSONPlaceholder, ubah nilai `pakaiMock` menjadi `false`. API
JSONPlaceholder merupakan API contoh: operasi tulis dapat mengembalikan
respons sukses, tetapi data tidak benar-benar tersimpan secara permanen di
server. Pengujian error jaringan B7 juga perlu dilakukan dalam mode API
(`pakaiMock = false`), bukan saat mock aktif.

### Hasil Pengujian

| ID | Skenario | Hasil | Keterangan |
|---|---|---|---|
| B1 | Membuka Latihan 7.2 | Berhasil | Daftar post tampil; log Dio dapat dilihat di Debug Console pada mode debug. |
| B2 | Submit judul kurang dari 5 karakter | Berhasil | Validasi muncul sebelum request dilakukan. |
| B3 | Menambah post | Berhasil | Post baru muncul di urutan teratas dan notifikasi sukses tampil. |
| B4 | Mengedit post id 1 | Berhasil | Judul yang diubah tampil pada detail dan daftar. |
| B5 | Membatalkan konfirmasi hapus | Berhasil | Post tetap ada. |
| B6 | Mengonfirmasi penghapusan | Berhasil | Post hilang dari daftar. |
| B7 | Submit saat offline | Berhasil pada pengujian | Pesan error koneksi ditampilkan saat pengujian menggunakan mode API. Untuk mengulanginya sekarang, nonaktifkan mock. |
| B8 | Mengaktifkan mock tanpa internet | Berhasil | Data contoh tampil dan operasi CRUD mock berfungsi. |

## Bagian C — Latihan 7.3: Upload Foto

Bagian ini menyediakan alur memilih foto, melihat preview, memvalidasi ukuran,
dan mengirim foto sebagai multipart request.

### Fitur

- Memilih sumber foto dari **Kamera** atau **Galeri** menggunakan
  `image_picker`.
- Menampilkan preview foto berbentuk lingkaran serta tombol **Batal** dan
  **Simpan**.
- Membatasi ukuran foto maksimal 2 MB sebelum upload dimulai.
- Menampilkan progress upload berdasarkan jumlah byte terkirim dibagi jumlah
  byte total.
- Mengirim multipart dengan nama field `file` ke endpoint
  `https://api.escuelajs.co/api/v1/files/upload`.
- Menampilkan URL foto dari server pada profil setelah upload berhasil.

### Hasil Pengujian

| ID | Skenario | Hasil | Keterangan |
|---|---|---|---|
| C1 | Memilih foto dari galeri | Berhasil | Preview bulat serta tombol Batal dan Simpan tampil. |
| C2 | Memilih foto lebih dari 2 MB | Berhasil | File ditolak dengan pesan error sebelum request upload dimulai. |
| C3 | Mengambil foto dengan kamera lalu menyimpan | **Gagal** | Preview tampil, tetapi upload tidak selesai dan foto profil tidak berhasil diperbarui. |

### Penjelasan Kegagalan Upload Foto

Kegagalan terjadi pada komunikasi HTTPS dengan server upload
`api.escuelajs.co`, bukan pada pemilihan foto atau pembuatan preview. Error yang
ditemui adalah `HandshakeException`/kegagalan koneksi TLS. TLS harus berhasil
membuat koneksi aman dan memverifikasi sertifikat server sebelum data multipart
dapat dikirim. Karena proses handshake gagal, upload tidak dapat diselesaikan;
preview lokal tetap terlihat, tetapi foto belum tersimpan di server.

Penyebab pastinya tidak bisa dipastikan hanya dari pesan error tersebut.
Kemungkinan yang perlu diperiksa adalah rantai/konfigurasi sertifikat TLS
server, versi atau trust store sertifikat pada Android, serta jaringan yang
mengintersepsi koneksi HTTPS. Kegagalan ini berbeda dari pengujian tanpa
internet: ketika perangkat benar-benar offline aplikasi juga menampilkan
“Tidak ada koneksi internet”.

**Verifikasi sertifikat TLS tidak dimatikan atau dilewati** demi keamanan.
Untuk mencoba kembali, pastikan tanggal dan waktu Android benar, perbarui
Android System WebView/komponen sistem, coba jaringan lain yang tepercaya, lalu
ulang proses pilih foto dan simpan. Bila error TLS tetap muncul pada beberapa
jaringan, endpoint/server upload atau kompatibilitas TLS-nya perlu diperiksa;
perbaikannya tidak dapat dijamin hanya dari sisi aplikasi klien. Jangan
mengunggah foto sensitif ke layanan uji coba.

## Kesimpulan

Bagian A berhasil mengambil, memperbarui, dan menampilkan data post beserta
detail user serta menangani kondisi offline. Bagian B berhasil melakukan CRUD
dengan Repository Pattern dan mendukung mock offline; mode mock aktif secara
default pada kode saat ini. Bagian C berhasil memilih foto, menampilkan
preview, dan menolak file yang melebihi batas ukuran. Namun, skenario C3
**belum berhasil** karena koneksi TLS ke endpoint upload gagal, sehingga foto
tidak berhasil dikirim dan profil tidak diperbarui.
