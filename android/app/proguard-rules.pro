# Aturan R8 untuk build rilis Never Expired.
# Menjaga kode yang dipanggil lewat refleksi/JNI supaya tidak dibuang saat pengecilan kode.

# Scanner barcode (mobile_scanner + Google ML Kit + CameraX)
-keep class dev.steenbakker.mobile_scanner.** { *; }
-keep class com.google.mlkit.** { *; }
-keep class com.google.android.gms.internal.mlkit_** { *; }
-keep class com.google.android.odml.** { *; }
-keep class androidx.camera.** { *; }
-dontwarn com.google.mlkit.**
-dontwarn com.google.android.gms.internal.mlkit_**

# Flutter: komponen Play Core opsional yang tidak dipakai aplikasi ini
-dontwarn com.google.android.play.core.**
