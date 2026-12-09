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

# flutter_local_notifications: notifikasi terjadwal disimpan dengan Gson.
# Tanpa aturan ini R8 merusak data jadwal di build rilis.
-keep class com.dexterous.** { *; }
-keepattributes Signature
-keepattributes *Annotation*
-keep class com.google.gson.reflect.TypeToken { *; }
-keep class * extends com.google.gson.reflect.TypeToken
-keep class * implements com.google.gson.TypeAdapterFactory
-keep class * implements com.google.gson.JsonSerializer
-keep class * implements com.google.gson.JsonDeserializer

# Firebase: komponen didaftarkan lewat refleksi (ComponentRegistrar).
-keep class * implements com.google.firebase.components.ComponentRegistrar { *; }
-keep class com.google.firebase.components.** { *; }
