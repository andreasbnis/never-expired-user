// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get onboardingItemFirstTitle =>
      'Catat tanggal kadaluwarsa produk Anda';

  @override
  String get onboardingItemFirstDescription =>
      'Anda dapat mencatat tanggal kadaluwarsa produk Anda dan mendapatkan notifikasi kapan kadaluwarsanya.';

  @override
  String get onboardingItemSecondTitle =>
      'Kelompokkan produk Anda dengan mudah';

  @override
  String get onboardingItemSecondDescription =>
      'Anda dapat mengelompokkan produk Anda berdasarkan kategori dan mengaksesnya dengan mudah.';

  @override
  String get onboardingItemThirdTitle => 'Dapatkan notifikasi kadaluwarsa';

  @override
  String get onboardingItemThirdDescription =>
      'Anda bisa mendapatkan notifikasi ketika produk Anda kedaluwarsa.';

  @override
  String get next => 'Selanjutnya';

  @override
  String get signUp => 'Daftar';

  @override
  String get iHaveAnAccount => 'Saya sudah memiliki akun';

  @override
  String get name => 'Nama';

  @override
  String get namePlaceholder => 'Masukkan nama Anda';

  @override
  String get email => 'Email';

  @override
  String get emailPlaceholder => 'Masukkan email Anda';

  @override
  String get password => 'Kata Sandi';

  @override
  String get passwordPlaceholder => 'Masukkan kata sandi Anda';

  @override
  String get confirmPassword => 'Konfirmasi Kata Sandi';

  @override
  String get confirmPasswordPlaceholder => 'Konfirmasi kata sandi Anda';

  @override
  String get bySigningUp => 'Dengan mandaftar';

  @override
  String get youAgreeToThe => 'Kamu setuju dengan';

  @override
  String get agreeAndSignUp => 'Setuju dan Daftar';

  @override
  String get confirm => 'Konfirmasi';

  @override
  String get cancel => 'Batal';

  @override
  String get cannotBeEmpty => 'Tidak boleh kosong';

  @override
  String get invalidEmail => 'Email tidak valid';

  @override
  String get passwordsMustBe6Characters => 'Kata sandi minimal 6 karakter';

  @override
  String get passwordMustContainLetter => 'Kata sandi harus mengandung huruf';

  @override
  String get passwordMustContainNumber => 'Kata sandi harus mengandung angka';

  @override
  String get passwordsDoNotMatch => 'Kata sandi tidak cocok';

  @override
  String get signUpSuccess => 'Pendaftaran berhasil';

  @override
  String get signUpError => 'Pendaftaran gagal';

  @override
  String get checkEmailConfirmation =>
      'Silakan cek email Anda untuk konfirmasi';

  @override
  String get signIn => 'Masuk';

  @override
  String get canNotSignIn => 'Tidak bisa masuk';

  @override
  String get iDontHaveAnAccount => 'Saya tidak memiliki akun';

  @override
  String get signInSuccess => 'Berhasil masuk';

  @override
  String get signInError => 'Gagal masuk';

  @override
  String get resetPassword => 'Atur ulang kata sandi';

  @override
  String get sendResetPasswordEmail => 'Kirim email atur ulang';

  @override
  String get resetPasswordLinkSentSuccess =>
      'Tautan atur ulang kata sandi terkirim';

  @override
  String get resetPasswordLinkSentError =>
      'Tautan atur ulang kata sandi gagal dikirim';

  @override
  String get changePassword => 'Ubah kata sandi';

  @override
  String get changePasswordSuccess => 'Kata sandi berhasil diubah';

  @override
  String get changePasswordError => 'Kata sandi gagal diubah';

  @override
  String get dataNotFound => 'Data tidak ditemukan';

  @override
  String get ifDataExistWillShowHere =>
      'Jika data tersedia akan ditampilkan di sini';

  @override
  String get somethingWentWrong => 'Ada yang salah';

  @override
  String get pleaseTryAgainLater => 'Silakan coba lagi nanti';

  @override
  String productNotFound(String productName) {
    return '$productName tidak ditemukan';
  }

  @override
  String get notFound => 'Tidak ditemukan';

  @override
  String get product => 'Produk';

  @override
  String get checkingProduct => 'Memeriksa produk';

  @override
  String get scanProduct => 'Scan Produk';

  @override
  String get addNewProduct => 'Tambah produk baru';

  @override
  String get addProduct => 'Tambah produk';

  @override
  String get photos => 'Foto';

  @override
  String get details => 'Detail';

  @override
  String get quantityAndExpirationDate => 'Jumlah dan Tanggal Kedaluwarsa';

  @override
  String get reviewAndConfirmation => 'Tinjauan dan Konfirmasi';

  @override
  String get saveData => 'Simpan data';

  @override
  String get back => 'Kembali';

  @override
  String areYouSureWantSave(String item) {
    return 'Apakah Anda yakin ingin menyimpan $item ini';
  }

  @override
  String get makeSureDataIsCorrect => 'Pastikan data Anda sudah benar';

  @override
  String get submit => 'Kirim';

  @override
  String get areYouSureWantBack =>
      'Apakah Anda yakin ingin menutup halaman ini';

  @override
  String get allYourFilledDataWillBeLose =>
      'Semua data yang Anda isi akan hilang';

  @override
  String get successSubmitNewProduct => 'Berhasil mengirimkan produk baru';

  @override
  String get weWillReviewYourProduct =>
      'Produk yang kamu tambahkan akan segera kami review';

  @override
  String failed(String item) {
    return 'Gagal $item';
  }

  @override
  String get submitProduct => 'menambahkan produk';

  @override
  String get frontPhoto => 'Foto Depan';

  @override
  String get backPhoto => 'Foto Belakang';

  @override
  String get photosRequired => 'Foto depan dan belakang wajib diisi';

  @override
  String get addNewPhoto => 'Tambah foto baru';

  @override
  String get selectPhotoFrom => 'Pilih sumber gambar';

  @override
  String get camera => 'Kamera';

  @override
  String get gallery => 'Gallery';

  @override
  String get barcodeNumber => 'Nomor barcode';

  @override
  String get inputBarcodeNumber => 'Masukkan nomor barcode';

  @override
  String get category => 'Kategori';

  @override
  String get selectCategory => 'Pilih kategori';

  @override
  String get title => 'Judul';

  @override
  String get inputTitle => 'Masukkan judul';

  @override
  String get description => 'Deskripsi';

  @override
  String get inputDescription => 'Masukkan deskripsi';

  @override
  String get optional => 'Opsional';

  @override
  String get weightPerItem => 'Berat per produk';

  @override
  String get inputWeight => 'Input berat';

  @override
  String get weightUnit => 'Satuan berat';

  @override
  String get inputWeightUnit => 'Masukkan satuan';

  @override
  String get location => 'Lokasi';

  @override
  String get selectLocation => 'Pilih lokasi';

  @override
  String get quantity => 'Kuantitas';

  @override
  String get inputQuantity => 'Masukkan kuantitas';

  @override
  String get expirationDate => 'Tanggal kadaluwarsa';

  @override
  String get selectDate => 'Pilih tanggal';

  @override
  String get weekUnit => 'M';

  @override
  String get monthUnit => 'B';

  @override
  String get yearUnit => 'T';

  @override
  String get onlyNumber => 'hanya angka yang diperbolehkan';

  @override
  String get historySubmitNewProduct => 'Riwayat submit produk baru';

  @override
  String get productDetails => 'Detail Produk';

  @override
  String areYouSureWantDelete(String item) {
    return 'Apakah Anda yakin ingin menghapus $item ini';
  }

  @override
  String success(String item) {
    return 'Berhasil $item';
  }

  @override
  String get delete => 'mengahpus';

  @override
  String failedDelete(String item) {
    return 'Gagal menghapus $item';
  }

  @override
  String get afterDeletingThis =>
      'Setelah menghapus ini, semua data pengguna akan dihapus secara permanen';

  @override
  String get settings => 'Pengaturan';

  @override
  String get notifications => 'Notifikasi';

  @override
  String get displays => 'Tampilan';

  @override
  String get logout => 'Keluar';

  @override
  String get areYouSureWantLogout => 'Apakah Anda yakin ingin keluar';

  @override
  String get youWillLogoutFromThisAccount => 'Anda akan keluar dari akun ini';

  @override
  String get productLocations => 'Lokasi produk';

  @override
  String get getProducts => 'mendapatkan produk';

  @override
  String get welcomeBack => 'Selamat datang kembali';

  @override
  String get searchProducts => 'Cari produk';

  @override
  String get reset => 'Atur ulang';

  @override
  String get apply => 'Terapkan';

  @override
  String get filter => 'Filter';

  @override
  String get sort => 'Urutkan';

  @override
  String get yourProducts => 'Produk kamu';

  @override
  String get status => 'Status';

  @override
  String get addProductLocation => 'Tambah lokasi produk';

  @override
  String get editProductLocation => 'Ganti lokasi produk';

  @override
  String get save => 'Simpan';

  @override
  String get inputLocation => 'Masukkan lokasi';

  @override
  String get displaySettings => 'Pengaturan Tampilan';

  @override
  String get language => 'Bahasa';

  @override
  String get localLanguage => 'Bahasa lokal';

  @override
  String get showLocalLanguageBasedOn =>
      'Tampilkan bahasa berdasarkan bahasa lokal Anda';

  @override
  String get selectLanguage => 'Pilih Bahasa';

  @override
  String get changeLanguage => 'Ganti bahasa';

  @override
  String get loading => 'Memuat';

  @override
  String get all => 'Semua';

  @override
  String get latestUpdated => 'Terbaru diperbarui';

  @override
  String get soonest => 'Paling cepat';

  @override
  String get oldest => 'Terlama';

  @override
  String get editQuantity => 'Ganti Kuantitas';

  @override
  String get confirmChangeQuantity => 'Konfirmasi ganti kuantitas';

  @override
  String get deleteProductBecauseQuantityLessThanOne =>
      'Jumlahnya 0, batch ini akan dipindah ke arsip';

  @override
  String get cannotStartWithZero => 'Tidak bisa dimulai dengan 0';

  @override
  String get refreshTheProducts =>
      'Refresh produk untuk melihat produk terbaru';

  @override
  String get pleaseTypeSomething => 'Silakan ketik sesuatu';

  @override
  String get allDataHaveBeenLoaded => 'Semua data telah dimuat';

  @override
  String get loadFailed => 'Pemuatan gagal';

  @override
  String get releaseToLoadMore => 'Lepaskan untuk memuat lebih banyak';

  @override
  String get pullUpLoad => 'Tarik memuat';

  @override
  String get refreshCompleted => 'Penyegaran selesai';

  @override
  String get batchCode => 'Kode batch';

  @override
  String get stockOut => 'Stok Keluar';

  @override
  String get quantityToTake => 'Jumlah yang dikeluarkan';

  @override
  String get reason => 'Alasan';

  @override
  String get reasonUsed => 'Terpakai';

  @override
  String get reasonSold => 'Terjual';

  @override
  String get reasonDiscarded => 'Dibuang';

  @override
  String get reasonDamaged => 'Rusak';

  @override
  String get reasonLost => 'Hilang';

  @override
  String get reasonWrongInput => 'Salah input';

  @override
  String get selectReason => 'Kenapa jumlahnya berkurang?';

  @override
  String get fefoSuggestion => 'Yang paling cepat kedaluwarsa diambil lebih dulu. Jumlahnya bisa diubah.';

  @override
  String get useFefoSuggestion => 'Pakai saran';

  @override
  String get remaining => 'Sisa';

  @override
  String get takeFromBatch => 'Ambil';

  @override
  String get allocationMismatch => 'Total yang diambil harus sama dengan jumlah';

  @override
  String get quantityExceedsStock => 'Jumlah melebihi stok yang ada';

  @override
  String get noActiveBatches => 'Tidak ada batch aktif';

  @override
  String get totalStock => 'Total stok';

  @override
  String get summary => 'Ringkasan';

  @override
  String get inventory => 'Inventaris';

  @override
  String get totalItems => 'Total Item';

  @override
  String get uniqueProducts => 'Produk unik';

  @override
  String get totalBatches => 'Total Batch';

  @override
  String get activeBatches => 'Batch aktif';

  @override
  String get attention => 'Perhatian';

  @override
  String get recall => 'Recall';

  @override
  String get expiredLast7Days => 'Expired (7 hari)';

  @override
  String get within0To7Days => '0–7 hari';

  @override
  String get within8To30Days => '8–30 hari';

  @override
  String get minimumStock => 'Stok minimum';

  @override
  String get nearestExpiry => 'Kedaluwarsa Terdekat';

  @override
  String get seeAll => 'Lihat semua';

  @override
  String get quickAccess => 'Akses Cepat';

  @override
  String get stockIn => 'Stok Masuk';

  @override
  String get scan => 'Scan';

  @override
  String get recentActivity => 'Aktivitas Terakhir';

  @override
  String get last3Days => '3 hari';

  @override
  String get noActivity => 'Belum ada aktivitas';

  @override
  String get expiredTag => 'Kedaluwarsa';

  @override
  String get today => 'Hari ini';

  @override
  String get days => 'hari';

  @override
  String get movementIn => 'Masuk';

  @override
  String get movementOut => 'Keluar';

  @override
  String get movementAdjust => 'Penyesuaian';

  @override
  String get selectProduct => 'Pilih barang';

  @override
  String get batch => 'batch';

  @override
  String get reminderTitle => 'Pengingat kedaluwarsa';

  @override
  String get reminderIn6Months => 'kedaluwarsa 6 bulan lagi';

  @override
  String get reminderIn3Months => 'kedaluwarsa 3 bulan lagi';

  @override
  String get reminderIn1Month => 'kedaluwarsa 1 bulan lagi';

  @override
  String get reminderIn7Days => 'kedaluwarsa 7 hari lagi';

  @override
  String get reminderTomorrow => 'kedaluwarsa besok. Barang ini masih ada?';

  @override
  String get reminderToday => 'kedaluwarsa hari ini. Barang ini masih ada?';

  @override
  String get answerUsedUp => 'Sudah terpakai';

  @override
  String get answerDiscarded => 'Dibuang';

  @override
  String get answerStillHave => 'Masih ada';

  @override
  String get answerSaved => 'Jawaban disimpan';

  @override
  String get reminderSettings => 'Pengingat kedaluwarsa';

  @override
  String get reminderEnabled => 'Aktifkan pengingat';

  @override
  String get reminderSchedule => 'Dikirim 6 bulan, 3 bulan, 1 bulan, 7 hari, dan 1 hari sebelum kedaluwarsa, serta pada hari kedaluwarsa.';

  @override
  String get reminderTime => 'Jam pengingat';

  @override
  String get scheduledReminders => 'Pengingat terjadwal';

  @override
  String get sendTestNotification => 'Kirim notifikasi uji';

  @override
  String get testNotificationBody => 'Ini notifikasi uji dari Never Expired';

  @override
  String get documents => 'Dokumen';

  @override
  String get documentSim => 'SIM';

  @override
  String get documentStnk => 'STNK';

  @override
  String get documentPassport => 'Paspor';

  @override
  String get addDocument => 'Tambah Dokumen';

  @override
  String get editDocument => 'Ubah Dokumen';

  @override
  String get documentLabel => 'Label (opsional)';

  @override
  String get documentLabelHint => 'misal SIM C, STNK motor';

  @override
  String get validUntil => 'Berlaku sampai';

  @override
  String get noDocuments => 'Belum ada dokumen';

  @override
  String get deleteDocument => 'Hapus dokumen';

  @override
  String get documentPrivacyNote => 'Hanya jenis, label, dan tanggal berlaku yang disimpan. Tanpa nomor dokumen atau foto.';

  @override
  String get documentReminderTitle => 'Pengingat dokumen';

  @override
  String get docExpiresTomorrow => 'habis masa berlakunya besok';

  @override
  String get docExpiresToday => 'habis masa berlakunya hari ini';

  @override
  String get docExpired => 'Sudah habis';

  @override
  String get spacePersonal => 'Pribadi';

  @override
  String get spaceBusiness => 'UMKM';

  @override
  String get purchasePrice => 'Harga beli per satuan (opsional)';

  @override
  String get purchasePriceHint => 'misal 15000';

  @override
  String get stockValue => 'Nilai stok';

  @override
  String get riskValue => 'Nilai berisiko';

  @override
  String get riskValueCaption => 'Kedaluwarsa / ≤30 hari';

  @override
  String get stockValueCaption => 'Dari harga beli';

  @override
  String get exportExcel => 'Ekspor Excel';

  @override
  String get exportExcelCaption => 'Daftar stok + riwayat 90 hari';

  @override
  String get tempBarcode => 'Barcode sementara';

  @override
  String get tempBarcodeInfo => 'Untuk produk buatan sendiri yang belum punya barcode resmi. Kode diawali angka 2 (rentang GS1 untuk peredaran terbatas), jadi tidak bentrok dengan barcode resmi. Cetak labelnya, lalu daftarkan produknya supaya bisa di-scan.';

  @override
  String get noTempBarcode => 'Belum ada barcode sementara';

  @override
  String get createTempBarcode => 'Buat barcode baru';

  @override
  String get shareOrPrint => 'Bagikan / Cetak';

  @override
  String get registerProduct => 'Daftarkan produk';

  @override
  String get tempBarcodeCaption => 'Untuk produk tanpa barcode resmi';

  @override
  String get tempBarcodeUsed => 'Sudah dipakai untuk';

  @override
  String get enterPin => 'Masukkan PIN';

  @override
  String get createPin => 'Buat PIN 6 digit';

  @override
  String get confirmPin => 'Ulangi PIN';

  @override
  String get pinMismatch => 'PIN tidak sama, coba lagi';

  @override
  String get wrongPin => 'PIN salah, sisa percobaan';

  @override
  String get forgotPin => 'Lupa PIN? Keluar';

  @override
  String get accountSecurity => 'Akun & keamanan';

  @override
  String get appPin => 'PIN aplikasi';

  @override
  String get appPinCaption => 'Diminta setiap aplikasi dibuka atau ditinggal lebih dari 1 menit. Hanya disimpan di HP ini.';

  @override
  String get changePin => 'Ganti PIN';

  @override
  String get activeDevice => 'Perangkat aktif: HP ini';

  @override
  String get activeDeviceCaption => 'Satu akun hanya bisa dipakai di satu perangkat. Login di HP lain akan mengeluarkan HP ini.';

  @override
  String get moveLocation => 'Pindah lokasi';

  @override
  String get moveToLocation => 'Pindah ke lokasi mana?';

  @override
  String get noOtherLocation => 'Belum ada lokasi lain. Tambahkan dulu di Settings > Lokasi.';

  @override
  String get movedToLocation => 'Dipindah ke';

  @override
  String get moveAllItemsHere => 'Pindahkan semua barang di lokasi ini ke…';

  @override
  String get movementMove => 'Pindah';

  @override
  String get emailReminder => 'Email pengingat harian';

  @override
  String get emailReminderCaption => 'Satu email ringkasan jam 07.00 bila ada barang atau dokumen di titik pengingat.';

  @override
  String get umkmLegalTitle => 'Legalitas produk (UMKM)';

  @override
  String get umkmLegalHint => 'Membantu admin memeriksa produk UMKM. Isi sesuai yang tertera di kemasan.';

  @override
  String get permitType => 'Izin edar';

  @override
  String get selectPermitType => 'Pilih jenis izin';

  @override
  String get permitNone => 'Belum ada';

  @override
  String get permitOther => 'Lainnya';

  @override
  String get permitNumber => 'Nomor izin';

  @override
  String get inputPermitNumber => 'mis. P-IRT 2063201010123-26';

  @override
  String get selfMadeStatement => 'Saya menyatakan produk ini buatan usaha saya sendiri.';

  @override
  String get selfMadeRequired => 'Wajib untuk produk dengan barcode sementara.';

  @override
  String get userGuide => 'Panduan pengguna';

  @override
  String get userGuideOpenFailed => 'Panduan tidak bisa dibuka.';

  @override
  String get region => 'Wilayah';

  @override
  String get regionCaption => 'Kecamatan Anda, hanya dipakai untuk statistik anonim per wilayah.';

  @override
  String get regionDetect => 'Deteksi otomatis (GPS)';

  @override
  String get regionManualTitle => 'Atau isi manual';

  @override
  String get regionDistrict => 'Kecamatan';

  @override
  String get regionCity => 'Kota / kabupaten';

  @override
  String get regionProvince => 'Provinsi';

  @override
  String get regionSaved => 'Wilayah tersimpan.';

  @override
  String get regionPermissionDenied => 'Izin lokasi ditolak. Izinkan di pengaturan aplikasi, atau isi manual.';

  @override
  String get regionServiceOff => 'Lokasi HP mati. Nyalakan, lalu coba lagi.';

  @override
  String get regionDetectFailed => 'Wilayah tidak terdeteksi. Silakan isi manual.';

  @override
  String get regionFillCityDistrict => 'Pilih provinsi, kota/kabupaten, dan kecamatan.';

  @override
  String get regionPrivacy => 'Hanya nama wilayah yang disimpan, bukan titik lokasi Anda.';

  @override
  String get regionPromptTitle => 'Isi wilayah Anda?';

  @override
  String get regionPromptBody => 'Never Expired memakai kecamatan Anda untuk statistik anonim per wilayah. Hanya nama wilayah yang disimpan, bukan titik lokasi Anda. Bisa diubah kapan saja di Settings > Wilayah.';

  @override
  String get regionSetLater => 'Wilayah belum terisi. Bisa diisi nanti di Settings > Wilayah.';

  @override
  String get later => 'Nanti';

  @override
  String get allow => 'Izinkan';

  @override
  String get recallTitle => 'PRODUK DITARIK (RECALL)';

  @override
  String get recallAdvice => 'Jangan dikonsumsi, dipakai, atau dijual. Ikuti petunjuk produsen/BPOM.';

  @override
  String get recallSource => 'Sumber';

  @override
  String get recallRecordAnyway => 'Tetap catat';

  @override
  String get recallBannerText => 'ditarik dari peredaran (RECALL) — ketuk untuk detail';

  @override
  String get sponsored => 'Sponsor';

  @override
  String get deleteAccount => 'Hapus akun';

  @override
  String get deleteAccountTitle => 'Hapus akun Anda?';

  @override
  String get deleteAccountDesc => 'Akun, seluruh barang, riwayat stok, dokumen, lokasi, dan notifikasi Anda akan dihapus permanen dan tidak bisa dikembalikan. Ketik HAPUS untuk mengonfirmasi.';

  @override
  String get deleteAccountDone => 'Akun Anda telah dihapus';

  @override
  String get privacyPolicy => 'Kebijakan Privasi';

  @override
  String get termsOfService => 'Syarat & Ketentuan';

  @override
  String get notifApprovedTitle => 'Produk disetujui';

  @override
  String get notifApprovedPrefix => 'Produk';

  @override
  String get notifApprovedSuffix => 'Anda telah disetujui dan masuk katalog.';

  @override
  String get adminAccountBlocked => 'Akun admin hanya dapat dipakai di panel admin web. Silakan daftar dengan email lain untuk memakai aplikasi.';
}
