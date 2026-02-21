plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.aerosense"
    compileSdk = 36  // ✅ Replace flutter.compileSdkVersion with actual version
    ndkVersion = "27.0.12077973" // ✅ Added directly as suggested in error

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.aerosense"
        minSdk = flutter.minSdkVersion                     // ✅ Replace flutter.minSdkVersion
        targetSdk = 34                 // ✅ Replace flutter.targetSdkVersion
        versionCode = 1               // ✅ Replace flutter.versionCode
        versionName = "1.0"          // ✅ Replace flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
