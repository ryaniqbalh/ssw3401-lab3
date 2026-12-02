# Flutter Lab 2 dan Lab 3

Pakai satu proyek Flutter untuk kedua lab. Simpan satu commit dan satu rekaman saat Lab 2 selesai. Lanjutkan perubahan Lab 3 di proyek itu. Dengan cara ini, versi Lab 2 tetap bisa ditunjukkan jika dosen membuka pengumpulan kembali.

## 1. Jalankan proyek Flutter pertamamu

Di VS Code, buka folder tempat kamu biasa menyimpan tugas. Pilih **Terminal → New Terminal**. Jalankan perintah ini satu demi satu.

```powershell
flutter doctor
flutter devices
flutter create travel_lab
cd travel_lab
flutter run -d chrome
```

Chrome cocok untuk pengecekan awal jika muncul dalam daftar perangkat. Kalau memakai emulator Android, ganti `chrome` dengan ID emulator dari `flutter devices`. Ketika aplikasi contoh muncul, tekan `q` di terminal untuk menghentikannya. Buka folder **travel_lab** melalui **File → Open Folder**. File `pubspec.yaml` harus terlihat di dalamnya.

Khusus Lab 1, lembar dosen meminta satu tangkapan layar `flutter doctor` yang menunjukkan instalasi berhasil, seluruh desktop, dan waktu pada desktop. Simpan gambar aslinya untuk diunggah terpisah. Task 2 Lab 1 memakai aplikasi Android native dan meminta source code serta rekaman emulator.

## 2. Bangun dan pahami versi Lab 2

Gunakan file di paket ini sebagai pembanding ketika mengikuti video. Untuk mencoba contohnya di proyek **travel_lab** yang baru dibuat, salin folder `lib`, `assets`, dan `test` dari paket ke dalam `travel_lab`. Izinkan penggantian file contoh bawaan di proyek baru tersebut. Ketiga folder harus sejajar dengan `pubspec.yaml`.

| Urutan belajar | Buka file | Apa yang perlu kamu coba |
| --- | --- | --- |
| 1. Navigasi | `lib/main.dart` | Cocokkan urutan empat item menu dengan daftar `_pages`. Saat tombol diketuk, `setState` menyimpan indeks baru, lalu `Scaffold` menampilkan halaman pada indeks itu. |
| 2. Beranda | `lib/home_screen.dart` | Temukan `Row` yang menaruh judul dan logo berdampingan. Ubah teks judul, lalu lihat perubahan di aplikasi. |
| 3. Gaya | `lib/app_styles.dart` | Ubah satu warna. Perhatikan bagian Home dan menu yang menggunakan warna tersebut. |
| 4. Gambar lokal | `assets/images/jelajah.png` | Cocokkan nama file dengan `Image.asset` di Home dan dengan pengaturan di bawah. |

Di `pubspec.yaml`, cari bagian **flutter:** yang memuat `uses-material-design: true`. Tambahkan entri `assets` di bagian itu. Apabila daftar `assets` sudah ada, tambahkan path ke dalam daftar yang sama.

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/images/jelajah.png
```

Jalankan dari folder `travel_lab`.

```powershell
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

**Tanda berhasil.** Home menampilkan “Jelajah”, “Book tickets”, dan gambar logo J. Ketuk Search, Tickets, Profile, lalu Home lagi. Isi halaman harus ikut berubah, dan logo harus muncul lagi ketika kembali. Bila Flutter menulis `Unable to load asset`, cocokkan ejaan path dan indentasi YAML, lalu hentikan dan jalankan ulang aplikasi.

**Rekaman Lab 2.** Mulai dari Home, tunjukkan gambar, pindah tab, lalu kembali ke Home. Simpan sebagai `Lab2.mp4` sebelum melanjutkan. Lembar Lab 2 menunjuk bab **02:56:55**, lalu meminta demonstrasi hasil tutorial sampai **03:03:00**. Angka itu penanda posisi di video tutorial.

