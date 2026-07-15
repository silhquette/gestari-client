# Gestari Client

## Sebelum Clone, Siapin Dulu Ya

Biar project ini bisa jalan mulus di lokal kamu, pastiin tools berikut udah terinstall:

| Tool | Versi | Kenapa |
|---|---|---|
| **Flutter** | `3.44.4` | Wajib — via FVM biar gampang ganti versi |
| **Dart** | `^3.5.4` | Udah kebawa sama Flutter, santai aja |
| **Java / JDK** | `≥ 17` | Diuji pakai JDK 17.0.12, jangan di bawah itu |
| **Gradle** | `8.14` | Udah diset di wrapper, auto download kok |
| **AGP** | `8.11.1` | Di `android/settings.gradle`, jangan diturunin |
| **Kotlin** | `2.2.20` | Juga di `android/settings.gradle` |
| **Android SDK** | Platform `34+` | Install lewat Android Studio / sdkmanager |

## Cara Pasang

```bash
# 1. Install FVM (Flutter Version Manager)
dart pub global activate fvm

# 2. Install Flutter versi yang dipake project ini
fvm install 3.44.4

# 3. Pake versi itu buat project ini
fvm use 3.44.4

# 4. Ambil semua dependencies
fvm flutter pub get

# 5. Jalanin
fvm flutter run
```

## Catatan Penting

- **Jangan** nge-downgrade Gradle / AGP / Kotlin — project ini udah diset minimal sesuai requirement Flutter 3.44. Kalau dipaksa turun, build bakal error.
- File `android/local.properties` (flutter SDK path) bakal ke-generate otomatis pas `fvm use` atau `flutter run` pertama.
- Developer Mode di Windows harus **ON** biar symlink plugin jalan. Buka `Settings > Developer > Developer Mode`.
