# Flutter
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }
-dontwarn io.flutter.embedding.**

# Google Mobile Ads
-keep public class com.google.android.gms.ads.** { public *; }
-keep public class com.google.ads.** { public *; }

# In App Purchase / Billing
-keep class com.android.billingclient.** { *; }

# Audioplayers
-keep class xyz.luan.audioplayers.** { *; }

# Sensors plus
-keep class dev.fluttercommunity.plus.sensors.** { *; }

# Kotlin
-keepattributes *Annotation*
-keep class kotlin.Metadata { *; }

# Multidex
-keep class androidx.multidex.** { *; }