Video untuk tahap ini tersedia pada [navigasi bawah, 01:14:53](https://www.youtube.com/watch?v=DsTMhjaRQws&t=4493s), [Home, 02:03:22](https://www.youtube.com/watch?v=DsTMhjaRQws&t=7402s), dan [gambar, 02:56:55](https://www.youtube.com/watch?v=DsTMhjaRQws&t=10615s).

## 3. Simpan versi Lab 2 ke GitHub

Gunakan repositori publik yang kamu buat untuk proyek Flutter ini. Jika proyek ini belum punya repo GitHub, buat repo publik kosong bernama `travel_lab` melalui GitHub. Dalam terminal proyek, jalankan `git status`. Hanya jika folder belum menjadi repo Git, jalankan `git init -b main`. Periksa daftar file yang akan disimpan, lalu buat commit.

```powershell
git status --short
git add .
git commit -m "Lab 2 - build home, navigation and image asset"
git remote -v
git branch --show-current
```

Jika `origin` belum terdaftar, salin URL HTTPS repo milikmu dari GitHub. Pada perintah berikut, ganti `USERNAME` dengan username milikmu. Jika `origin` sudah benar, langsung ke perintah push.

```powershell
git remote add origin https://github.com/USERNAME/travel_lab.git
git push -u origin main
```

Gunakan nama branch aktifmu bila berbeda dari `main`. Buka GitHub, pastikan folder `lib` dan commit Lab 2 terlihat, lalu salin tautan commit tersebut untuk arsip Lab 2.

## 4. Lanjutkan Lab 3 dalam proyek yang sama

Ikuti [video mulai 03:03:00](https://www.youtube.com/watch?v=DsTMhjaRQws&t=10980s) hingga selesai. Nama file berikut adalah saran agar perubahan kecil dan mudah diuji.

| Video | Yang dikerjakan | Cara mengecek |
| --- | --- | --- |
| [03:03:35](https://www.youtube.com/watch?v=DsTMhjaRQws&t=11015s) | Pindahkan path logo ke konstanta di `lib/app_media.dart`. Tambahkan kotak pencarian dan widget judul bagian yang bisa dipakai untuk tiket maupun hotel. | Logo tetap tampil. Dua bagian Home menggunakan widget judul yang sama. |
| [03:59:13](https://www.youtube.com/watch?v=DsTMhjaRQws&t=14353s) | Buat widget `TicketView` untuk kode asal, tujuan, tanggal, dan jam. Gunakan `Row` dan `Expanded` untuk sisi kiri dan kanan. `LayoutBuilder` membantu menentukan jumlah garis putus-putus sesuai lebar, sedangkan `Stack` menempatkan ikon pesawat di atasnya. | Persempit jendela. Kode bandara dan garis tiket tetap berada di dalam kartu. |
| [06:04:07](https://www.youtube.com/watch?v=DsTMhjaRQws&t=21847s) | Simpan sedikitnya dua tiket contoh yang berbeda dalam sebuah list berisi map. Pakai satu `TicketView` untuk menampilkan keduanya. Sambungkan tombol **View all** ke daftar tiket. | Ubah jam pada satu data. Hanya kartu yang bersangkutan yang ikut berubah. |
| [07:19:25](https://www.youtube.com/watch?v=DsTMhjaRQws&t=26365s) | Tambahkan kartu hotel di Home. Lanjut ke [Search, 07:42:20](https://www.youtube.com/watch?v=DsTMhjaRQws&t=27740s). Buat tab tiket dan hotel, baris asal/tujuan, tombol pencarian, dan kartu promosi seperti yang dijelaskan. | Buka Search dari menu bawah. Hubungkan tombol pencarian ke daftar yang sesuai agar alurnya bisa didemokan. |
| [09:05:58](https://www.youtube.com/watch?v=DsTMhjaRQws&t=32758s) | Bangun layar detail tiket. Pada [10:36:32](https://www.youtube.com/watch?v=DsTMhjaRQws&t=38192s), teruskan indeks tiket yang dipilih saat berpindah layar dan gunakan datanya di halaman tujuan. | Ketuk tiket kedua. Cocokkan tujuan, tanggal, dan jam dengan kartu kedua, lalu tekan Back. |
| [10:53:58](https://www.youtube.com/watch?v=DsTMhjaRQws&t=39238s) | Sambungkan **View all** hotel ke `GridView.builder`. Buka hotel terpilih dalam `CustomScrollView` yang menampilkan foto dan judulnya. Ikuti juga latihan pada [11:39:04](https://www.youtube.com/watch?v=DsTMhjaRQws&t=41944s) hingga bagian terakhir tentang tombol kembali. | Ketuk hotel kedua, cocokkan judul dan gambar, gulir detail, lalu kembali ke grid. |

**Contoh data latihan.** Di `lib/travel_data.dart`, dua rute dengan tujuan dan jam berbeda membuat kesalahan pemilihan kartu mudah terlihat. Angka berikut adalah data demo.

```dart
const flights = <Map<String, String>>[
  {'from': 'KUL', 'to': 'CGK', 'date': '12 Dec', 'time': '08:30'},
  {'from': 'KUL', 'to': 'SIN', 'date': '13 Dec', 'time': '14:15'},
];
```

Di `ListView.builder`, atur `itemCount: flights.length`. Berikan `flights[index]` kepada kartu. Untuk alur detail, daftarkan route `/ticket` di `MaterialApp.routes`, kemudian kirim indeks dari kartu yang diketuk. Di halaman tujuan, baca argumen melalui `ModalRoute.of(context)?.settings.arguments` dan gunakan indeks yang valid. Jika kelak menambahkan filter, teruskan indeks data asli atau ID tiket agar hasil pencarian membuka detail yang tepat.

```dart
onTap: () {
  Navigator.pushNamed(context, '/ticket', arguments: index);
},
```

## 5. Rekam dan kumpulkan Lab 3

1. Sesuaikan pemeriksaan teks di `test/widget_test.dart` setelah mengganti halaman contoh dengan layar Lab 3. Jalankan `flutter analyze` dan `flutter test`, lalu uji alur Home → daftar tiket → tiket kedua → Back. Uji juga Search dan Home → daftar hotel → hotel kedua → gulir → Back.
2. Rekam alur tersebut sebagai `Lab3.mp4`. Sebutkan satu konsep sambil memperlihatkan hasilnya. Misalnya, tunjukkan bahwa tujuan berubah karena halaman detail menerima indeks tiket yang kamu ketuk.
3. Setelah perubahan tersimpan, jalankan `git status --short`, `git add .`, `git commit -m "Lab 3 - add ticket search and hotel navigation"`, lalu `git push`. Pastikan commit terbaru dan aset terlihat di branch yang dibuka dosen.
4. Buka tautan repo pada jendela privat untuk mengecek akses publik. Di PutraBLAST Lab 3, tempel **URL repo publik** ke kotak teks dan **unggah screencast Lab 3**. Buka kembali halaman tugas untuk melihat status pengiriman. Sisakan waktu sebelum pukul 23.00 untuk unggahan dan pengecekan.

Rujukan teknis tambahan tersedia di [Flutter CLI](https://docs.flutter.dev/reference/flutter-cli), [Flutter assets](https://docs.flutter.dev/ui/assets/assets-and-images) dan [panduan GitHub untuk proyek lokal](https://docs.github.com/en/migrations/importing-source-code/using-the-command-line-to-import-source-code/adding-locally-hosted-code-to-github).
