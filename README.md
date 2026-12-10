# Never Expired – Aplikasi User (Flutter)

Aplikasi pengingat kedaluwarsa barang & dokumen untuk pribadi dan UMKM.
Backend: Firebase project `expiring-products`.

**Arsitektur, struktur data Firestore, dan alur fitur:** [ARSITEKTUR.md](https://github.com/andreasbnis/never-expired-backend/blob/main/docs/ARSITEKTUR.md)
(di repo `never-expired-backend`).

## Setup laptop

1. Flutter 3.50 (stable), Android SDK, Java 17.
2. `flutter pub get`
3. File `android/app/google-services.json` diminta ke pemilik project (tidak ada di repo publik
   bila repo dibuka untuk umum).
4. Sambungkan HP Android (USB debugging), lalu `flutter run` (debug) atau
   `flutter run --release` (uji performa & notifikasi).

## Struktur folder

| Path | Isi |
| --- | --- |
| `lib/features/<fitur>/` | Satu folder per fitur: `data`, `domain`, `presentation` |
| `lib/core/` | Layanan bersama: ruang Pribadi/UMKM (`space`), pengingat, keamanan (PIN, perangkat), l10n, router |
| `lib/shared/` | Widget, konfigurasi warna/rute, ekstensi |
| `lib/service_locator.dart` | Pendaftaran dependency (get_it) |
| `lib/core/l10n/` | Teks ID/EN: ubah `app_id.arb` + `app_en.arb`, lalu `flutter gen-l10n` dan commit hasilnya |
| `android/app/proguard-rules.pro` | Aturan R8; jangan dihapus |

## Alur kerja

- Buat branch → Pull Request → CI `Cek kode` (`flutter analyze`) harus hijau → review → merge.
- Sebelum PR: `flutter analyze` tanpa error.
- Koleksi Firestore baru wajib ditambahkan ke `firestore.rules` di repo backend.

## Rilis

Keystore rilis (`.jks`) dan `android/key.properties` **tidak** ada di repo (diabaikan
`.gitignore`) dan hanya disimpan pemilik. Jangan pernah commit atau mengirimkannya.
