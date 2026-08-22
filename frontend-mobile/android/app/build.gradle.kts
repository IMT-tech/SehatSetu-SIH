// plugins {
//     id("com.android.application")
//     // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
//     id("dev.flutter.flutter-gradle-plugin")
// }

// android {
//     namespace = "com.example.sehatsetu"
//     compileSdk = flutter.compileSdkVersion
//     ndkVersion = flutter.ndkVersion

//     compileOptions {
//         sourceCompatibility = JavaVersion.VERSION_17
//         targetCompatibility = JavaVersion.VERSION_17
//     }

//     defaultConfig {
//         // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
//         applicationId = "com.example.sehatsetu"
//         // You can update the following values to match your application needs.
//         // For more information, see: https://flutter.dev/to/review-gradle-config.
//         minSdk = flutter.minSdkVersion
//         targetSdk = flutter.targetSdkVersion
//         versionCode = flutter.versionCode
//         versionName = flutter.versionName
//     }

//     buildTypes {
//         release {
//             // TODO: Add your own signing config for the release build.
//             // Signing with the debug keys for now, so `flutter run --release` works.
//             signingConfig = signingConfigs.getByName("debug")
//         }
//     }
// }

// kotlin {
//     compilerOptions {
//         jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
//     }
// }

// flutter {
//     source = "../.."
// }

// plugins {
//     id("com.android.application")
//     id("dev.flutter.flutter-gradle-plugin")
// }

// android {
//     namespace = "com.example.sehatsetu"
    
//     // ❌ REMOVED: compileSdk = flutter.compileSdkVersion
//     // 💡 FIXED: Forcing the project to compile using Android SDK 34 libraries
//     compileSdk = 34
    
//     ndkVersion = flutter.ndkVersion

//     compileOptions {
//         sourceCompatibility = JavaVersion.VERSION_17
//         targetCompatibility = JavaVersion.VERSION_17
//     }

//     defaultConfig {
//         applicationId = "com.example.sehatsetu"
//         minSdk = flutter.minSdkVersion
        
//         // ❌ REMOVED: targetSdk = flutter.targetSdkVersion
//         // 💡 FIXED: Targeting Android runtime 34 matching your WebRTC plugin requirements
//         targetSdk = 34
        
//         versionCode = flutter.versionCode
//         versionName = flutter.versionName
//     }

//     buildTypes {
//         release {
//             signingConfig = signingConfigs.getByName("debug")
//         }
//     }
// }

// kotlin {
//     compilerOptions {
//         jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
//     }
// }

// flutter {
//     source = "../.."
// }

// plugins {
//     id("com.android.application")
//     id("dev.flutter.flutter-gradle-plugin")
// }

// android {
//     namespace = "com.example.sehatsetu"
    
//     // Forcing the main app container to compile using Android SDK 36
//     compileSdk = 36
//     ndkVersion = flutter.ndkVersion

//     compileOptions {
//         sourceCompatibility = JavaVersion.VERSION_17
//         targetCompatibility = JavaVersion.VERSION_17
//     }

//     defaultConfig {
//         applicationId "com.example.sehatsetu"
//         minSdk = flutter.minSdkVersion
        
//         // Target modern 2026 runtimes smoothly
//         targetSdk = 36
//         versionCode = flutter.versionCode
//         versionName = flutter.versionName
//     }

//     buildTypes {
//         release {
//             signingConfig = signingConfigs.getByName("debug")
//         }
//     }
// }

// kotlin {
//     compilerOptions {
//         jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
//     }
// }

// flutter {
//     source = "../.."
// }
// plugins {
//     id("com.android.application")
//     id("dev.flutter.flutter-gradle-plugin")
// }

// android {
//     namespace = "com.example.sehatsetu"
    
//     // Explicit Kotlin-DSL assignment operators
//     compileSdk = 36
//     ndkVersion = flutter.ndkVersion

//     compileOptions {
//         sourceCompatibility = JavaVersion.VERSION_17
//         targetCompatibility = JavaVersion.VERSION_17
//     }

//     defaultConfig {
//         applicationId = "com.example.sehatsetu"
//         minSdk = flutter.minSdkVersion
//         targetSdk = 36
//         versionCode = flutter.versionCode
//         versionName = flutter.versionName
//     }

//     buildTypes {
//         getByName("release") {
//             signingConfig = signingConfigs.getByName("debug")
//         }
//     }
// }

// kotlin {
//     compilerOptions {
//         jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
//     }
// }

// flutter {
//     source = "../.."
// }

plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.sehatsetu"
    compileSdk = 36 // 💡 Must use '=' for assignment in Kotlin Script
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.example.sehatsetu" // 💡 Must use '=' for assignment
        minSdk = flutter.minSdkVersion
        targetSdk = 36 // 💡 Must use '=' for assignment
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        getByName("release") {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
